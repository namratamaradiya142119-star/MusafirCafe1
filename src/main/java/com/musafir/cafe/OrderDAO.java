
package com.musafir.cafe.dao;

import com.musafir.cafe.util.DB;
import java.math.BigDecimal;
import java.sql.*;
import java.util.*;

public class OrderDAO {

    private final CartDAO cartDAO = new CartDAO();

    // Place a new order
    public int placeOrder(int userId,
                          String deliveryAddress,
                          String paymentMethod,
                          String orderType) throws SQLException {

        if (userId <= 0) {
            throw new IllegalArgumentException("Invalid customer.");
        }

        if (orderType == null) {
            throw new IllegalArgumentException("Please select an order type.");
        }

        orderType = orderType.trim().toUpperCase();

        if (!Arrays.asList("DINE_IN", "TAKEAWAY", "HOME_DELIVERY")
                .contains(orderType)) {
            throw new IllegalArgumentException("Invalid order type.");
        }

        if ("HOME_DELIVERY".equals(orderType)) {
            if (deliveryAddress == null || deliveryAddress.trim().isEmpty()) {
                throw new IllegalArgumentException(
                    "Please enter your delivery address."
                );
            }
            deliveryAddress = deliveryAddress.trim();
        } else {
            deliveryAddress = null;
        }

        if (paymentMethod == null) {
            throw new IllegalArgumentException(
                "Please select a payment method."
            );
        }

        paymentMethod = paymentMethod.trim().toUpperCase();

        if (!Arrays.asList("COD", "UPI_DEMO", "CARD_DEMO")
                .contains(paymentMethod)) {
            throw new IllegalArgumentException("Invalid payment method.");
        }

        List<Map<String, Object>> cartItems =
            cartDAO.getCartItems(userId);

        if (cartItems == null || cartItems.isEmpty()) {
            throw new IllegalArgumentException("Your cart is empty.");
        }

        BigDecimal totalAmount = BigDecimal.ZERO;

        for (Map<String, Object> item : cartItems) {
            BigDecimal subtotal =
                new BigDecimal(item.get("subtotal").toString());
            totalAmount = totalAmount.add(subtotal);
        }

        String orderSql =
            "INSERT INTO orders "
            + "(user_id, total_amount, status, delivery_address, "
            + "payment_method, order_type) "
            + "VALUES (?, ?, ?, ?, ?, ?)";

        String itemSql =
            "INSERT INTO order_items "
            + "(order_id, item_id, item_name, quantity, price) "
            + "VALUES (?, ?, ?, ?, ?)";

        String clearCartSql =
            "DELETE FROM cart_items WHERE user_id = ?";

        try (Connection con = DB.getConnection()) {

            con.setAutoCommit(false);

            try {
                int orderId;

                try (PreparedStatement orderStatement =
                         con.prepareStatement(
                             orderSql,
                             Statement.RETURN_GENERATED_KEYS
                         )) {

                    orderStatement.setInt(1, userId);
                    orderStatement.setBigDecimal(2, totalAmount);
                    orderStatement.setString(3, "PENDING");

                    if (deliveryAddress == null) {
                        orderStatement.setNull(4, Types.VARCHAR);
                    } else {
                        orderStatement.setString(4, deliveryAddress);
                    }

                    orderStatement.setString(5, paymentMethod);
                    orderStatement.setString(6, orderType);

                    orderStatement.executeUpdate();

                    try (ResultSet keys = orderStatement.getGeneratedKeys()) {
                        if (!keys.next()) {
                            throw new SQLException(
                                "Unable to create the order."
                            );
                        }
                        orderId = keys.getInt(1);
                    }
                }

                try (PreparedStatement itemStatement =
                         con.prepareStatement(itemSql)) {

                    for (Map<String, Object> item : cartItems) {
                        itemStatement.setInt(1, orderId);
                        itemStatement.setInt(
                            2, (Integer) item.get("itemId")
                        );
                        itemStatement.setString(
                            3, item.get("itemName").toString()
                        );
                        itemStatement.setInt(
                            4, (Integer) item.get("quantity")
                        );
                        itemStatement.setBigDecimal(
                            5, new BigDecimal(item.get("price").toString())
                        );
                        itemStatement.addBatch();
                    }

                    itemStatement.executeBatch();
                }

                try (PreparedStatement clearStatement =
                         con.prepareStatement(clearCartSql)) {
                    clearStatement.setInt(1, userId);
                    clearStatement.executeUpdate();
                }

                con.commit();
                return orderId;

            } catch (Exception e) {
                con.rollback();

                if (e instanceof SQLException) {
                    throw (SQLException) e;
                }

                if (e instanceof RuntimeException) {
                    throw (RuntimeException) e;
                }

                throw new SQLException("Unable to place your order.", e);
            }
        }
    }

    // Get all orders belonging to one customer, including their items
    public List<Map<String, Object>> getOrdersByUser(int userId)
            throws SQLException {

        List<Map<String, Object>> orders = new ArrayList<>();

        Map<Integer, Map<String, Object>> orderMap =
            new LinkedHashMap<>();

        String orderSql =
            "SELECT order_id, order_date, total_amount, status, "
            + "delivery_address, payment_method, order_type "
            + "FROM orders "
            + "WHERE user_id = ? "
            + "ORDER BY order_date DESC, order_id DESC";

        String itemSql =
            "SELECT oi.order_id, oi.item_id, oi.item_name, "
            + "oi.quantity, oi.price "
            + "FROM order_items oi "
            + "INNER JOIN orders o ON oi.order_id = o.order_id "
            + "WHERE o.user_id = ? "
            + "ORDER BY oi.order_item_id ASC";

        try (Connection con = DB.getConnection()) {

            // Fetch customer orders
            try (PreparedStatement ps =
                     con.prepareStatement(orderSql)) {

                ps.setInt(1, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        Map<String, Object> order =
                            new LinkedHashMap<>();

                        int orderId = rs.getInt("order_id");

                        order.put("orderId", orderId);
                        order.put("orderDate", rs.getTimestamp("order_date"));
                        order.put("totalAmount",
                                  rs.getBigDecimal("total_amount"));
                        order.put("status", rs.getString("status"));
                        order.put("deliveryAddress",
                                  rs.getString("delivery_address"));
                        order.put("paymentMethod",
                                  rs.getString("payment_method"));
                        order.put("orderType",
                                  rs.getString("order_type"));

                        order.put(
                            "items",
                            new ArrayList<Map<String, Object>>()
                        );

                        orderMap.put(orderId, order);
                        orders.add(order);
                    }
                }
            }

            // Fetch items for those customer orders
            try (PreparedStatement ps =
                     con.prepareStatement(itemSql)) {

                ps.setInt(1, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        int orderId = rs.getInt("order_id");

                        Map<String, Object> order =
                            orderMap.get(orderId);

                        if (order == null) {
                            continue;
                        }

                        int quantity = rs.getInt("quantity");
                        BigDecimal price = rs.getBigDecimal("price");

                        Map<String, Object> item =
                            new LinkedHashMap<>();

                        item.put("itemId", rs.getInt("item_id"));
                        item.put("itemName", rs.getString("item_name"));
                        item.put("quantity", quantity);
                        item.put("price", price);
                        item.put(
                            "subtotal",
                            price.multiply(BigDecimal.valueOf(quantity))
                        );

                        List<Map<String, Object>> items =
                            (List<Map<String, Object>>) order.get("items");

                        items.add(item);
                    }
                }
            }
        }

        return orders;
    }

    // Get all customer orders for admin
    public List<Map<String, Object>> getAllOrders()
            throws SQLException {

        List<Map<String, Object>> orders = new ArrayList<>();

        Map<Integer, Map<String, Object>> orderMap =
            new LinkedHashMap<>();

        String orderSql =
            "SELECT o.order_id, o.user_id, o.order_date, "
            + "o.total_amount, o.status, o.delivery_address, "
            + "o.payment_method, o.order_type, "
            + "u.full_name, u.email, u.phone "
            + "FROM orders o "
            + "INNER JOIN users u ON o.user_id = u.user_id "
            + "ORDER BY o.order_date DESC";

        String itemSql =
            "SELECT order_id, item_id, item_name, quantity, price "
            + "FROM order_items "
            + "ORDER BY order_item_id ASC";

        try (Connection con = DB.getConnection()) {

            try (PreparedStatement ps = con.prepareStatement(orderSql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, Object> order =
                        new LinkedHashMap<>();

                    int orderId = rs.getInt("order_id");

                    order.put("orderId", orderId);
                    order.put("userId", rs.getInt("user_id"));
                    order.put("orderDate", rs.getTimestamp("order_date"));
                    order.put("totalAmount", rs.getBigDecimal("total_amount"));
                    order.put("status", rs.getString("status"));
                    order.put("deliveryAddress", rs.getString("delivery_address"));
                    order.put("paymentMethod", rs.getString("payment_method"));
                    order.put("orderType", rs.getString("order_type"));

                    order.put("fullName", rs.getString("full_name"));
                    order.put("email", rs.getString("email"));
                    order.put("phone", rs.getString("phone"));

                    order.put("items",
                        new ArrayList<Map<String, Object>>());

                    orderMap.put(orderId, order);
                    orders.add(order);
                }
            }

            try (PreparedStatement ps = con.prepareStatement(itemSql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    int orderId = rs.getInt("order_id");
                    Map<String, Object> order = orderMap.get(orderId);

                    if (order == null) {
                        continue;
                    }

                    int quantity = rs.getInt("quantity");
                    BigDecimal price = rs.getBigDecimal("price");

                    Map<String, Object> item = new LinkedHashMap<>();

                    item.put("itemId", rs.getInt("item_id"));
                    item.put("itemName", rs.getString("item_name"));
                    item.put("quantity", quantity);
                    item.put("price", price);
                    item.put(
                        "subtotal",
                        price.multiply(BigDecimal.valueOf(quantity))
                    );

                    List<Map<String, Object>> items =
                        (List<Map<String, Object>>) order.get("items");

                    items.add(item);
                }
            }
        }

        return orders;
    }

    // Update an order's status from admin panel
    public boolean updateOrderStatus(int orderId, String status)
            throws SQLException {

        if (orderId <= 0) {
            throw new IllegalArgumentException("Invalid order ID.");
        }

        List<String> allowedStatuses = Arrays.asList(
            "PENDING", "CONFIRMED", "PREPARING",
            "DELIVERED", "CANCELLED"
        );

        if (status == null
                || !allowedStatuses.contains(status.trim().toUpperCase())) {
            throw new IllegalArgumentException("Invalid order status.");
        }

        String sql =
            "UPDATE orders SET status = ? WHERE order_id = ?";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status.trim().toUpperCase());
            ps.setInt(2, orderId);

            return ps.executeUpdate() > 0;
        }
    }
}
