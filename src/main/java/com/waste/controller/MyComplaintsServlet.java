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

@WebServlet("/myComplaints")
public class MyComplaintsServlet extends HttpServlet {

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

        String keyword = request.getParameter("keyword");

        try {
            List<Complaint> complaints;

            if (keyword != null && !keyword.trim().isEmpty()) {
                complaints = complaintDAO.searchComplaintsByUser(userId, keyword.trim());
                request.setAttribute("keyword", keyword.trim());
            } else {
                complaints = complaintDAO.getComplaintsByUserId(userId);
            }

            request.setAttribute("complaints", complaints);
            request.getRequestDispatcher("/WEB-INF/pages/MyComplaints.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/MyComplaints.jsp")
                   .forward(request, response);
        }
    }
}