<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.waste.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Complaint - WMS</title>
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
        <h1>Submit a Complaint</h1>
        <p>Report a waste related issue in your area.</p>
    </div>

    <!-- Error Message -->
    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <!-- Success Message -->
    <% if ("true".equals(request.getParameter("success"))) { %>
        <div class="alert alert-success">
            Complaint submitted successfully!
        </div>
    <% } %>

    <div class="table-container">
        <div class="table-header">
            <h2>Complaint Details</h2>
        </div>

        <div style="padding: 24px;">
            <form action="${pageContext.request.contextPath}/submitComplaint" method="post">

                <div class="form-group">
                    <label for="title">Complaint Title</label>
                    <input type="text" id="title" name="title"
                           placeholder="e.g. Uncollected garbage near main road"
                           value="<%= request.getParameter("title") != null ? request.getParameter("title") : "" %>"
                           required />
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description"
                              placeholder="Describe the waste issue in detail..."
                              required><%= request.getParameter("description") != null ? request.getParameter("description") : "" %></textarea>
                </div>

                <div class="form-group">
                    <label for="locationName">Location Name</label>
                    <input type="text" id="locationName" name="locationName"
                           placeholder="e.g. Baneshwor, Kathmandu"
                           value="<%= request.getParameter("locationName") != null ? request.getParameter("locationName") : "" %>"
                           required />
                </div>

                <div class="form-group">
                    <label for="locationLink">Location Link <span style="color:#999; font-weight:400;">(optional)</span></label>
                    <input type="text" id="locationLink" name="locationLink"
                           placeholder="e.g. https://maps.google.com/..."
                           value="<%= request.getParameter("locationLink") != null ? request.getParameter("locationLink") : "" %>" />
                </div>

                <div style="display:flex; gap:12px; margin-top: 10px;">
                    <button type="submit" class="btn-primary" style="width:auto; padding: 10px 30px;">
                        Submit Complaint
                    </button>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn-secondary">
                        Cancel
                    </a>
                </div>

            </form>
        </div>
    </div>

</div>

</body>
</html>