
package com.musafir.cafe.servlet;

import com.musafir.cafe.dao.CartDAO;
import com.musafir.cafe.dao.OrderDAO;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/reorder")
public class ReorderServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        try {

            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            String id = request.getParameter("orderId");

            if (id == null || id.trim().isEmpty()) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            int orderId = Integer.parseInt(id);

            if (orderId <= 0) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            // Retrieve only the logged-in customer's orders
            List<Map<String, Object>> orders =
                orderDAO.getOrdersByUser(userId);

            Map<String, Object> selectedOrder = null;

            for (Map<String, Object> order : orders) {

                int currentId = Integer.parseInt(
                    order.get("orderId").toString()
                );

                if (currentId == orderId) {
                    selectedOrder = order;
                    break;
                }
            }

            // Verify that this order belongs to the customer
            if (selectedOrder == null) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            Object itemsObject = selectedOrder.get("items");

            if (!(itemsObject instanceof List)) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            List<Map<String, Object>> items =
                (List<Map<String, Object>>) itemsObject;

            if (items.isEmpty()) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            // Add previous order items to the current cart
            for (Map<String, Object> item : items) {

                int itemId = Integer.parseInt(
                    item.get("itemId").toString()
                );

                int quantity = Integer.parseInt(
                    item.get("quantity").toString()
                );

                if (itemId > 0 && quantity > 0 && quantity <= 99) {
                    cartDAO.addItem(userId, itemId, quantity);
                }
            }

            // Open the customer's cart
            response.sendRedirect(
                request.getContextPath() + "/cart"
            );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath() + "/my-orders"
            );

        } catch (Exception e) {

            throw new ServletException(
                "Unable to reorder previous items.", e
            );
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendError(
            HttpServletResponse.SC_METHOD_NOT_ALLOWED
        );
    }
}
