package com.waste.controller;

import com.waste.dao.UserDAO;
import com.waste.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/pages/Register.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName").trim();
        String email = request.getParameter("email").trim();
        String phone = request.getParameter("phone").trim();
        String password = request.getParameter("password").trim();
        String retypePassword = request.getParameter("retypePassword").trim();

        // Full name: letters and spaces only
        if (!fullName.matches("[a-zA-Z ]+")) {
            request.setAttribute("error", "Full name must not contain numbers or special characters.");
            request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
            return;
        }

        // Email format
        if (!email.matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$")) {
            request.setAttribute("error", "Invalid email format.");
            request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
            return;
        }

        // Phone: exactly 10 digits
        if (!phone.matches("^[0-9]{10}$")) {
            request.setAttribute("error", "Phone number must be exactly 10 digits.");
            request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
            return;
        }

        // Password: cannot be empty
        if (password.isEmpty()) {
            request.setAttribute("error", "Password cannot be empty.");
            request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
            return;
        }

        // Password match
        if (!password.equals(retypePassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
            return;
        }

        // Database duplicate checks
        try {
            if (userDAO.emailExists(email)) {
                request.setAttribute("error", "Email already registered.");
                request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
                return;
            }

            if (userDAO.phoneExists(phone)) {
                request.setAttribute("error", "Phone number already registered.");
                request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
                return;
            }

            // Save user
            User user = new User();
            user.setFullName(fullName);
            user.setEmail(email);
            user.setPhone(phone);
            user.setPassword(password);

            boolean success = userDAO.registerUser(user);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/login?registered=true");
            } else {
                request.setAttribute("error", "Registration failed. Please try again.");
                request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(request, response);
        }
    }
}