
package com.musafir.cafe.servlet;

import com.musafir.cafe.util.DB;
import java.io.IOException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Base64;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private String hashPassword(String password)
            throws Exception {

        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);

        MessageDigest md = MessageDigest.getInstance("SHA-256");
        md.update(salt);

        byte[] hash = md.digest(
            password.getBytes(java.nio.charset.StandardCharsets.UTF_8)
        );

        return "SHA256$"
            + Base64.getEncoder().encodeToString(salt)
            + "$"
            + Base64.getEncoder().encodeToString(hash);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        if (fullName == null || email == null || password == null
                || fullName.trim().isEmpty()
                || email.trim().isEmpty()
                || password.length() < 8) {

            request.setAttribute("error",
                "Enter your details and a password of at least 8 characters.");
            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        String sql =
            "INSERT INTO users "
            + "(full_name, email, password_hash, phone, role) "
            + "VALUES (?, ?, ?, ?, 'CUSTOMER')";

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement(
                 sql, PreparedStatement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, fullName.trim());
            ps.setString(2, email.trim().toLowerCase());
            ps.setString(3, hashPassword(password));
            ps.setString(4,
                phone == null || phone.trim().isEmpty()
                    ? null : phone.trim());

            ps.executeUpdate();

            int userId;

            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (!keys.next()) {
                    throw new SQLException("User ID was not generated.");
                }
                userId = keys.getInt(1);
            }

            HttpSession session = request.getSession();
            session.setAttribute("userId", userId);
            session.setAttribute("userName", fullName.trim());

            response.sendRedirect(
                request.getContextPath() + "/menu"
            );

        } catch (SQLException e) {

            if ("23000".equals(e.getSQLState())) {
                request.setAttribute("error",
                    "This email address is already registered.");
                request.getRequestDispatcher("/register.jsp")
                       .forward(request, response);
            } else {
                throw new ServletException(
                    "Registration failed.", e);
            }

        } catch (Exception e) {
            throw new ServletException(
                "Unable to register customer.", e);
        }
    }
}
