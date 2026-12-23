
package com.musafir.cafe.servlet;

import com.musafir.cafe.dao.MenuItemDAO;

import java.io.IOException;
import java.math.BigDecimal;
import java.net.URI;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/menu")
public class AdminMenuServlet extends HttpServlet {

    private MenuItemDAO menuItemDAO;

    @Override
    public void init() throws ServletException {
        menuItemDAO = new MenuItemDAO();
    }

    private boolean isAdmin(HttpServletRequest request,
                            HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return false;
        }

        Object role = session.getAttribute("role");

        if (role == null ||
            !"ADMIN".equalsIgnoreCase(role.toString())) {

            response.sendError(
                HttpServletResponse.SC_FORBIDDEN,
                "Admin access required."
            );
            return false;
        }

        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        response.setHeader("Cache-Control",
                "no-store, no-cache, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");

        try {
            request.setAttribute(
                "menuItems",
                menuItemDAO.getAllItems()
            );

            request.setAttribute(
                "categories",
                menuItemDAO.getAllCategories()
            );

            request.getRequestDispatcher("/admin-menu.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                "Unable to load admin menu.", e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        try {
            String action = request.getParameter("action");

            if ("add".equals(action)) {

                int categoryId = parsePositiveId(
                    request.getParameter("categoryId")
                );

                String itemName = request.getParameter("itemName");
                String description = request.getParameter("description");

                BigDecimal price = parsePrice(
                    request.getParameter("price")
                );

                String imageUrl = normalizeImageUrl(
                    request.getParameter("imageUrl")
                );

                validateItem(
                    categoryId, itemName, price, description
                );

                menuItemDAO.addItem(
                    categoryId,
                    itemName.trim(),
                    description,
                    price,
                    imageUrl
                );

                session.setAttribute(
                    "adminMessage",
                    "Menu item added successfully."
                );

            } else if ("update".equals(action)) {

                int itemId = parsePositiveId(
                    request.getParameter("itemId")
                );

                int categoryId = parsePositiveId(
                    request.getParameter("categoryId")
                );

                String itemName = request.getParameter("itemName");
                String description = request.getParameter("description");

                BigDecimal price = parsePrice(
                    request.getParameter("price")
                );

                String imageUrl = normalizeImageUrl(
                    request.getParameter("imageUrl")
                );

                validateItem(
                    categoryId, itemName, price, description
                );

                menuItemDAO.updateItem(
                    itemId,
                    categoryId,
                    itemName.trim(),
                    description,
                    price,
                    imageUrl
                );

                session.setAttribute(
                    "adminMessage",
                    "Menu item updated successfully."
                );

            } else if ("availability".equals(action)) {

                int itemId = parsePositiveId(
                    request.getParameter("itemId")
                );

                String availability =
                    request.getParameter("available");

                if (!"1".equals(availability) &&
                    !"0".equals(availability)) {

                    throw new IllegalArgumentException(
                        "Invalid availability value."
                    );
                }

                menuItemDAO.updateAvailability(
                    itemId,
                    "1".equals(availability)
                );

                session.setAttribute(
                    "adminMessage",
                    "Availability updated successfully."
                );

            } else if ("delete".equals(action)) {

                int itemId = parsePositiveId(
                    request.getParameter("itemId")
                );

                boolean deleted = menuItemDAO.deleteItem(itemId);

                session.setAttribute(
                    "adminMessage",
                    deleted
                        ? "Menu item deleted successfully."
                        : "This item is linked to previous orders. "
                          + "Make it unavailable instead."
                );

            } else {

                throw new IllegalArgumentException(
                    "Invalid menu action."
                );
            }

            session.removeAttribute("adminError");

        } catch (IllegalArgumentException e) {

            session.setAttribute(
                "adminError",
                e.getMessage()
            );

            session.removeAttribute("adminMessage");

        } catch (SQLException e) {

            throw new ServletException(
                "Unable to process menu item.", e
            );
        }

        response.sendRedirect(
            request.getContextPath() + "/admin/menu"
        );
    }

    private int parsePositiveId(String value) {

        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException(
                "Required ID is missing."
            );
        }

        int id = Integer.parseInt(value.trim());

        if (id <= 0) {
            throw new IllegalArgumentException(
                "Invalid ID."
            );
        }

        return id;
    }

    private BigDecimal parsePrice(String value) {

        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException(
                "Please enter a price."
            );
        }

        try {
            BigDecimal price = new BigDecimal(value.trim());

            if (price.compareTo(BigDecimal.ZERO) <= 0 ||
                price.scale() > 2 ||
                price.precision() > 10) {

                throw new IllegalArgumentException(
                    "Enter a valid positive price with up to 2 decimal places."
                );
            }

            return price;

        } catch (NumberFormatException e) {
            throw new IllegalArgumentException(
                "Invalid price format."
            );
        }
    }

    private void validateItem(int categoryId,
                              String itemName,
                              BigDecimal price,
                              String description) {

        if (categoryId <= 0 ||
            itemName == null ||
            itemName.trim().isEmpty() ||
            itemName.trim().length() > 150 ||
            price == null ||
            price.compareTo(BigDecimal.ZERO) <= 0 ||
            (description != null &&
             description.length() > 500)) {

            throw new IllegalArgumentException(
                "Please enter valid menu item details."
            );
        }
    }

    private String normalizeImageUrl(String imageUrl) {

        if (imageUrl == null || imageUrl.trim().isEmpty()) {
            return "";
        }

        String value = imageUrl.trim();

        if (value.length() > 500) {
            throw new IllegalArgumentException(
                "Image URL must not exceed 500 characters."
            );
        }

        try {
            URI uri = new URI(value);
            String scheme = uri.getScheme();

            if (uri.getHost() == null ||
                scheme == null ||
                (!"http".equalsIgnoreCase(scheme) &&
                 !"https".equalsIgnoreCase(scheme))) {

                throw new IllegalArgumentException(
                    "Please enter a valid HTTP or HTTPS image URL."
                );
            }

            return value;

        } catch (java.net.URISyntaxException e) {
            throw new IllegalArgumentException(
                "Invalid image URL."
            );
        }
    }
}
