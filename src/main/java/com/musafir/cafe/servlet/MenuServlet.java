
package com.musafir.cafe.servlet;

import com.musafir.cafe.dao.MenuItemDAO;
import com.musafir.cafe.model.MenuItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private MenuItemDAO menuItemDAO;

    @Override
    public void init() throws ServletException {
        menuItemDAO = new MenuItemDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<MenuItem> menuItems =
                    menuItemDAO.getAllAvailableItems();

            List<Map<String, Object>> categories =
                    menuItemDAO.getAllCategories();

            getServletContext().log(
                "MUSAFIR MENU: Items loaded = " + menuItems.size()
            );

            getServletContext().log(
                "MUSAFIR MENU: Categories loaded = " + categories.size()
            );

            request.setAttribute("menuItems", menuItems);
            request.setAttribute("categories", categories);

            request.getRequestDispatcher("/menu.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            getServletContext().log(
                "MUSAFIR MENU ERROR: Unable to load menu", e
            );

            throw new ServletException(
                "Unable to load café menu.", e
            );
        }
    }
}
