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

@WebServlet("/submitComplaint")
public class SubmitComplaintServlet extends HttpServlet {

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

        request.getRequestDispatcher("/WEB-INF/pages/SubmitComplaint.jsp")
               .forward(request, response);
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

        String title = request.getParameter("title").trim();
        String description = request.getParameter("description").trim();
        String locationName = request.getParameter("locationName").trim();
        String locationLink = request.getParameter("locationLink").trim();

        // Validate title
        if (title.isEmpty()) {
            request.setAttribute("error", "Title cannot be empty.");
            request.getRequestDispatcher("/WEB-INF/pages/SubmitComplaint.jsp")
                   .forward(request, response);
            return;
        }

        // Validate description
        if (description.isEmpty()) {
            request.setAttribute("error", "Description cannot be empty.");
            request.getRequestDispatcher("/WEB-INF/pages/SubmitComplaint.jsp")
                   .forward(request, response);
            return;
        }

        // Validate location name
        if (locationName.isEmpty()) {
            request.setAttribute("error", "Location name cannot be empty.");
            request.getRequestDispatcher("/WEB-INF/pages/SubmitComplaint.jsp")
                   .forward(request, response);
            return;
        }

        // Validate location link (optional but if provided must start with http)
        if (!locationLink.isEmpty() && !locationLink.startsWith("http://")
                && !locationLink.startsWith("https://")) {
            request.setAttribute("error", "Location link must start with http:// or https://");
            request.getRequestDispatcher("/WEB-INF/pages/SubmitComplaint.jsp")
                   .forward(request, response);
            return;
        }

        try {
            User user = (User) session.getAttribute("loggedInUser");

            Complaint complaint = new Complaint();
            complaint.setUserId(user.getUserId());
            complaint.setTitle(title);
            complaint.setDescription(description);
            complaint.setLocationName(locationName);
            complaint.setLocationLink(locationLink.isEmpty() ? null : locationLink);

            boolean success = complaintDAO.submitComplaint(complaint);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/myComplaints?success=true");
            } else {
                request.setAttribute("error", "Failed to submit complaint. Please try again.");
                request.getRequestDispatcher("/WEB-INF/pages/SubmitComplaint.jsp")
                       .forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/SubmitComplaint.jsp")
                   .forward(request, response);
        }
    }
}