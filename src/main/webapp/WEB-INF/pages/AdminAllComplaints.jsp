<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.waste.model.Complaint" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Complaints - WMS Admin</title>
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

    <div class="dashboard-header">
        <h1>All Complaints</h1>
        <p>View and manage all submitted complaints.</p>
    </div>

    <!-- Error Message -->
    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <div class="table-container">

        <div class="table-header">
            <h2>Complaints List</h2>
        </div>

        <!-- Search Bar -->
        <div style="padding: 16px 24px; border-bottom: 1px solid #eee;">
            <form action="${pageContext.request.contextPath}/admin/allComplaints"
                  method="get" style="display:flex; gap:10px;">
                <input type="text" name="keyword"
                       placeholder="Search by title, location, status or user..."
                       value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>"
                       style="flex:1; padding:8px 12px; border:1px solid #ccc;
                              border-radius:8px; font-size:14px;" />
                <button type="submit" class="btn-secondary">Search</button>
                <% if (request.getAttribute("keyword") != null) { %>
                    <a href="${pageContext.request.contextPath}/admin/allComplaints"
                       class="btn-secondary">Clear</a>
                <% } %>
            </form>
        </div>

        <%
            List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
            if (complaints != null && !complaints.isEmpty()) {
        %>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>Submitted By</th>
                    <th>Location</th>
                    <th>Location Link</th>
                    <th>Status</th>
                    <th>Submitted</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for (Complaint c : complaints) { %>
                <tr>
                    <td><%= c.getComplaintId() %></td>
                    <td><%= c.getTitle() %></td>
                    <td><%= c.getUserName() %></td>
                    <td><%= c.getLocationName() %></td>
                    <td>
                        <% if (c.getLocationLink() != null && !c.getLocationLink().isEmpty()) { %>
                            <a href="<%= c.getLocationLink() %>" target="_blank"
                               style="color:#2e7d32;">View Map</a>
                        <% } else { %>
                            <span style="color:#999;">N/A</span>
                        <% } %>
                    </td>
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
                <% if (request.getAttribute("keyword") != null) { %>
                    No complaints found for "<%= request.getAttribute("keyword") %>".
                <% } else { %>
                    No complaints submitted yet.
                <% } %>
            </div>
        <% } %>

    </div>

</div>

</body>
</html>