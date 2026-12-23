
package com.musafir.cafe.servlet;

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

@WebServlet(name = "OrderDetailsServlet", urlPatterns = {"/order-details"})
public class OrderDetailsServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check customer login
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        try {

            // Get logged-in customer ID
            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            // Get selected order ID
            String idParameter = request.getParameter("id");

            if (idParameter == null || idParameter.trim().isEmpty()) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            int orderId = Integer.parseInt(idParameter);

            if (orderId <= 0) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            // Retrieve only this customer's orders
            List<Map<String, Object>> orders =
                orderDAO.getOrdersByUser(userId);

            Map<String, Object> selectedOrder = null;

            for (Map<String, Object> order : orders) {

                int currentOrderId = Integer.parseInt(
                    order.get("orderId").toString()
                );

                if (currentOrderId == orderId) {
                    selectedOrder = order;
                    break;
                }
            }

            // Do not allow access to another customer's order
            if (selectedOrder == null) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            // Send selected order to JSP
            request.setAttribute("order", selectedOrder);

            request.getRequestDispatcher("/order-details.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath() + "/my-orders"
            );

        } catch (Exception e) {

            throw new ServletException(
                "Unable to load order details.", e
            );
        }
    }

    // Explicitly support GET requests
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
