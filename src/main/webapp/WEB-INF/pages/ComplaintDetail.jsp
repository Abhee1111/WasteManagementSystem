<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.waste.model.Complaint" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Detail - WMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <span class="navbar-brand">Smart Waste Management</span>
    <ul class="navbar-links">
        <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/myComplaints">My Complaints</a></li>
        <li><a href="${pageContext.request.contextPath}/submitComplaint">Submit Complaint</a></li>
        <li><a href="${pageContext.request.contextPath}/profile">Profile</a></li>
        <li><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
    </ul>
</nav>

<div class="dashboard-container">

    <div class="dashboard-header">
        <h1>Complaint Detail</h1>
        <p>Full details of your submitted complaint.</p>
    </div>

    <!-- Error Message -->
    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <%
        Complaint c = (Complaint) request.getAttribute("complaint");
        if (c != null) {
            String status = c.getStatus();
            String badgeClass = "badge ";
            if ("Pending".equals(status)) badgeClass += "badge-pending";
            else if ("In Progress".equals(status)) badgeClass += "badge-inprogress";
            else badgeClass += "badge-resolved";
    %>

    <div class="table-container">
        <div class="table-header">
            <h2><%= c.getTitle() %></h2>
            <span class="<%= badgeClass %>"><%= status %></span>
        </div>

        <div style="padding: 24px;">

            <table style="width:100%;">
                <tbody>
                    <tr>
                        <td style="padding:10px 0; color:#777; width:180px;">Complaint ID</td>
                        <td style="padding:10px 0; font-weight:500;">#<%= c.getComplaintId() %></td>
                    </tr>
                    <tr>
                        <td style="padding:10px 0; color:#777;">Title</td>
                        <td style="padding:10px 0;"><%= c.getTitle() %></td>
                    </tr>
                    <tr>
                        <td style="padding:10px 0; color:#777;">Description</td>
                        <td style="padding:10px 0;"><%= c.getDescription() %></td>
                    </tr>
                    <tr>
                        <td style="padding:10px 0; color:#777;">Location Name</td>
                        <td style="padding:10px 0;"><%= c.getLocationName() %></td>
                    </tr>
                    <tr>
                        <td style="padding:10px 0; color:#777;">Location Link</td>
                        <td style="padding:10px 0;">
                            <% if (c.getLocationLink() != null && !c.getLocationLink().isEmpty()) { %>
                                <a href="<%= c.getLocationLink() %>" target="_blank"
                                   style="color:#2e7d32;">View on Map</a>
                            <% } else { %>
                                <span style="color:#999;">Not provided</span>
                            <% } %>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:10px 0; color:#777;">Status</td>
                        <td style="padding:10px 0;">
                            <span class="<%= badgeClass %>"><%= status %></span>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:10px 0; color:#777;">Submitted At</td>
                        <td style="padding:10px 0;"><%= c.getSubmittedAt() %></td>
                    </tr>
                    <tr>
                        <td style="padding:10px 0; color:#777;">Last Updated</td>
                        <td style="padding:10px 0;"><%= c.getUpdatedAt() %></td>
                    </tr>
                </tbody>
            </table>

        </div>
    </div>

    <div style="margin-top: 20px;">
        <a href="${pageContext.request.contextPath}/myComplaints"
           class="btn-secondary">← Back to My Complaints</a>
    </div>

    <% } %>

</div>

</body>
</html>