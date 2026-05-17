<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.waste.model.Complaint" %>
<%@ page import="com.waste.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    User loggedUser = (User) session.getAttribute("loggedInUser");
    String userName = (loggedUser != null) ? loggedUser.getFullName() : "Admin";
    String userInitial = (userName != null && !userName.isEmpty()) ? String.valueOf(userName.charAt(0)).toUpperCase() : "A";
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
    <title>Manage Complaint | WMS Admin</title>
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
                <div class="topbar-title">Manage Complaint</div>
                <div class="topbar-subtitle">View details and update complaint status</div>
            </div>
            <div class="topbar-right">
                <a href="${pageContext.request.contextPath}/admin/allComplaints" class="btn-secondary">
                    <i data-lucide="arrow-left" style="width:14px;height:14px;"></i>
                    Back to All Complaints
                </a>
            </div>
        </div>

        <div class="page-content">

            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="alert alert-success">
                    <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    Complaint status updated successfully!
                </div>
            <% } %>
            <% if ("true".equals(request.getParameter("error"))) { %>
                <div class="alert alert-error">
                    <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    Something went wrong. Please try again.
                </div>
            <% } %>

            <% if (c != null) { %>

            <div style="display:grid;grid-template-columns:1.5fr 1fr;gap:24px;align-items:start;margin-bottom:24px;">

                <!-- Complaint details -->
                <div class="section-card" style="animation: cardFadeIn 0.5s ease both;">
                    <div class="section-header">
                        <div style="display:flex; align-items:center; gap:12px;">
                            <div style="width:40px; height:40px; border-radius:10px; background:var(--error-muted); color:var(--error); display:flex; align-items:center; justify-content:center;">
                                <i data-lucide="trash-2"></i>
                            </div>
                            <div>
                                <h2 style="margin-bottom:2px;"><%= c.getTitle() %></h2>
                                <div style="display:flex; align-items:center; gap:8px;">
                                    <span class="<%= badgeClass %>"><%= status %></span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="section-body">
                        <table class="detail-table">
                            <tbody>
                                <tr>
                                    <td class="dt-label">Complaint ID</td>
                                    <td class="dt-value" style="color:var(--primary); font-weight:700; font-family:'Syne',sans-serif;">#<%= c.getComplaintId() %></td>
                                </tr>
                                <tr>
                                    <td class="dt-label">Submitted By</td>
                                    <td class="dt-value">
                                        <div style="display:flex; align-items:center; gap:8px;">
                                            <div style="width:24px;height:24px;border-radius:50%;background:var(--primary);color:#0b1120;display:flex;align-items:center;justify-content:center;font-size:10px;font-weight:800;">
                                                <%= c.getUserName() != null && !c.getUserName().isEmpty() ? String.valueOf(c.getUserName().charAt(0)).toUpperCase() : "U" %>
                                            </div>
                                            <span><%= c.getUserName() %></span>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="dt-label">Description</td>
                                    <td class="dt-value" style="line-height:1.7; color:var(--text-main);"><%= c.getDescription() %></td>
                                </tr>
                                <tr>
                                    <td class="dt-label">Location</td>
                                    <td class="dt-value">
                                        <div style="margin-bottom:8px;"><%= c.getLocationName() %></div>
                                        <% if (c.getLocationLink() != null && !c.getLocationLink().isEmpty()) { %>
                                        <a href="<%= c.getLocationLink() %>" target="_blank" class="btn-secondary" style="display:inline-flex;align-items:center;gap:8px; font-size:12px; padding:6px 12px;">
                                            <i data-lucide="map" style="width:14px;height:14px;"></i> Open Geographic Data
                                        </a>
                                        <% } %>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="dt-label">Timeline</td>
                                    <td class="dt-value">
                                        <div style="font-size:12px; margin-bottom:4px; color:var(--text-muted);">
                                            <i data-lucide="calendar" style="width:12px;height:12px;"></i>
                                            Submitted: <b><%= c.getSubmittedAt() %></b>
                                        </div>
                                        <div style="font-size:12px; color:var(--text-subtle);">
                                            <i data-lucide="clock" style="width:12px;height:12px;"></i>
                                            Last Update: <b><%= c.getUpdatedAt() %></b>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Operation Control Panel -->
                <div class="section-card" style="background:var(--surface-3); border-color:var(--primary-glow); animation: cardFadeIn 0.5s ease 0.1s both;">
                    <div class="section-header">
                        <h2>Operation Control</h2>
                        <div class="topbar-badge" style="background:rgba(163,230,53,0.1); color:var(--primary); font-size:10px;">ACTION REQUIRED</div>
                    </div>
                    <div class="section-body">
                        <form action="${pageContext.request.contextPath}/admin/complaintDetail" method="post">
                            <input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>" />

                            <div class="form-group">
                                <label for="status" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px; color:var(--text-subtle);">Update Operational Phase</label>
                                <select id="status" name="status" class="form-control" style="background:var(--surface-2);">
                                    <option value="Pending" <%= "Pending".equals(status) ? "selected" : "" %>>⏳ Pending Verification</option>
                                    <option value="In Progress" <%= "In Progress".equals(status) ? "selected" : "" %>>🔄 Resource Dispatched</option>
                                    <option value="Resolved" <%= "Resolved".equals(status) ? "selected" : "" %>>✅ Mission Accomplished</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="note" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px; color:var(--text-subtle);">Log Entry</label>
                                <textarea id="note" name="note" class="form-control"
                                          style="background:var(--surface-2); height:100px;"
                                          placeholder="Document the current status update for the citizen..."
                                          required></textarea>
                            </div>

                            <button type="submit" class="btn-primary" style="width:100%; padding:14px; border-radius:12px;">
                                <i data-lucide="zap" style="width:16px;height:16px;"></i>
                                Execute Phase Transition
                            </button>
                        </form>
                    </div>
                </div>

            </div>

            <!-- Operation Logs / Update History -->
            <div class="section-card" style="animation: cardFadeIn 0.5s ease 0.2s both;">
                <div class="section-header">
                    <h2>Operation Logs</h2>
                    <div style="font-size:12px; color:var(--text-muted);">Historical tracking data</div>
                </div>
                <%
                    List<Map<String, String>> updates = (List<Map<String, String>>) request.getAttribute("updates");
                    if (updates != null && !updates.isEmpty()) {
                %>
                <div style="overflow-x:auto;">
                <table>
                    <thead>
                        <tr><th>Log Entry</th><th>Authorized By</th><th>Timestamp</th><th>Status</th></tr>
                    </thead>
                    <tbody>
                        <% for (Map<String, String> update : updates) {
                            String updateStatus = update.get("status") != null ? update.get("status") : update.get("note");
                            String logBadge = "badge ";
                            if (updateStatus != null && updateStatus.contains("Pending")) logBadge += "badge-pending";
                            else if (updateStatus != null && updateStatus.contains("Progress")) logBadge += "badge-inprogress";
                            else logBadge += "badge-resolved";
                        %>
                        <tr>
                            <td>
                                <div style="font-weight:500;"><%= update.get("note") %></div>
                            </td>
                            <td style="color:var(--text-muted);"><%= update.get("updatedBy") %></td>
                            <td style="color:var(--text-muted);font-size:13px;"><%= update.get("updatedAt") %></td>
                            <td><span class="<%= logBadge %>"><%= update.get("status") != null ? update.get("status").toUpperCase() : status.toUpperCase() %></span></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                </div>
                <% } else { %>
                <table>
                    <thead>
                        <tr><th>Log Entry</th><th>Authorized By</th><th>Timestamp</th><th>Status</th></tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td colspan="4" style="padding: 60px 20px; text-align: center; color: var(--text-subtle);">
                                <i data-lucide="clock" style="width:36px; height:36px; margin-bottom:12px; opacity:0.15;display:block;margin-left:auto;margin-right:auto;"></i>
                                <div style="font-size:14px; font-weight:500;">No operation logs yet</div>
                                <p style="font-size:13px; margin-top:4px;">Status updates will be recorded here.</p>
                            </td>
                        </tr>
                    </tbody>
                </table>
                <% } %>
            </div>

            <% } %>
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
