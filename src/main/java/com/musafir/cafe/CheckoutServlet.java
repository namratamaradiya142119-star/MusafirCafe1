
package com.musafir.cafe.servlet;

import com.musafir.cafe.util.DB;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Types;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private int getUserId(HttpSession session) {
        Object value = session.getAttribute("userId");

        if (value instanceof Number) {
            return ((Number) value).intValue();
        }

        return -1;
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || getUserId(session) == -1) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        try {
            loadCart(request, getUserId(session));

            request.getRequestDispatcher("/checkout.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load checkout.", e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || getUserId(session) == -1) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        int userId = getUserId(session);

        String address = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentMethod");
        String orderType = request.getParameter("orderType");

        // Validate order type
        if (orderType == null) {
            showError(request, response, userId,
                      "Please select how you want to receive your order.");
            return;
        }

        orderType = orderType.trim().toUpperCase();

        if (!"DINE_IN".equals(orderType)
                && !"TAKEAWAY".equals(orderType)
                && !"HOME_DELIVERY".equals(orderType)) {

            showError(request, response, userId,
                      "Please select a valid order type.");
            return;
        }

        // Address is compulsory only for home delivery
        if ("HOME_DELIVERY".equals(orderType)) {

            if (address == null || address.trim().isEmpty()
                    || address.trim().length() > 255) {

                showError(request, response, userId,
                          "Please enter a valid home delivery address.");
                return;
            }

            address = address.trim();

        } else {
            address = null;
        }

        // Validate payment method
        if (!"COD".equals(paymentMethod)
                && !"UPI_DEMO".equals(paymentMethod)
                && !"CARD_DEMO".equals(paymentMethod)) {

            showError(request, response, userId,
                      "Please select a valid payment method.");
            return;
        }

        Connection conn = null;

        try {
            conn = DB.getConnection();
            conn.setAutoCommit(false);

            List<OrderLine> lines = new ArrayList<>();
            BigDecimal total = BigDecimal.ZERO;

            String cartSql =
                "SELECT m.item_id, m.item_name, "
                + "ci.quantity, m.price "
                + "FROM cart_items ci "
                + "JOIN menu_items m ON ci.item_id = m.item_id "
                + "WHERE ci.user_id = ? AND m.available = 1 "
                + "FOR UPDATE";

            try (PreparedStatement ps =
                    conn.prepareStatement(cartSql)) {

                ps.setInt(1, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        int itemId = rs.getInt("item_id");
                        String itemName = rs.getString("item_name");
                        int quantity = rs.getInt("quantity");
                        BigDecimal price = rs.getBigDecimal("price");

                        if (quantity < 1 || quantity > 99
                                || price == null
                                || price.compareTo(BigDecimal.ZERO) < 0) {

                            throw new IllegalStateException(
                                "Invalid cart item found."
                            );
                        }

                        lines.add(new OrderLine(
                            itemId, itemName, quantity, price
                        ));

                        total = total.add(
                            price.multiply(
                                BigDecimal.valueOf(quantity)
                            )
                        );
                    }
                }
            }

            if (lines.isEmpty()) {
                throw new IllegalStateException(
                    "Your cart is empty or its items are unavailable."
                );
            }

            String savedPaymentMethod;

            if ("COD".equals(paymentMethod)) {
                savedPaymentMethod = "CASH ON DELIVERY";
            } else if ("UPI_DEMO".equals(paymentMethod)) {
                savedPaymentMethod = "UPI (DEMO - NOT PAID)";
            } else {
                savedPaymentMethod = "CARD (DEMO - NOT PAID)";
            }

            // Save order including order type
            String orderSql =
                "INSERT INTO orders "
                + "(user_id, total_amount, status, delivery_address, "
                + "payment_method, order_type) "
                + "VALUES (?, ?, 'PENDING', ?, ?, ?)";

            int orderId;

            try (PreparedStatement ps = conn.prepareStatement(
                    orderSql, Statement.RETURN_GENERATED_KEYS)) {

                ps.setInt(1, userId);
                ps.setBigDecimal(2, total);

                if (address == null) {
                    ps.setNull(3, Types.VARCHAR);
                } else {
                    ps.setString(3, address);
                }

                ps.setString(4, savedPaymentMethod);
                ps.setString(5, orderType);

                ps.executeUpdate();

                try (ResultSet keys = ps.getGeneratedKeys()) {

                    if (!keys.next()) {
                        throw new IllegalStateException(
                            "Order ID could not be generated."
                        );
                    }

                    orderId = keys.getInt(1);
                }
            }

            // Save order items in the existing order_items table
            String detailSql =
                "INSERT INTO order_items "
                + "(order_id, item_id, item_name, quantity, price) "
                + "VALUES (?, ?, ?, ?, ?)";

            try (PreparedStatement ps =
                    conn.prepareStatement(detailSql)) {

                for (OrderLine line : lines) {

                    ps.setInt(1, orderId);
                    ps.setInt(2, line.itemId);
                    ps.setString(3, line.itemName);
                    ps.setInt(4, line.quantity);
                    ps.setBigDecimal(5, line.price);

                    ps.addBatch();
                }

                ps.executeBatch();
            }

            // Clear the customer's cart after successful order
            String deleteSql =
                "DELETE FROM cart_items WHERE user_id = ?";

            try (PreparedStatement ps =
                    conn.prepareStatement(deleteSql)) {

                ps.setInt(1, userId);
                ps.executeUpdate();
            }

            conn.commit();

            session.setAttribute("lastOrderId", orderId);
            session.setAttribute("lastOrderTotal", total);
            session.setAttribute(
                "lastOrderPaymentMethod", savedPaymentMethod
            );
            session.setAttribute("lastOrderType", orderType);

            response.sendRedirect(
                request.getContextPath() + "/order-success.jsp"
            );

        } catch (Exception e) {

            if (conn != null) {
                try {
                    conn.rollback();
                } catch (Exception rollbackError) {
                    e.addSuppressed(rollbackError);
                }
            }

            showError(request, response, userId,
                      "We could not place your order. Please check your cart and try again.");

        } finally {

            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception ignored) {
                    // Connection cleanup
                }
            }
        }
    }

    private void loadCart(HttpServletRequest request, int userId)
            throws Exception {

        List<Map<String, Object>> cartItems = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;

        String sql =
            "SELECT m.item_id, m.item_name, m.description, "
            + "m.price, m.image_url, ci.quantity, "
            + "(m.price * ci.quantity) AS subtotal "
            + "FROM cart_items ci "
            + "JOIN menu_items m ON ci.item_id = m.item_id "
            + "WHERE ci.user_id = ? AND m.available = 1";

        try (Connection conn = DB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> item = new HashMap<>();

                    item.put("itemId", rs.getInt("item_id"));
                    item.put("itemName", rs.getString("item_name"));
                    item.put("description", rs.getString("description"));
                    item.put("price", rs.getBigDecimal("price"));
                    item.put("imageUrl", rs.getString("image_url"));
                    item.put("quantity", rs.getInt("quantity"));
                    item.put("subtotal", rs.getBigDecimal("subtotal"));

                    total = total.add(
                        rs.getBigDecimal("subtotal")
                    );

                    cartItems.add(item);
                }
            }
        }

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", total);
    }

    private void showError(HttpServletRequest request,
                           HttpServletResponse response,
                           int userId,
                           String message)
            throws ServletException, IOException {

        try {
            request.setAttribute("errorMessage", message);

            loadCart(request, userId);

            request.getRequestDispatcher("/checkout.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to display checkout error.", e
            );
        }
    }

    private static class OrderLine {

        private final int itemId;
        private final String itemName;
        private final int quantity;
        private final BigDecimal price;

        OrderLine(int itemId, String itemName,
                  int quantity, BigDecimal price) {

            this.itemId = itemId;
            this.itemName = itemName;
            this.quantity = quantity;
            this.price = price;
        }
    }
}
