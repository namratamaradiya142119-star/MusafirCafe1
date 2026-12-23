
package com.musafir.cafe.servlet;

import com.musafir.cafe.dao.CartDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int userId = Integer.parseInt(
                session.getAttribute("userId").toString());

            request.setAttribute(
                "cartItems", cartDAO.getCartItems(userId));

            request.getRequestDispatcher("/cart.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load shopping cart.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int userId = Integer.parseInt(
                session.getAttribute("userId").toString());

            String action = request.getParameter("action");

            int itemId = Integer.parseInt(
                request.getParameter("itemId"));

            if ("add".equals(action)) {

                int quantity = Integer.parseInt(
                    request.getParameter("quantity"));

                if (quantity < 1 || quantity > 99) {
                    throw new IllegalArgumentException(
                        "Invalid quantity.");
                }

                cartDAO.addItem(userId, itemId, quantity);

            } else if ("update".equals(action)) {

                int quantity = Integer.parseInt(
                    request.getParameter("quantity"));

                if (quantity < 0 || quantity > 99) {
                    throw new IllegalArgumentException(
                        "Invalid quantity.");
                }

                cartDAO.updateQuantity(userId, itemId, quantity);

            } else if ("remove".equals(action)) {

                cartDAO.removeItem(userId, itemId);

            } else {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid cart action.");
                return;
            }

            response.sendRedirect(
                request.getContextPath() + "/cart");

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid item or quantity.");

        } catch (IllegalArgumentException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                e.getMessage());

        } catch (Exception e) {
            throw new ServletException(
                "Unable to update shopping cart.", e);
        }
    }
}
