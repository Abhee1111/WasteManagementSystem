package com.waste.controller;

import com.waste.config.DBConfig;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("verifyPhone".equals(action)) {
            handlePhoneVerification(request, response);
        } else if ("resetPassword".equals(action)) {
            handlePasswordReset(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/forgotPassword");
        }
    }

    // ── Step 1: Verify phone number ──────────────────────────────────────────
    private void handlePhoneVerification(HttpServletRequest request,
                                         HttpServletResponse response)
            throws ServletException, IOException {

        String phone = request.getParameter("phone") == null
                       ? "" : request.getParameter("phone").trim();

        if (phone.isEmpty()) {
            request.setAttribute("error", "Please enter your phone number.");
            request.setAttribute("step", "phone");
            request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
                   .forward(request, response);
            return;
        }

        if (!phone.matches("^[0-9]{10}$")) {
            request.setAttribute("error", "Phone number must be exactly 10 digits.");
            request.setAttribute("step", "phone");
            request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
                   .forward(request, response);
            return;
        }

        // Check if phone exists in DB
        boolean exists = phoneExists(phone);

        if (!exists) {
            request.setAttribute("error", "No account found with that phone number.");
            request.setAttribute("step", "phone");
            request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
                   .forward(request, response);
            return;
        }

        // Phone verified — show password reset form
        request.setAttribute("step", "reset");
        request.setAttribute("verifiedPhone", phone);
        request.setAttribute("success", "Phone number verified! Please set your new password.");
        request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
               .forward(request, response);
    }

    // ── Step 2: Reset password ───────────────────────────────────────────────
    private void handlePasswordReset(HttpServletRequest request,
                                     HttpServletResponse response)
            throws ServletException, IOException {

        String phone           = request.getParameter("phone") == null
                                 ? "" : request.getParameter("phone").trim();
        String newPassword     = request.getParameter("newPassword") == null
                                 ? "" : request.getParameter("newPassword").trim();
        String retypePassword  = request.getParameter("retypePassword") == null
                                 ? "" : request.getParameter("retypePassword").trim();

        // Validate
        if (phone.isEmpty() || newPassword.isEmpty() || retypePassword.isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.setAttribute("step", "reset");
            request.setAttribute("verifiedPhone", phone);
            request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
                   .forward(request, response);
            return;
        }

        if (!newPassword.equals(retypePassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.setAttribute("step", "reset");
            request.setAttribute("verifiedPhone", phone);
            request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
                   .forward(request, response);
            return;
        }

        if (newPassword.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters.");
            request.setAttribute("step", "reset");
            request.setAttribute("verifiedPhone", phone);
            request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
                   .forward(request, response);
            return;
        }

        // Update password in DB
        boolean updated = updatePassword(phone, newPassword);

        if (!updated) {
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.setAttribute("step", "reset");
            request.setAttribute("verifiedPhone", phone);
            request.getRequestDispatcher("/WEB-INF/pages/ForgotPassword.jsp")
                   .forward(request, response);
            return;
        }

        // Success — redirect to login
        response.sendRedirect(request.getContextPath()
                 + "/login?passwordReset=true");
    }

    // ── DB: Check if phone exists ────────────────────────────────────────────
    private boolean phoneExists(String phone) {
        String sql = "SELECT 1 FROM users WHERE phone = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            System.err.println("ForgotPasswordServlet - phoneExists: " + e.getMessage());
            return false;
        }
    }

    // ── DB: Update password by phone ─────────────────────────────────────────
    private boolean updatePassword(String phone, String newPassword) {
        String sql = "UPDATE users SET password = ?, failed_attempts = 0, " +
                     "is_locked = FALSE WHERE phone = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setString(2, phone);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("ForgotPasswordServlet - updatePassword: " + e.getMessage());
            return false;
        }
    }
}