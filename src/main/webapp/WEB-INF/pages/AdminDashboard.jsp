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
    <title>Admin Dashboard | WMS</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>
<div class="app-layout">

    <!-- SIDEBAR -->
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
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-item active" data-tooltip="Dashboard">
                <i data-lucide="layout-dashboard" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/allComplaints" class="nav-item" data-tooltip="All Complaints">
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

    <!-- MAIN -->
    <div class="main-content" id="main-content">
        <div class="topbar">
            <div class="topbar-left">
                <div class="topbar-title">Admin Dashboard</div>
                <div class="topbar-subtitle">Overview of all system activity</div>
            </div>
            <div class="topbar-right">
                <div class="topbar-badge">
                    <i data-lucide="shield" style="width:12px;height:12px;"></i>
                    Admin Panel
                </div>
            </div>
        </div>

        <div class="page-content">

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <!-- Stats -->
            <div class="stats-grid">
                <div class="stat-card total">
                    <div class="stat-icon total"><i data-lucide="inbox" style="width:20px;height:20px;"></i></div>
                    <div class="stat-label">Total Complaints</div>
                    <div class="stat-value"><%= request.getAttribute("total") %></div>
                </div>
                <div class="stat-card pending">
                    <div class="stat-icon pending"><i data-lucide="clock" style="width:20px;height:20px;"></i></div>
                    <div class="stat-label">Pending</div>
                    <div class="stat-value"><%= request.getAttribute("pending") %></div>
                </div>
                <div class="stat-card inprogress">
                    <div class="stat-icon inprogress"><i data-lucide="loader" style="width:20px;height:20px;"></i></div>
                    <div class="stat-label">In Progress</div>
                    <div class="stat-value"><%= request.getAttribute("inProgress") %></div>
                </div>
                <div class="stat-card resolved">
                    <div class="stat-icon resolved"><i data-lucide="check-circle-2" style="width:20px;height:20px;"></i></div>
                    <div class="stat-label">Resolved</div>
                    <div class="stat-value"><%= request.getAttribute("resolved") %></div>
                </div>
            </div>

            <!-- Recent Complaints -->
            <div class="section-card">
                <div class="section-header">
                    <h2>Recent Complaints</h2>
                    <a href="${pageContext.request.contextPath}/admin/allComplaints" class="btn-secondary">
                        View All <i data-lucide="arrow-right" style="width:14px;height:14px;"></i>
                    </a>
                </div>

                <%
                    List<Complaint> recentComplaints = (List<Complaint>) request.getAttribute("recentComplaints");
                    if (recentComplaints != null && !recentComplaints.isEmpty()) {
                %>
                <div style="overflow-x:auto;">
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
                        <% for (Complaint c : recentComplaints) {
                            String status = c.getStatus();
                            String badgeClass = "badge ";
                            if ("Pending".equals(status)) badgeClass += "badge-pending";
                            else if ("In Progress".equals(status)) badgeClass += "badge-inprogress";
                            else badgeClass += "badge-resolved";
                        %>
                        <tr>
                            <td style="color:var(--text-muted);font-size:13px;">#<%= c.getComplaintId() %></td>
                            <td style="font-weight:500;"><%= c.getTitle() %></td>
                            <td style="color:var(--text-muted);"><%= c.getUserName() %></td>
                            <td style="color:var(--text-muted);"><%= c.getLocationName() %></td>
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
                    <div class="table-empty">
                        <i data-lucide="inbox" style="width:40px;height:40px;color:var(--text-subtle);margin-bottom:12px;display:block;margin-left:auto;margin-right:auto;"></i>
                        No complaints submitted yet.
                    </div>
                <% } %>
            </div>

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
