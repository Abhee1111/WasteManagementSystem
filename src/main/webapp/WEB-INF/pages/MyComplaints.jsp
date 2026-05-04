<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.waste.model.Complaint" %>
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
    <title>My Complaints | WMS</title>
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
                <div class="topbar-title">My Complaints</div>
                <div class="topbar-subtitle">View and track all your submitted complaints</div>
            </div>
            <div class="topbar-right">
                <a href="${pageContext.request.contextPath}/submitComplaint" class="btn-primary" style="width:auto;padding:9px 18px;font-size:13px;">
                    <i data-lucide="plus" style="width:15px;height:15px;"></i>
                    New Complaint
                </a>
            </div>
        </div>

        <div class="page-content">

            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="alert alert-success">
                    <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    Complaint submitted successfully!
                </div>
            <% } %>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <div class="section-card">
                <div class="section-header">
                    <h2>All Complaints</h2>
                </div>

                <!-- Search -->
                <div class="search-bar">
                    <form action="${pageContext.request.contextPath}/myComplaints" method="get"
                          style="display:flex;gap:10px;width:100%;align-items:center;">
                        <div class="search-input-wrap">
                            <i data-lucide="search" style="width:16px;height:16px;"></i>
                            <input type="text" name="keyword" class="search-input"
                                   placeholder="Search by title, location or status..."
                                   value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>" />
                        </div>
                        <button type="submit" class="btn-secondary">Search</button>
                        <% if (request.getAttribute("keyword") != null) { %>
                            <a href="${pageContext.request.contextPath}/myComplaints" class="btn-secondary">Clear</a>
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
                        <tr>
                            <th>#</th>
                            <th>Title</th>
                            <th>Location</th>
                            <th>Map</th>
                            <th>Status</th>
                            <th>Submitted</th>
                            <th>Action</th>
                        </tr>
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
                            <td style="color:var(--text-muted);font-size:13px;">#<%= c.getComplaintId() %></td>
                            <td style="font-weight:500;"><%= c.getTitle() %></td>
                            <td style="color:var(--text-muted);"><%= c.getLocationName() %></td>
                            <td>
                                <% if (c.getLocationLink() != null && !c.getLocationLink().isEmpty()) { %>
                                    <a href="<%= c.getLocationLink() %>" target="_blank" style="display:inline-flex;align-items:center;gap:4px;font-size:13px;">
                                        <i data-lucide="map-pin" style="width:13px;height:13px;"></i> View
                                    </a>
                                <% } else { %>
                                    <span style="color:var(--text-subtle);font-size:13px;">N/A</span>
                                <% } %>
                            </td>
                            <td><span class="<%= badgeClass %>"><%= status %></span></td>
                            <td style="color:var(--text-muted);font-size:13px;"><%= c.getSubmittedAt() %></td>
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
                    <div class="table-empty">
                        <i data-lucide="clipboard-list" style="width:40px;height:40px;color:var(--text-subtle);margin-bottom:12px;display:block;margin-left:auto;margin-right:auto;"></i>
                        <% if (request.getAttribute("keyword") != null) { %>
                            No complaints found for "<%= request.getAttribute("keyword") %>".
                        <% } else { %>
                            You have not submitted any complaints yet.
                            <p><a href="${pageContext.request.contextPath}/submitComplaint">Submit your first one →</a></p>
                        <% } %>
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
