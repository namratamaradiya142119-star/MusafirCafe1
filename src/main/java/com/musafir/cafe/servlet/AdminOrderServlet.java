
package com.musafir.cafe.servlet;

import com.musafir.cafe.dao.OrderDAO;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    private boolean isAdmin(HttpSession session) {
        return session != null
                && session.getAttribute("userId") != null
                && "ADMIN".equalsIgnoreCase(
                    String.valueOf(session.getAttribute("role"))
                );
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (!isAdmin(session)) {
            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
        response.setHeader("Pragma", "no-cache");

        try {
            List<Map<String, Object>> orders =
                    orderDAO.getAllOrders();

            request.setAttribute("orders", orders);

            request.getRequestDispatcher("/admin-orders.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                "Unable to load customer orders.", e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (!isAdmin(session)) {
            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        String orderIdValue = request.getParameter("orderId");
        String status = request.getParameter("status");

        try {
            if (orderIdValue == null ||
                orderIdValue.trim().isEmpty() ||
                status == null ||
                status.trim().isEmpty()) {

                throw new IllegalArgumentException(
                    "Missing order details."
                );
            }

            int orderId = Integer.parseInt(orderIdValue);

            if (orderId <= 0) {
                throw new IllegalArgumentException(
                    "Invalid order ID."
                );
            }

            boolean updated =
                    orderDAO.updateOrderStatus(orderId, status.trim());

            if (updated) {
                session.setAttribute(
                    "adminOrderMessage",
                    "Order status updated successfully."
                );
                session.removeAttribute("adminOrderError");

            } else {
                session.setAttribute(
                    "adminOrderError",
                    "Order not found. Status was not updated."
                );
                session.removeAttribute("adminOrderMessage");
            }

        } catch (IllegalArgumentException e) {
            session.setAttribute(
                "adminOrderError",
                "Invalid order ID or status."
            );
            session.removeAttribute("adminOrderMessage");

        } catch (SQLException e) {
            throw new ServletException(
                "Unable to update order status.", e
            );
        }

        response.sendRedirect(
            request.getContextPath() + "/admin/orders"
        );
    }
}
