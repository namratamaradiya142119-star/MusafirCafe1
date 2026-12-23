
package com.musafir.cafe.servlet;

import com.musafir.cafe.util.DB;

import java.io.IOException;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Base64;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private boolean verifyPassword(String password, String storedHash)
            throws Exception {

        if (password == null || storedHash == null) {
            return false;
        }

        String[] parts = storedHash.split("\\$");

        if (parts.length != 3 || !"SHA256".equals(parts[0])) {
            return false;
        }

        byte[] salt = Base64.getDecoder().decode(parts[1]);
        byte[] expectedHash = Base64.getDecoder().decode(parts[2]);

        MessageDigest md = MessageDigest.getInstance("SHA-256");
        md.update(salt);

        byte[] actualHash = md.digest(
            password.getBytes(java.nio.charset.StandardCharsets.UTF_8)
        );

        return MessageDigest.isEqual(expectedHash, actualHash);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null
                || email.trim().isEmpty() || password.isEmpty()) {

            request.setAttribute("error", "Please enter email and password.");

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
            return;
        }

        String sql =
            "SELECT user_id, full_name, password_hash, role "
            + "FROM users WHERE email = ?";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email.trim().toLowerCase());

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()
                        && verifyPassword(
                            password,
                            rs.getString("password_hash"))) {

                    String role = rs.getString("role");

                    if (role == null ||
                        (!"ADMIN".equalsIgnoreCase(role)
                        && !"CUSTOMER".equalsIgnoreCase(role))) {

                        request.setAttribute(
                            "error", "Your account has an invalid role.");

                        request.getRequestDispatcher("/login.jsp")
                               .forward(request, response);
                        return;
                    }

                    HttpSession oldSession = request.getSession(false);

                    if (oldSession != null) {
                        oldSession.invalidate();
                    }

                    HttpSession session = request.getSession(true);

                    session.setAttribute(
                        "userId", rs.getInt("user_id"));

                    session.setAttribute(
                        "userName", rs.getString("full_name"));

                    session.setAttribute(
                        "role", role.toUpperCase());

                    if ("ADMIN".equalsIgnoreCase(role)) {

                        response.sendRedirect(
                            request.getContextPath() + "/admin/dashboard");

                    } else {

                        response.sendRedirect(
                            request.getContextPath() + "/menu");
                    }

                } else {

                    request.setAttribute(
                        "error", "Invalid email or password.");

                    request.getRequestDispatcher("/login.jsp")
                           .forward(request, response);
                }
            }

        } catch (Exception e) {
            throw new ServletException("Login failed.", e);
        }
    }
}
