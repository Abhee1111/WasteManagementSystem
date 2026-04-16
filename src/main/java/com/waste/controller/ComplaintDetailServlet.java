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

@WebServlet("/complaintDetail")
public class ComplaintDetailServlet extends HttpServlet {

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

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/myComplaints");
            return;
        }

        try {
            int complaintId = Integer.parseInt(idParam);
            Complaint complaint = complaintDAO.getComplaintById(complaintId);

            // Security check: complaint must belong to logged in user
            User user = (User) session.getAttribute("loggedInUser");
            if (complaint == null || complaint.getUserId() != user.getUserId()) {
                response.sendRedirect(request.getContextPath() + "/myComplaints");
                return;
            }

            request.setAttribute("complaint", complaint);
            request.getRequestDispatcher("/WEB-INF/pages/ComplaintDetail.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/myComplaints");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("/WEB-INF/pages/ComplaintDetail.jsp")
                   .forward(request, response);
        }
    }
}