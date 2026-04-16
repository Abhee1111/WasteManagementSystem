<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.waste.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users - WMS Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <span class="navbar-brand">WMS Admin Panel</span>
    <ul class="navbar-links">
        <li><a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/allComplaints">All Complaints</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/users">Users</a></li>
        <li><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
    </ul>
</nav>

<div class="dashboard-container">

    <div class="dashboard-header">
        <h1>Manage Users</h1>
        <p>View and manage all registered users.</p>
    </div>

    <!-- Success Message -->
    <% if ("true".equals(request.getParameter("success"))) { %>
        <div class="alert alert-success">
            User status updated successfully!
        </div>
    <% } %>

    <!-- Error Message -->
    <% if ("true".equals(request.getParameter("error"))) { %>
        <div class="alert alert-error">
            Something went wrong. Please try again.
        </div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <div class="table-container">
        <div class="table-header">
            <h2>All Users</h2>
        </div>

        <%
            List<User> users = (List<User>) request.getAttribute("users");
            if (users != null && !users.isEmpty()) {
        %>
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
                    <td><%= u.getUserId() %></td>
                    <td><%= u.getFullName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getPhone() %></td>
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
                    <td><%= u.getFailedAttempts() %></td>
                    <td>
                        <% if (!"admin".equals(u.getRole())) { %>
                            <form action="${pageContext.request.contextPath}/admin/users"
                                  method="post" style="display:inline;">
                                <input type="hidden" name="userId" value="<%= u.getUserId() %>" />
                                <% if (u.isLocked()) { %>
                                    <input type="hidden" name="action" value="unlock" />
                                    <button type="submit" class="btn-secondary">Unlock</button>
                                <% } else { %>
                                    <input type="hidden" name="action" value="lock" />
                                    <button type="submit" class="btn-danger">Lock</button>
                                <% } %>
                            </form>
                        <% } else { %>
                            <span style="color:#999; font-size:13px;">N/A</span>
                        <% } %>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>

        <% } else { %>
            <div style="padding: 40px; text-align: center; color: #777;">
                No users found.
            </div>
        <% } %>

    </div>

</div>

</body>
</html>