package com.waste.controller;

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
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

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

        try {
            // Get stats
            int total = complaintDAO.countAll();
            int pending = complaintDAO.countByStatus("Pending");
            int inProgress = complaintDAO.countByStatus("In Progress");
            int resolved = complaintDAO.countByStatus("Resolved");

            // Get recent 10 complaints
            List<Complaint> recentComplaints = complaintDAO.getRecentAllComplaints(10);

            // Set as request attributes
            request.setAttribute("total", total);
            request.setAttribute("pending", pending);
            request.setAttribute("inProgress", inProgress);
            request.setAttribute("resolved", resolved);
            request.setAttribute("recentComplaints", recentComplaints);

            request.getRequestDispatcher("/WEB-INF/pages/AdminDashboard.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/AdminDashboard.jsp")
                   .forward(request, response);
        }
    }
}