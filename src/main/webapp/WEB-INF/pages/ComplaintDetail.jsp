<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.waste.model.Complaint" %>
<%@ page import="com.waste.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedInUser");
    String userName = (loggedUser != null) ? loggedUser.getFullName() : "User";
    String userInitial = (userName != null && !userName.isEmpty()) ? String.valueOf(userName.charAt(0)).toUpperCase() : "U";
    Complaint c = (Complaint) request.getAttribute("complaint");
    String status = (c != null) ? c.getStatus() : "";
    String badgeClass = "badge ";
    if ("Pending".equals(status)) badgeClass += "badge-pending";
    else if ("In Progress".equals(status)) badgeClass += "badge-inprogress";
    else badgeClass += "badge-resolved";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Detail | WMS</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>
<div class="app-layout">

    <aside class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <div class="sidebar-logo">
                <img src="${pageContext.request.contextPath}/images/wms_logo.png" alt="WMS">
                <span class="sidebar-logo-text">Waste<span style="color:var(--primary)">MS</span></span>
            </div>
            <button class="sidebar-toggle" onclick="toggleSidebar()">
                <i data-lucide="panel-left-close" style="width:16px;height:16px;" id="toggle-icon"></i>
            </button>
        </div>
        <nav class="sidebar-nav">
            <div class="nav-label">Navigation</div>
            <a href="${pageContext.request.contextPath}/dashboard" class="nav-item" data-tooltip="Dashboard">
                <i data-lucide="layout-dashboard" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/myComplaints" class="nav-item active" data-tooltip="My Complaints">
                <i data-lucide="clipboard-list" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">My Complaints</span>
            </a>
            <a href="${pageContext.request.contextPath}/submitComplaint" class="nav-item" data-tooltip="Submit Complaint">
                <i data-lucide="plus-circle" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Submit Complaint</span>
            </a>
            <div class="nav-label" style="margin-top:16px;">Account</div>
            <a href="${pageContext.request.contextPath}/profile" class="nav-item" data-tooltip="Profile">
                <i data-lucide="user-circle" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">My Profile</span>
            </a>
            <a href="${pageContext.request.contextPath}/logout" class="nav-item" data-tooltip="Logout">
                <i data-lucide="log-out" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Logout</span>
            </a>
        </nav>
        <div class="sidebar-footer">
            <div class="sidebar-user">
                <div class="user-avatar"><%= userInitial %></div>
                <div class="user-info">
                    <div class="user-name"><%= userName %></div>
                    <div class="user-role">Citizen</div>
                </div>
            </div>
        </div>
    </aside>

    <div class="main-content" id="main-content">
        <div class="topbar">
            <div class="topbar-left">
                <div class="topbar-title">Complaint Detail</div>
                <div class="topbar-subtitle">Full details of your submitted complaint</div>
            </div>
            <div class="topbar-right">
                <a href="${pageContext.request.contextPath}/myComplaints" class="btn-secondary">
                    <i data-lucide="arrow-left" style="width:14px;height:14px;"></i>
                    Back to My Complaints
                </a>
            </div>
        </div>

        <div class="page-content">

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <% if (c != null) { %>
            <div class="section-card" style="max-width:760px;">
                <div class="section-header">
                    <h2><%= c.getTitle() %></h2>
                    <span class="<%= badgeClass %>"><%= status %></span>
                </div>
                <div class="section-body">
                    <table class="detail-table">
                        <tbody>
                            <tr>
                                <td class="dt-label">Complaint ID</td>
                                <td class="dt-value" style="color:var(--text-muted);">#<%= c.getComplaintId() %></td>
                            </tr>
                            <tr>
                                <td class="dt-label">Title</td>
                                <td class="dt-value"><%= c.getTitle() %></td>
                            </tr>
                            <tr>
                                <td class="dt-label">Description</td>
                                <td class="dt-value" style="line-height:1.7;"><%= c.getDescription() %></td>
                            </tr>
                            <tr>
                                <td class="dt-label">Location Name</td>
                                <td class="dt-value"><%= c.getLocationName() %></td>
                            </tr>
                            <tr>
                                <td class="dt-label">Location Link</td>
                                <td class="dt-value">
                                    <% if (c.getLocationLink() != null && !c.getLocationLink().isEmpty()) { %>
                                        <a href="<%= c.getLocationLink() %>" target="_blank"
                                           style="display:inline-flex;align-items:center;gap:5px;">
                                            <i data-lucide="map-pin" style="width:14px;height:14px;"></i>
                                            View on Map
                                        </a>
                                    <% } else { %>
                                        <span style="color:var(--text-subtle);">Not provided</span>
                                    <% } %>
                                </td>
                            </tr>
                            <tr>
                                <td class="dt-label">Status</td>
                                <td class="dt-value"><span class="<%= badgeClass %>"><%= status %></span></td>
                            </tr>
                            <tr>
                                <td class="dt-label">Submitted At</td>
                                <td class="dt-value" style="color:var(--text-muted);"><%= c.getSubmittedAt() %></td>
                            </tr>
                            <tr>
                                <td class="dt-label">Last Updated</td>
                                <td class="dt-value" style="color:var(--text-muted);"><%= c.getUpdatedAt() %></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <% } %>

        </div>
    </div>
</div>
<script>
    lucide.createIcons();
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        const main = document.getElementById('main-content');
        const icon = document.getElementById('toggle-icon');
        const collapsed = sidebar.classList.toggle('collapsed');
        main.classList.toggle('sidebar-collapsed', collapsed);
        icon.setAttribute('data-lucide', collapsed ? 'panel-left-open' : 'panel-left-close');
        lucide.createIcons();
        localStorage.setItem('sidebar-collapsed', collapsed);
    }
    if (localStorage.getItem('sidebar-collapsed') === 'true') {
        document.getElementById('sidebar').classList.add('collapsed');
        document.getElementById('main-content').classList.add('sidebar-collapsed');
        const icon = document.getElementById('toggle-icon');
        if (icon) { icon.setAttribute('data-lucide', 'panel-left-open'); lucide.createIcons(); }
    }
</script>
</body>
</html>
