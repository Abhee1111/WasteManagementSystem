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
                <img src="${pageContext.request.contextPath}/images/wms_logo.png" alt="WMS">
                <span class="sidebar-logo-text">WMS <span style="color:var(--warning)">Admin</span></span>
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
                <div class="user-avatar" style="background:linear-gradient(135deg,#f59e0b,#d97706);"><%= userInitial %></div>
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

            <div style="display:grid;grid-template-columns:1fr 1fr;gap:24px;align-items:start;">

                <!-- Left: Details -->
                <div class="section-card">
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
                                    <td class="dt-label">Submitted By</td>
                                    <td class="dt-value"><%= c.getUserName() %></td>
                                </tr>
                                <tr>
                                    <td class="dt-label">Description</td>
                                    <td class="dt-value" style="line-height:1.7;"><%= c.getDescription() %></td>
                                </tr>
                                <tr>
                                    <td class="dt-label">Location</td>
                                    <td class="dt-value"><%= c.getLocationName() %></td>
                                </tr>
                                <tr>
                                    <td class="dt-label">Location Link</td>
                                    <td class="dt-value">
                                        <% if (c.getLocationLink() != null && !c.getLocationLink().isEmpty()) { %>
                                            <a href="<%= c.getLocationLink() %>" target="_blank" style="display:inline-flex;align-items:center;gap:5px;">
                                                <i data-lucide="map-pin" style="width:14px;height:14px;"></i> View on Map
                                            </a>
                                        <% } else { %>
                                            <span style="color:var(--text-subtle);">Not provided</span>
                                        <% } %>
                                    </td>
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

                <!-- Right: Update Status -->
                <div class="section-card">
                    <div class="section-header">
                        <h2>Update Status</h2>
                    </div>
                    <div class="section-body">
                        <form action="${pageContext.request.contextPath}/admin/complaintDetail" method="post">
                            <input type="hidden" name="complaintId" value="<%= c.getComplaintId() %>" />

                            <div class="form-group">
                                <label for="status">New Status</label>
                                <select id="status" name="status" class="form-control">
                                    <option value="Pending" <%= "Pending".equals(status) ? "selected" : "" %>>⏳ Pending</option>
                                    <option value="In Progress" <%= "In Progress".equals(status) ? "selected" : "" %>>🔄 In Progress</option>
                                    <option value="Resolved" <%= "Resolved".equals(status) ? "selected" : "" %>>✅ Resolved</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="note">Note</label>
                                <textarea id="note" name="note" class="form-control"
                                          placeholder="Add a note about this status update..."
                                          required></textarea>
                            </div>

                            <button type="submit" class="btn-primary" style="width:auto;padding:12px 28px;">
                                <i data-lucide="save" style="width:15px;height:15px;"></i>
                                Update Status
                            </button>
                        </form>
                    </div>
                </div>

            </div>

            <!-- Update History -->
            <div class="section-card" style="margin-top:0;">
                <div class="section-header">
                    <h2>Update History</h2>
                </div>
                <%
                    List<Map<String, String>> updates = (List<Map<String, String>>) request.getAttribute("updates");
                    if (updates != null && !updates.isEmpty()) {
                %>
                <div style="overflow-x:auto;">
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
                            <td style="color:var(--text-muted);"><%= update.get("updatedBy") %></td>
                            <td style="color:var(--text-muted);font-size:13px;"><%= update.get("updatedAt") %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                </div>
                <% } else { %>
                    <div class="table-empty">
                        <i data-lucide="clock" style="width:32px;height:32px;color:var(--text-subtle);margin-bottom:8px;display:block;margin-left:auto;margin-right:auto;"></i>
                        No updates yet for this complaint.
                    </div>
                <% } %>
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
