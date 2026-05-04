<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.waste.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedInUser");
    String userName = (loggedUser != null) ? loggedUser.getFullName() : "User";
    String userInitial = (userName != null && !userName.isEmpty()) ? String.valueOf(userName.charAt(0)).toUpperCase() : "U";
    User u = (User) request.getAttribute("profileUser");
    String activeTab = request.getAttribute("activeTab") != null ? (String) request.getAttribute("activeTab") : "profile";
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | WMS</title>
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
            <a href="${pageContext.request.contextPath}/myComplaints" class="nav-item" data-tooltip="My Complaints">
                <i data-lucide="clipboard-list" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">My Complaints</span>
            </a>
            <a href="${pageContext.request.contextPath}/submitComplaint" class="nav-item" data-tooltip="Submit Complaint">
                <i data-lucide="plus-circle" style="width:18px;height:18px;"></i>
                <span class="nav-item-label">Submit Complaint</span>
            </a>
            <div class="nav-label" style="margin-top:16px;">Account</div>
            <a href="${pageContext.request.contextPath}/profile" class="nav-item active" data-tooltip="Profile">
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
                <div class="topbar-title">My Profile</div>
                <div class="topbar-subtitle">View and update your account information</div>
            </div>
        </div>

        <div class="page-content">

            <% if ("true".equals(request.getParameter("updated"))) { %>
                <div class="alert alert-success">
                    <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    Profile updated successfully!
                </div>
            <% } %>
            <% if ("true".equals(request.getParameter("passwordChanged"))) { %>
                <div class="alert alert-success">
                    <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                    Password changed successfully!
                </div>
            <% } %>

            <!-- Profile Header Card -->
            <% if (u != null) { %>
            <div class="section-card" style="max-width:760px;margin-bottom:24px;">
                <div class="section-body" style="display:flex;align-items:center;gap:20px;">
                    <div style="width:64px;height:64px;background:linear-gradient(135deg,var(--primary),var(--primary-hover));border-radius:18px;display:flex;align-items:center;justify-content:center;font-family:'Syne',sans-serif;font-size:28px;font-weight:800;color:#0b1120;flex-shrink:0;">
                        <%= u.getFullName().charAt(0) %>
                    </div>
                    <div>
                        <div style="font-family:'Syne',sans-serif;font-size:20px;font-weight:700;color:var(--text-main);"><%= u.getFullName() %></div>
                        <div style="font-size:14px;color:var(--text-muted);margin-top:3px;"><%= u.getEmail() %></div>
                        <span class="badge badge-inprogress" style="margin-top:8px;display:inline-flex;"><%= u.getRole() %></span>
                    </div>
                </div>
            </div>
            <% } %>

            <!-- Tab Bar -->
            <div class="tab-bar" style="margin-bottom:20px;">
                <button class="tab-btn <%= "profile".equals(activeTab) ? "active" : "" %>" onclick="switchTab('profile')">
                    Profile Info
                </button>
                <button class="tab-btn <%= "password".equals(activeTab) ? "active" : "" %>" onclick="switchTab('password')">
                    Change Password
                </button>
            </div>

            <!-- Profile Tab -->
            <div id="tab-profile" class="tab-section <%= "profile".equals(activeTab) ? "active" : "" %>">
                <div class="section-card" style="max-width:760px;">
                    <div class="section-header"><h2>Account Information</h2></div>
                    <div class="section-body">

                        <% if ("profile".equals(activeTab) && errorMessage != null) { %>
                            <div class="alert alert-error">
                                <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                                <%= errorMessage %>
                            </div>
                        <% } %>

                        <% if (u != null) { %>
                        <div class="info-row">
                            <span class="info-label">Email</span>
                            <span class="info-value"><%= u.getEmail() %></span>
                        </div>
                        <div class="info-row" style="margin-bottom:24px;">
                            <span class="info-label">Role</span>
                            <span class="info-value"><%= u.getRole() %></span>
                        </div>
                        <% } %>

                        <form action="${pageContext.request.contextPath}/profile" method="post">
                            <input type="hidden" name="action" value="updateProfile" />

                            <div class="form-group">
                                <label for="fullName">Full Name</label>
                                <input type="text" id="fullName" name="fullName"
                                       class="form-control"
                                       value="<%= u != null ? u.getFullName() : "" %>"
                                       placeholder="Enter your full name" required />
                            </div>

                            <div class="form-group">
                                <label for="phone">Phone Number</label>
                                <input type="text" id="phone" name="phone"
                                       class="form-control"
                                       value="<%= u != null ? u.getPhone() : "" %>"
                                       placeholder="Enter 10 digit phone number" required />
                            </div>

                            <button type="submit" class="btn-primary" style="width:auto;padding:12px 28px;">
                                <i data-lucide="save" style="width:15px;height:15px;"></i>
                                Update Profile
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Password Tab -->
            <div id="tab-password" class="tab-section <%= "password".equals(activeTab) ? "active" : "" %>">
                <div class="section-card" style="max-width:760px;">
                    <div class="section-header"><h2>Change Password</h2></div>
                    <div class="section-body">

                        <% if ("password".equals(activeTab) && errorMessage != null) { %>
                            <div class="alert alert-error">
                                <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                                <%= errorMessage %>
                            </div>
                        <% } %>

                        <form action="${pageContext.request.contextPath}/profile" method="post">
                            <input type="hidden" name="action" value="changePassword" />

                            <div class="form-group">
                                <label>Current Password</label>
                                <div class="password-wrapper">
                                    <input type="password" id="currentPassword" name="currentPassword"
                                           class="form-control" placeholder="Enter current password" required />
                                    <button type="button" class="eye-btn" onclick="togglePass('currentPassword', this)">
                                        <i data-lucide="eye" style="width:18px;height:18px;"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>New Password</label>
                                <div class="password-wrapper">
                                    <input type="password" id="newPassword" name="newPassword"
                                           class="form-control" placeholder="Enter new password (min 8 chars)" required />
                                    <button type="button" class="eye-btn" onclick="togglePass('newPassword', this)">
                                        <i data-lucide="eye" style="width:18px;height:18px;"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>Retype New Password</label>
                                <div class="password-wrapper">
                                    <input type="password" id="retypePassword" name="retypePassword"
                                           class="form-control" placeholder="Retype new password" required />
                                    <button type="button" class="eye-btn" onclick="togglePass('retypePassword', this)">
                                        <i data-lucide="eye" style="width:18px;height:18px;"></i>
                                    </button>
                                </div>
                            </div>

                            <button type="submit" class="btn-primary" style="width:auto;padding:12px 28px;">
                                <i data-lucide="lock" style="width:15px;height:15px;"></i>
                                Change Password
                            </button>
                        </form>
                    </div>
                </div>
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

    function switchTab(tab) {
        document.querySelectorAll('.tab-section').forEach(s => s.classList.remove('active'));
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        document.getElementById('tab-' + tab).classList.add('active');
        event.target.classList.add('active');
    }

    function togglePass(fieldId, btn) {
        const input = document.getElementById(fieldId);
        const icon = btn.querySelector('i');
        if (input.type === 'password') {
            input.type = 'text';
            icon.setAttribute('data-lucide', 'eye-off');
        } else {
            input.type = 'password';
            icon.setAttribute('data-lucide', 'eye');
        }
        lucide.createIcons();
    }
</script>
</body>
</html>
