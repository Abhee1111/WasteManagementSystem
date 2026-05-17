<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.waste.model.Complaint" %>
<%@ page import="com.waste.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedInUser");
    String userName = (loggedUser != null) ? loggedUser.getFullName() : "Admin";
    String userInitial = (userName != null && !userName.isEmpty()) ? String.valueOf(userName.charAt(0)).toUpperCase() : "A";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Complaints | WMS Admin</title>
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
            <div class="nav-label">Management</div>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-item" data-tooltip="Dashboard">
                <i data-lucide="layout-dashboard" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/allComplaints" class="nav-item active" data-tooltip="All Complaints">
                <i data-lucide="inbox" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">All Complaints</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/users" class="nav-item" data-tooltip="Manage Users">
                <i data-lucide="users" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Manage Users</span>
            </a>
            <div class="nav-label" style="margin-top:16px;">Account</div>
            <a href="${pageContext.request.contextPath}/logout" class="nav-item" data-tooltip="Logout">
                <i data-lucide="log-out" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Logout</span>
            </a>
        </nav>
        <div class="sidebar-footer">
            <div class="sidebar-user">
                <div class="user-avatar" style="background:linear-gradient(135deg, var(--primary), #84cc16); color:#0b1120; font-weight:800;"><%= userInitial %></div>
                <div class="user-info">
                    <div class="user-name"><%= userName %></div>
                    <div class="user-role">Administrator</div>
                </div>
            </div>
        </div>
    </aside>

    <div class="main-content" id="main-content">
        <div class="topbar">
            <div class="topbar-left">
                <div class="topbar-title">All Complaints</div>
                <div class="topbar-subtitle">View and manage all submitted complaints</div>
            </div>
            <div class="topbar-right">
                <div class="topbar-badge"><i data-lucide="shield" style="width:12px;height:12px;"></i> Admin Panel</div>
            </div>
        </div>

        <div class="page-content">
            <div class="section-card">
                <div class="section-header"><h2>Complaints List</h2></div>

                <div class="search-bar">
                    <form action="${pageContext.request.contextPath}/admin/allComplaints" method="get"
                          style="display:flex;gap:10px;width:100%;align-items:center;">
                        <div class="search-input-wrap">
                            <i data-lucide="search" style="width:16px;height:16px;"></i>
                            <input type="text" name="keyword" class="search-input"
                                   placeholder="Search by ID, title, location, status or user..."
                                   value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>" />
                        </div>
                        <button type="submit" class="btn-secondary">Search</button>
                        <% if (request.getAttribute("keyword") != null) { %>
                            <a href="${pageContext.request.contextPath}/admin/allComplaints" class="btn-secondary">Clear Filter</a>
                        <% } %>
                    </form>
                </div>

                <%
                    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
                    if (complaints != null && !complaints.isEmpty()) {
                %>
                <div style="overflow-x:auto;">
                <table>
                    <thead>
                        <tr><th>ID</th><th>Details</th><th>Submitted By</th><th>Location</th><th>Status</th><th>Submitted</th><th>Action</th></tr>
                    </thead>
                    <tbody>
                        <% for (Complaint c : complaints) {
                            String status = c.getStatus();
                            String badgeClass = "badge ";
                            if ("Pending".equals(status)) badgeClass += "badge-pending";
                            else if ("In Progress".equals(status)) badgeClass += "badge-inprogress";
                            else badgeClass += "badge-resolved";
                        %>
                        <tr>
                            <td style="color:var(--primary);font-weight:700;font-family:'Syne',sans-serif;font-size:13px;">#<%= c.getComplaintId() %></td>
                            <td>
                                <div style="font-weight:500;color:var(--text-main);"><%= c.getTitle() %></div>
                                <div style="font-size:12px;color:var(--text-muted);margin-top:2px;"><%= c.getSubmittedAt() %></div>
                            </td>
                            <td style="color:var(--text-muted);"><%= c.getUserName() %></td>
                            <td style="color:var(--text-muted);">
                                <%= c.getLocationName() %>
                                <% if (c.getLocationLink() != null && !c.getLocationLink().isEmpty()) { %>
                                    <a href="<%= c.getLocationLink() %>" target="_blank" style="display:inline-flex;align-items:center;gap:3px;font-size:12px;margin-left:6px;">
                                        <i data-lucide="map-pin" style="width:12px;height:12px;"></i>
                                    </a>
                                <% } %>
                            </td>
                            <td><span class="<%= badgeClass %>"><%= status %></span></td>
                            <td style="color:var(--text-muted);font-size:13px;"><%= c.getSubmittedAt() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/complaintDetail?id=<%= c.getComplaintId() %>"
                                   class="btn-secondary" style="padding:6px 14px;font-size:13px;">Manage</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                </div>
                <% } else { %>
                <table>
                    <thead>
                        <tr><th>ID</th><th>Details</th><th>Submitted By</th><th>Location</th><th>Priority</th><th>Status</th><th>Submitted</th><th>Action</th></tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td colspan="8" style="padding: 100px 20px; text-align: center; color: var(--text-subtle);">
                                <i data-lucide="clipboard-list" style="width:52px; height:52px; margin-bottom:16px; opacity:0.15;display:block;margin-left:auto;margin-right:auto;"></i>
                                <div style="font-size:16px; font-weight:600; color:var(--text-main);">No complaints found</div>
                                <p style="font-size:14px; margin-top:4px;">The system is currently clean. New submissions will appear here.</p>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <% } %>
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
