
package com.musafir.cafe.servlet;

import com.musafir.cafe.dao.OrderDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        try {
            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            String deliveryAddress =
                request.getParameter("deliveryAddress");

            String paymentMethod =
                request.getParameter("paymentMethod");

            String orderType =
                request.getParameter("orderType");

            int orderId = orderDAO.placeOrder(
                userId,
                deliveryAddress,
                paymentMethod,
                orderType
            );

            request.setAttribute("orderId", orderId);

            request.getRequestDispatcher("/order-success.jsp")
                   .forward(request, response);

        } catch (IllegalArgumentException e) {

            request.setAttribute("errorMessage", e.getMessage());

            request.getRequestDispatcher("/order-error.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                "Unable to place your order.", e
            );
        }
    }
}
