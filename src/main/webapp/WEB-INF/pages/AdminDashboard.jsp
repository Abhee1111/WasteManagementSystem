<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.waste.model.Complaint" %>
<%@ page import="com.waste.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - WMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <span class="navbar-brand">WMS Admin Panel</span>
    <ul class="navbar-links">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/allComplaints">All Complaints</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/users">Users</a></li>
        <li><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
    </ul>
</nav>

<div class="dashboard-container">

    <!-- Header -->
    <div class="dashboard-header">
        <h1>Welcome, <%= ((User) session.getAttribute("loggedInUser")).getFullName() %>!</h1>
        <p>Admin Dashboard — manage and resolve waste complaints.</p>
    </div>

    <!-- Error Message -->
    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <!-- Stats Cards -->
    <div class="stats-grid">
        <div class="stat-card">
            <h3>Total Complaints</h3>
            <p><%= request.getAttribute("total") %></p>
        </div>
        <div class="stat-card">
            <h3>Pending</h3>
            <p><%= request.getAttribute("pending") %></p>
        </div>
        <div class="stat-card">
            <h3>In Progress</h3>
            <p><%= request.getAttribute("inProgress") %></p>
        </div>
        <div class="stat-card">
            <h3>Resolved</h3>
            <p><%= request.getAttribute("resolved") %></p>
        </div>
    </div>

    <!-- Recent Complaints Table -->
    <div class="table-container">
        <div class="table-header">
            <h2>Recent Complaints</h2>
            <a href="${pageContext.request.contextPath}/admin/allComplaints"
               class="btn-secondary">View All</a>
        </div>

        <%
            List<Complaint> recentComplaints = (List<Complaint>) request.getAttribute("recentComplaints");
            if (recentComplaints != null && !recentComplaints.isEmpty()) {
        %>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>Submitted By</th>
                    <th>Location</th>
                    <th>Status</th>
                    <th>Submitted</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for (Complaint c : recentComplaints) { %>
                <tr>
                    <td><%= c.getComplaintId() %></td>
                    <td><%= c.getTitle() %></td>
                    <td><%= c.getUserName() %></td>
                    <td><%= c.getLocationName() %></td>
                    <td>
                        <%
                            String status = c.getStatus();
                            String badgeClass = "badge ";
                            if ("Pending".equals(status)) badgeClass += "badge-pending";
                            else if ("In Progress".equals(status)) badgeClass += "badge-inprogress";
                            else badgeClass += "badge-resolved";
                        %>
                        <span class="<%= badgeClass %>"><%= status %></span>
                    </td>
                    <td><%= c.getSubmittedAt() %></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/complaintDetail?id=<%= c.getComplaintId() %>"
                           class="btn-secondary">Manage</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <div style="padding: 40px; text-align: center; color: #777;">
                No complaints submitted yet.
            </div>
        <% } %>
    </div>

</div>

</body>
</html>