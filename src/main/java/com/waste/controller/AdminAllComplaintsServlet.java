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

@WebServlet("/admin/allComplaints")
public class AdminAllComplaintsServlet extends HttpServlet {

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

        String keyword = request.getParameter("keyword");

        try {
            List<Complaint> complaints;

            if (keyword != null && !keyword.trim().isEmpty()) {
                complaints = complaintDAO.searchAllComplaints(keyword.trim());
                request.setAttribute("keyword", keyword.trim());
            } else {
                complaints = complaintDAO.getAllComplaints();
            }

            request.setAttribute("complaints", complaints);
            request.getRequestDispatcher("/WEB-INF/pages/AdminAllComplaints.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/AdminAllComplaints.jsp")
                   .forward(request, response);
        }
    }
}