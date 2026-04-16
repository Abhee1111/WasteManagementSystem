package com.waste.controller;

import com.waste.config.DBConfig;
import com.waste.dao.ComplaintDAO;
import com.waste.model.Complaint;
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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/complaintDetail")
public class AdminComplaintDetailServlet extends HttpServlet {

    private ComplaintDAO complaintDAO = new ComplaintDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Check admin role
        User user = (User) session.getAttribute("loggedInUser");
        if (!"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/allComplaints");
            return;
        }

        try {
            int complaintId = Integer.parseInt(idParam);
            Complaint complaint = complaintDAO.getComplaintById(complaintId);

            if (complaint == null) {
                response.sendRedirect(request.getContextPath() + "/admin/allComplaints");
                return;
            }

            // Get complaint update history
            List<Map<String, String>> updates = getComplaintUpdates(complaintId);

            request.setAttribute("complaint", complaint);
            request.setAttribute("updates", updates);
            request.getRequestDispatcher("/WEB-INF/pages/AdminComplaintDetail.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/allComplaints");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/AdminComplaintDetail.jsp")
                   .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Check admin role
        User admin = (User) session.getAttribute("loggedInUser");
        if (!"admin".equals(admin.getRole())) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        String idParam = request.getParameter("complaintId");
        String newStatus = request.getParameter("status");
        String note = request.getParameter("note").trim();

        if (idParam == null || newStatus == null || note.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/allComplaints");
            return;
        }

        try {
            int complaintId = Integer.parseInt(idParam);
            int adminId = admin.getUserId();

            complaintDAO.updateComplaintStatus(complaintId, newStatus, adminId, note);

            response.sendRedirect(request.getContextPath() +
                "/admin/complaintDetail?id=" + complaintId + "&success=true");

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/allComplaints");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() +
                "/admin/complaintDetail?id=" + idParam + "&error=true");
        }
    }

    // Get update history for a complaint
    private List<Map<String, String>> getComplaintUpdates(int complaintId) throws SQLException {
        List<Map<String, String>> updates = new ArrayList<>();
        String query = "SELECT cu.note, cu.updated_at, u.full_name " +
                       "FROM complaint_updates cu " +
                       "JOIN users u ON cu.updated_by = u.user_id " +
                       "WHERE cu.complaint_id = ? " +
                       "ORDER BY cu.updated_at DESC";

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setInt(1, complaintId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> update = new HashMap<>();
                update.put("note", rs.getString("note"));
                update.put("updatedAt", rs.getTimestamp("updated_at").toString());
                update.put("updatedBy", rs.getString("full_name"));
                updates.add(update);
            }
        }
        return updates;
    }
}