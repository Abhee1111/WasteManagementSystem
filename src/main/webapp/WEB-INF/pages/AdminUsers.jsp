<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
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
    <title>Manage Users | WMS Admin</title>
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
            <a href="${pageContext.request.contextPath}/admin/allComplaints" class="nav-item" data-tooltip="All Complaints">
                <i data-lucide="inbox" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">All Complaints</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/users" class="nav-item active" data-tooltip="Manage Users">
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
                <div class="topbar-title">Manage Users</div>
                <div class="topbar-subtitle">View and manage all registered users</div>
            </div>
            <div class="topbar-right">
                <div class="topbar-badge">
                    <i data-lucide="shield" style="width:12px;height:12px;"></i>
                    Admin Panel
                </div>
            </div>
        </div>

        <div class="page-content">

            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="alert alert-success">
                    <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    User status updated successfully!
                </div>
            <% } %>
            <% if ("true".equals(request.getParameter("error")) || request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    Something went wrong. Please try again.
                </div>
            <% } %>

            <div class="section-card">
                <div class="section-header">
                    <h2>All Users</h2>
                </div>

                <%
                    List<User> users = (List<User>) request.getAttribute("users");
                    if (users != null && !users.isEmpty()) {
                %>
                <div style="overflow-x:auto;">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Role</th>
                            <th>Status</th>
                            <th>Failed Attempts</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (User u : users) { %>
                        <tr>
                            <td style="color:var(--text-muted);font-size:13px;"><%= u.getUserId() %></td>
                            <td>
                                <div style="display:flex;align-items:center;gap:10px;">
                                    <div style="width:32px;height:32px;border-radius:8px;background:var(--primary-muted);color:var(--primary);display:flex;align-items:center;justify-content:center;font-family:'Syne',sans-serif;font-weight:700;font-size:13px;flex-shrink:0;">
                                        <%= u.getFullName().charAt(0) %>
                                    </div>
                                    <span style="font-weight:500;"><%= u.getFullName() %></span>
                                </div>
                            </td>
                            <td style="color:var(--text-muted);font-size:13px;"><%= u.getEmail() %></td>
                            <td style="color:var(--text-muted);font-size:13px;"><%= u.getPhone() %></td>
                            <td>
                                <span class="badge <%= "admin".equals(u.getRole()) ? "badge-resolved" : "badge-inprogress" %>">
                                    <%= u.getRole() %>
                                </span>
                            </td>
                            <td>
                                <% if (u.isLocked()) { %>
                                    <span class="badge badge-pending">Locked</span>
                                <% } else { %>
                                    <span class="badge badge-resolved">Active</span>
                                <% } %>
                            </td>
                            <td style="text-align:center;color:<%= u.getFailedAttempts() > 0 ? "var(--warning)" : "var(--text-muted)" %>;font-weight:<%= u.getFailedAttempts() > 0 ? "600" : "400" %>;">
                                <%= u.getFailedAttempts() %>
                            </td>
                            <td>
                                <% if (!"admin".equals(u.getRole())) { %>
                                    <form action="${pageContext.request.contextPath}/admin/users"
                                          method="post" style="display:inline;">
                                        <input type="hidden" name="userId" value="<%= u.getUserId() %>" />
                                        <% if (u.isLocked()) { %>
                                            <input type="hidden" name="action" value="unlock" />
                                            <button type="submit" class="btn-secondary" style="padding:6px 14px;font-size:13px;">
                                                <i data-lucide="unlock" style="width:13px;height:13px;"></i>
                                                Unlock
                                            </button>
                                        <% } else { %>
                                            <input type="hidden" name="action" value="lock" />
                                            <button type="submit" class="btn-danger">
                                                <i data-lucide="lock" style="width:13px;height:13px;"></i>
                                                Lock
                                            </button>
                                        <% } %>
                                    </form>
                                <% } else { %>
                                    <span style="color:var(--text-subtle);font-size:12px;">N/A</span>
                                <% } %>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                </div>
                <% } else { %>
                    <div class="table-empty">
                        <i data-lucide="users" style="width:40px;height:40px;color:var(--text-subtle);margin-bottom:12px;display:block;margin-left:auto;margin-right:auto;"></i>
                        No users found.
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
