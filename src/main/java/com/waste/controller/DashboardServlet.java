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

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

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

        User user = (User) session.getAttribute("loggedInUser");
        int userId = user.getUserId();

        try {
            // Get stats for this user
            int pending = complaintDAO.countByStatusForUser(userId, "Pending");
            int inProgress = complaintDAO.countByStatusForUser(userId, "In Progress");
            int resolved = complaintDAO.countByStatusForUser(userId, "Resolved");
            int total = complaintDAO.countByUserId(userId);

            // Get 5 most recent complaints
            List<Complaint> recentComplaints = complaintDAO.getRecentComplaints(userId, 5);

            // Set as request attributes
            request.setAttribute("pending", pending);
            request.setAttribute("inProgress", inProgress);
            request.setAttribute("resolved", resolved);
            request.setAttribute("total", total);
            request.setAttribute("recentComplaints", recentComplaints);

            request.getRequestDispatcher("/WEB-INF/pages/Dashboard.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/Dashboard.jsp")
                   .forward(request, response);
        }
    }
}