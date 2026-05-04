package com.waste.controller;

import com.waste.config.DBConfig;
import com.waste.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    // -----------------------------------------------------------------------
    // doGet - Load the profile page with current user data
    // -----------------------------------------------------------------------
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User sessionUser = (User) session.getAttribute("loggedInUser");

        // Fetch fresh user data from DB in case it was updated elsewhere
        User freshUser = getUserById(sessionUser.getUserId());
        if (freshUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setAttribute("profileUser", freshUser);
        request.getRequestDispatcher("/WEB-INF/pages/Profile.jsp").forward(request, response);
    }

    // -----------------------------------------------------------------------
    // doPost - Handle profile update or password change
    // -----------------------------------------------------------------------
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User sessionUser = (User) session.getAttribute("loggedInUser");
        String action = request.getParameter("action");

        if ("updateProfile".equals(action)) {
            handleProfileUpdate(request, response, session, sessionUser);
        } else if ("changePassword".equals(action)) {
            handlePasswordChange(request, response, session, sessionUser);
        } else {
            response.sendRedirect(request.getContextPath() + "/profile");
        }
    }

    // -----------------------------------------------------------------------
    // Profile Info Update (full name and phone)
    // -----------------------------------------------------------------------
    private void handleProfileUpdate(HttpServletRequest request, HttpServletResponse response,
                                     HttpSession session, User sessionUser)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName") == null ? "" : request.getParameter("fullName").trim();
        String phone    = request.getParameter("phone")    == null ? "" : request.getParameter("phone").trim();

        // --- Validation ---
        if (fullName.isEmpty() || phone.isEmpty()) {
            forwardWithError(request, response, sessionUser, "Full name and phone cannot be empty.", "profile");
            return;
        }

        if (!fullName.matches("[a-zA-Z ]+")) {
            forwardWithError(request, response, sessionUser, "Full name must contain letters and spaces only.", "profile");
            return;
        }

        if (!phone.matches("^[0-9]{10}$")) {
            forwardWithError(request, response, sessionUser, "Phone number must be exactly 10 digits.", "profile");
            return;
        }

        // --- Check phone uniqueness (excluding current user) ---
        if (phoneExistsForOther(phone, sessionUser.getUserId())) {
            forwardWithError(request, response, sessionUser, "That phone number is already registered to another account.", "profile");
            return;
        }

        // --- Persist update ---
        boolean updated = updateProfileInDB(sessionUser.getUserId(), fullName, phone);
        if (!updated) {
            forwardWithError(request, response, sessionUser, "Something went wrong. Please try again.", "profile");
            return;
        }

        // --- Refresh session with new values ---
        sessionUser.setFullName(fullName);
        sessionUser.setPhone(phone);
        session.setAttribute("loggedInUser", sessionUser);
        session.setAttribute("userName", fullName);

        response.sendRedirect(request.getContextPath() + "/profile?updated=true");
    }

    // -----------------------------------------------------------------------
    // Password Change
    // -----------------------------------------------------------------------
    private void handlePasswordChange(HttpServletRequest request, HttpServletResponse response,
                                      HttpSession session, User sessionUser)
            throws ServletException, IOException {

        String currentPassword = request.getParameter("currentPassword") == null ? "" : request.getParameter("currentPassword").trim();
        String newPassword      = request.getParameter("newPassword")      == null ? "" : request.getParameter("newPassword").trim();
        String retypePassword   = request.getParameter("retypePassword")   == null ? "" : request.getParameter("retypePassword").trim();

        // --- Validation ---
        if (currentPassword.isEmpty() || newPassword.isEmpty() || retypePassword.isEmpty()) {
            forwardWithError(request, response, sessionUser, "All password fields are required.", "password");
            return;
        }

        if (!currentPassword.equals(sessionUser.getPassword())) {
            forwardWithError(request, response, sessionUser, "Current password is incorrect.", "password");
            return;
        }

        if (!newPassword.equals(retypePassword)) {
            forwardWithError(request, response, sessionUser, "New passwords do not match.", "password");
            return;
        }

        if (newPassword.length() < 6) {
            forwardWithError(request, response, sessionUser, "New password must be at least 6 characters.", "password");
            return;
        }

        if (newPassword.equals(currentPassword)) {
            forwardWithError(request, response, sessionUser, "New password must be different from the current password.", "password");
            return;
        }

        // --- Persist password ---
        boolean updated = updatePasswordInDB(sessionUser.getUserId(), newPassword);
        if (!updated) {
            forwardWithError(request, response, sessionUser, "Something went wrong. Please try again.", "password");
            return;
        }

        // --- Refresh session password ---
        sessionUser.setPassword(newPassword);
        session.setAttribute("loggedInUser", sessionUser);

        response.sendRedirect(request.getContextPath() + "/profile?passwordChanged=true");
    }

    // -----------------------------------------------------------------------
    // Helper - forward back with an error and the correct active tab
    // -----------------------------------------------------------------------
    private void forwardWithError(HttpServletRequest request, HttpServletResponse response,
                                  User sessionUser, String errorMessage, String activeTab)
            throws ServletException, IOException {

        User freshUser = getUserById(sessionUser.getUserId());
        request.setAttribute("profileUser", freshUser != null ? freshUser : sessionUser);
        request.setAttribute("errorMessage", errorMessage);
        request.setAttribute("activeTab", activeTab);  // "profile" or "password"
        request.getRequestDispatcher("/WEB-INF/pages/Profile.jsp").forward(request, response);
    }

    // -----------------------------------------------------------------------
    // DB - Fetch user by ID
    // -----------------------------------------------------------------------
    private User getUserById(int userId) {
        String sql = "SELECT user_id, full_name, email, phone, password, role, is_locked, failed_attempts " +
                     "FROM users WHERE user_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setUserId(rs.getInt("user_id"));
                    user.setFullName(rs.getString("full_name"));
                    user.setEmail(rs.getString("email"));
                    user.setPhone(rs.getString("phone"));
                    user.setPassword(rs.getString("password"));
                    user.setRole(rs.getString("role"));
                    user.setLocked(rs.getBoolean("is_locked"));
                    user.setFailedAttempts(rs.getInt("failed_attempts"));
                    return user;
                }
            }
        } catch (SQLException e) {
            System.err.println("ProfileServlet - getUserById error: " + e.getMessage());
        }
        return null;
    }

    // -----------------------------------------------------------------------
    // DB - Update full name and phone
    // -----------------------------------------------------------------------
    private boolean updateProfileInDB(int userId, String fullName, String phone) {
        String sql = "UPDATE users SET full_name = ?, phone = ? WHERE user_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, fullName);
            ps.setString(2, phone);
            ps.setInt(3, userId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("ProfileServlet - updateProfileInDB error: " + e.getMessage());
            return false;
        }
    }

    // -----------------------------------------------------------------------
    // DB - Update password
    // -----------------------------------------------------------------------
    private boolean updatePasswordInDB(int userId, String newPassword) {
        String sql = "UPDATE users SET password = ? WHERE user_id = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, newPassword);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("ProfileServlet - updatePasswordInDB error: " + e.getMessage());
            return false;
        }
    }

    // -----------------------------------------------------------------------
    // DB - Phone uniqueness check (excluding current user)
    // -----------------------------------------------------------------------
    private boolean phoneExistsForOther(String phone, int currentUserId) {
        String sql = "SELECT 1 FROM users WHERE phone = ? AND user_id != ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, phone);
            ps.setInt(2, currentUserId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            System.err.println("ProfileServlet - phoneExistsForOther error: " + e.getMessage());
            return false;
        }
    }
}