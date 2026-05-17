package com.waste.controller;

import com.waste.dao.UserDAO;
import com.waste.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    // Load the login page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Prevent browser from caching this page
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        // Show success message if redirected from registration
        String registered = request.getParameter("registered");
        if ("true".equals(registered)) {
            request.setAttribute("success", "User successfully registered! Proceed to login.");
        }

        request.getRequestDispatcher("/WEB-INF/pages/Login.jsp")
               .forward(request, response);
        
        String passwordReset = request.getParameter("passwordReset");
        if ("true".equals(passwordReset)) {
            request.setAttribute("success", "Password reset successfully! Please login with your new password.");
        }
    }

    // Handle login form submission
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();

        // Basic empty field check
        if (email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Email and password are required.");
            request.getRequestDispatcher("/WEB-INF/pages/Login.jsp").forward(request, response);
            return;
        }

        try {
            User user = userDAO.loginUser(email, password);

            if (user == null) {
                // Wrong credentials - update failed attempts
                User existingUser = userDAO.getUserByEmail(email);

                if (existingUser != null) {
                    int attempts = existingUser.getFailedAttempts() + 1;

                    if (attempts >= 5) {
                        userDAO.lockAccount(email);
                        request.setAttribute("error", "Your account has been locked due to too many failed attempts. Contact admin.");
                    } else {
                        userDAO.updateFailedAttempts(email, attempts);
                        request.setAttribute("error", "Invalid credentials. " + (5 - attempts) + " attempts remaining.");
                    }
                } else {
                    request.setAttribute("error", "Invalid credentials.");
                }

                request.getRequestDispatcher("/WEB-INF/pages/Login.jsp").forward(request, response);
                return;
            }

            // Check if account is locked
            if (user.isLocked()) {
                request.setAttribute("error", "Your account is locked. Please contact admin.");
                request.getRequestDispatcher("/WEB-INF/pages/Login.jsp").forward(request, response);
                return;
            }

            // Successful login - reset failed attempts
            userDAO.resetFailedAttempts(email);

            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userName", user.getFullName());
            session.setAttribute("userRole", user.getRole());
            session.setMaxInactiveInterval(30 * 60); // 30 minutes

            // Redirect based on role
            if ("admin".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/dashboard");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/Login.jsp").forward(request, response);
        }
    }
}