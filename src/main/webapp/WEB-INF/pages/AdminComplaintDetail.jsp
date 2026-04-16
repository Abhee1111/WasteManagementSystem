<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.waste.model.Complaint" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Complaint - WMS Admin</title>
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
        <h1>Manage Complaint</h1>
        <p>View details and update complaint status.</p>
    </div>

    <!-- Success Message -->
    <% if ("true".equals(request.getParameter("success"))) { %>
        <div class="alert alert-success">
            Complaint status updated successfully!
        </div>
    <% } %>

    <!-- Error Message -->
    <% if ("true".equals(request.getParameter("error"))) { %>
        <div class="alert alert-error">
            Something went wrong. Please try again.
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

    <!-- Complaint Details -->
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
                        <td style="padding:10px 0; color:#777;">Submitted By</td>
                        <td style="padding:10px 0;"><%= c.getUserName() %></td>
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
                        <td style="padding:10px 0; color:#777;">Current Status</td>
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

    <!-- Update Status Form -->
    <div class="table-container" style="margin-top: 24px;">
        <div class="table-header">
            <h2>Update Status</h2>
        </div>
        <div style="padding: 24px;">
            <form action="${pageContext.request.contextPath}/admin/complaintDetail"
                  method="post">

                <input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>" />

                <div class="form-group">
                    <label for="status">New Status</label>
                    <select id="status" name="status">
                        <option value="Pending" <%= "Pending".equals(status) ? "selected" : "" %>>
                            Pending
                        </option>
                        <option value="In Progress" <%= "In Progress".equals(status) ? "selected" : "" %>>
                            In Progress
                        </option>
                        <option value="Resolved" <%= "Resolved".equals(status) ? "selected" : "" %>>
                            Resolved
                        </option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="note">Note</label>
                    <textarea id="note" name="note"
                              placeholder="Add a note about this status update..."
                              required></textarea>
                </div>

                <div style="display:flex; gap:12px;">
                    <button type="submit" class="btn-primary"
                            style="width:auto; padding: 10px 30px;">
                        Update Status
                    </button>
                    <a href="${pageContext.request.contextPath}/admin/allComplaints"
                       class="btn-secondary">Back to All Complaints</a>
                </div>

            </form>
        </div>
    </div>

    <!-- Update History -->
    <div class="table-container" style="margin-top: 24px;">
        <div class="table-header">
            <h2>Update History</h2>
        </div>

        <%
            List<Map<String, String>> updates =
                (List<Map<String, String>>) request.getAttribute("updates");
            if (updates != null && !updates.isEmpty()) {
        %>
        <table>
            <thead>
                <tr>
                    <th>Note</th>
                    <th>Updated By</th>
                    <th>Updated At</th>
                </tr>
            </thead>
            <tbody>
                <% for (Map<String, String> update : updates) { %>
                <tr>
                    <td><%= update.get("note") %></td>
                    <td><%= update.get("updatedBy") %></td>
                    <td><%= update.get("updatedAt") %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <% } else { %>
            <div style="padding: 24px; text-align:center; color:#777;">
                No updates yet for this complaint.
            </div>
        <% } %>
    </div>

    <% } %>

</div>

</body>
</html>