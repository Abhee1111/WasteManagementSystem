<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.waste.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedInUser");
    String userName = (loggedUser != null) ? loggedUser.getFullName() : "User";
    String userInitial = (userName != null && !userName.isEmpty()) ? String.valueOf(userName.charAt(0)).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Complaint | WMS</title>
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
                <img src="${pageContext.request.contextPath}/images/wms_logo.png" alt="WMS Logo" style="height:32px;width:auto;flex-shrink:0;">
                <span class="sidebar-logo-text">WMS</span>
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
            <a href="${pageContext.request.contextPath}/myComplaints" class="nav-item" data-tooltip="My Complaints">
                <i data-lucide="clipboard-list" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">My Complaints</span>
            </a>
            <a href="${pageContext.request.contextPath}/submitComplaint" class="nav-item active" data-tooltip="Submit Complaint">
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
                <div class="user-avatar" style="background:linear-gradient(135deg, var(--info), #2563eb); color:#fff; font-weight:800;"><%= userInitial %></div>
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
                <div class="topbar-title">Submit a Complaint</div>
                <div class="topbar-subtitle">Report a waste-related issue in your area</div>
            </div>
        </div>

        <div class="page-content">

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="alert alert-success">
                    <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    Complaint submitted successfully!
                </div>
            <% } %>

            <div class="section-card" style="max-width:720px;">
                <div class="section-header">
                    <h2>Complaint Details</h2>
                    <span style="font-size:13px;color:var(--text-muted);">Fields marked * are required</span>
                </div>
                <div class="section-body">
                    <form action="${pageContext.request.contextPath}/submitComplaint" method="post">
                        <div class="form-group">
                            <label for="title">Complaint Title *</label>
                            <input type="text" id="title" name="title" class="form-control"
                                   placeholder="e.g. Uncollected garbage near main road"
                                   value="<%= request.getParameter("title") != null ? request.getParameter("title") : "" %>"
                                   required />
                        </div>
                        <div class="form-group">
                            <label for="description">Description *</label>
                            <textarea id="description" name="description" class="form-control"
                                      placeholder="Describe the waste issue in detail — what you saw, when it started, how severe it is..."
                                      required><%= request.getParameter("description") != null ? request.getParameter("description") : "" %></textarea>
                        </div>
                        <div class="form-group">
                            <label for="locationName">Location Name *</label>
                            <input type="text" id="locationName" name="locationName" class="form-control"
                                   placeholder="e.g. Baneshwor, Kathmandu"
                                   value="<%= request.getParameter("locationName") != null ? request.getParameter("locationName") : "" %>"
                                   required />
                        </div>
                        <div class="form-group">
                            <label for="locationLink">
                                Location Link
                                <span style="color:var(--text-subtle);font-weight:400;font-size:12px;text-transform:none;letter-spacing:0;">(optional — paste Google Maps link)</span>
                            </label>
                            <input type="text" id="locationLink" name="locationLink" class="form-control"
                                   placeholder="https://maps.google.com/..."
                                   value="<%= request.getParameter("locationLink") != null ? request.getParameter("locationLink") : "" %>" />
                        </div>
                        <div style="display:flex;gap:12px;margin-top:8px;">
                            <button type="submit" class="btn-primary" style="width:auto;padding:12px 32px;">
                                <i data-lucide="send" style="width:15px;height:15px;"></i>
                                Submit Complaint
                            </button>
                            <a href="${pageContext.request.contextPath}/dashboard" class="btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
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
    function initSidebar() {
        lucide.createIcons();
        if (localStorage.getItem('sidebar-collapsed') === 'true') {
            const sidebar = document.getElementById('sidebar');
            const main = document.getElementById('main-content');
            const icon = document.getElementById('toggle-icon');
            if (sidebar) sidebar.classList.add('collapsed');
            if (main) main.classList.add('sidebar-collapsed');
            if (icon) { icon.setAttribute('data-lucide', 'panel-left-open'); lucide.createIcons(); }
        }
    }
    initSidebar();
</script>
</body>
</html>
