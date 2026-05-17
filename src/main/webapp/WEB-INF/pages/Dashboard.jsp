<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.waste.model.Complaint" %>
<%@ page import="com.waste.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedInUser");
    String userName = (loggedUser != null) ? loggedUser.getFullName() : "User";
    String userInitial = (userName != null && !userName.isEmpty()) ? String.valueOf(userName.charAt(0)).toUpperCase() : "U";

    int total      = request.getAttribute("total")      != null ? (int) request.getAttribute("total")      : 0;
    int pending    = request.getAttribute("pending")    != null ? (int) request.getAttribute("pending")    : 0;
    int inProgress = request.getAttribute("inProgress") != null ? (int) request.getAttribute("inProgress") : 0;
    int resolved   = request.getAttribute("resolved")   != null ? (int) request.getAttribute("resolved")   : 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | WMS</title>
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
            <a href="${pageContext.request.contextPath}/dashboard" class="nav-item active" data-tooltip="Dashboard">
                <i data-lucide="layout-dashboard" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/myComplaints" class="nav-item" data-tooltip="My Complaints">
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
                <div class="topbar-title">Dashboard</div>
                <div class="topbar-subtitle">Welcome back, <%= userName %>!</div>
            </div>
            <div class="topbar-right">
                <div style="display:flex; align-items:center; gap:8px; margin-right:16px;">
                    <div class="pulse-indicator"></div>
                    <span style="font-size:12px; color:var(--primary); font-weight:600;">PORTAL ACTIVE</span>
                </div>
                <a href="${pageContext.request.contextPath}/submitComplaint" class="btn-primary" style="width:auto;padding:9px 18px;font-size:13px;">
                    <i data-lucide="plus" style="width:15px;height:15px;"></i>
                    New Complaint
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

            <!-- Stats -->
            <div class="stats-grid">
                <div class="stat-card total">
                    <div class="stat-icon total"><i data-lucide="inbox"></i></div>
                    <div class="stat-label">Total Complaints</div>
                    <div class="stat-value" data-count="<%= total %>"><%= total %></div>
                </div>
                <div class="stat-card pending">
                    <div class="stat-icon pending"><i data-lucide="clock"></i></div>
                    <div class="stat-label">Pending</div>
                    <div class="stat-value" data-count="<%= pending %>"><%= pending %></div>
                </div>
                <div class="stat-card inprogress">
                    <div class="stat-icon inprogress"><i data-lucide="loader"></i></div>
                    <div class="stat-label">In Progress</div>
                    <div class="stat-value" data-count="<%= inProgress %>"><%= inProgress %></div>
                </div>
                <div class="stat-card resolved">
                    <div class="stat-icon resolved"><i data-lucide="check-circle-2"></i></div>
                    <div class="stat-label">Resolved</div>
                    <div class="stat-value" data-count="<%= resolved %>"><%= resolved %></div>
                </div>
            </div>

            <!-- Recent Complaints -->
            <div class="section-card">
                <div class="section-header">
                    <h2>Recent Complaints</h2>
                    <a href="${pageContext.request.contextPath}/myComplaints" class="btn-secondary">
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
                            <th>ID</th><th>Details</th><th>Location</th><th>Status</th><th>Action</th>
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
                            <td style="color:var(--primary);font-weight:700;font-family:'Syne',sans-serif;font-size:13px;">#<%= c.getComplaintId() %></td>
                            <td>
                                <div style="font-weight:500;color:var(--text-main);"><%= c.getTitle() %></div>
                                <div style="font-size:12px;color:var(--text-muted);margin-top:2px;"><%= c.getSubmittedAt() %></div>
                            </td>
                            <td style="color:var(--text-muted);"><%= c.getLocationName() %></td>
                            <td><span class="<%= badgeClass %>"><%= status %></span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/complaintDetail?id=<%= c.getComplaintId() %>"
                                   class="btn-secondary" style="padding:6px 14px;font-size:13px;">View</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                </div>
                <% } else { %>
                    <div style="padding: 60px 20px; text-align: center; color: var(--text-subtle);">
                        <i data-lucide="inbox" style="width:40px; height:40px; margin-bottom:12px; opacity:0.2;display:block;margin-left:auto;margin-right:auto;"></i>
                        <div style="font-size:15px; font-weight:500;">No complaints found</div>
                        <p style="font-size:13px; margin-top:4px;">Start by submitting your first waste management report.</p>
                    </div>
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

    // Count-up animation
    document.querySelectorAll('.stat-value').forEach(el => {
        const target = parseInt(el.getAttribute('data-count'));
        if (!target) return;
        let count = 0;
        const duration = 1500;
        const step = target / (duration / 16);
        const update = () => {
            count += step;
            if (count < target) { el.innerText = Math.floor(count); requestAnimationFrame(update); }
            else { el.innerText = target; }
        };
        update();
    });
</script>
</body>
</html>
