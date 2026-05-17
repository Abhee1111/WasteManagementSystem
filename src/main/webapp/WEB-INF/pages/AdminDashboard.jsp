<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.waste.model.Complaint" %>
<%@ page import="com.waste.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedInUser");
    String userName = (loggedUser != null) ? loggedUser.getFullName() : "Admin";
    String userInitial = (userName != null && !userName.isEmpty()) ? String.valueOf(userName.charAt(0)).toUpperCase() : "A";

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
    <title>Admin Dashboard | WMS</title>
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

            <!-- KPI Cards -->
            <div class="stats-grid">
                <div class="stat-card total">
                    <div class="stat-icon total"><i data-lucide="inbox"></i></div>
                    <div class="stat-label">Total Complaints</div>
                    <div class="stat-value" data-count="<%= total %>"><%= total %></div>
                    <div style="font-size:11px; color:var(--text-muted); margin-top:4px;"><%= total == 0 ? "No data recorded" : "Total submissions" %></div>
                </div>
                <div class="stat-card pending">
                    <div class="stat-icon pending"><i data-lucide="clock"></i></div>
                    <div class="stat-label">Pending</div>
                    <div class="stat-value" data-count="<%= pending %>"><%= pending %></div>
                    <div style="font-size:11px; color:var(--text-muted); margin-top:4px;"><%= pending == 0 ? "No pending items" : "Awaiting action" %></div>
                </div>
                <div class="stat-card inprogress">
                    <div class="stat-icon inprogress"><i data-lucide="loader"></i></div>
                    <div class="stat-label">In Progress</div>
                    <div class="stat-value" data-count="<%= inProgress %>"><%= inProgress %></div>
                    <div style="font-size:11px; color:var(--text-muted); margin-top:4px;"><%= inProgress == 0 ? "No active missions" : "Currently active" %></div>
                </div>
                <div class="stat-card resolved">
                    <div class="stat-icon resolved"><i data-lucide="check-circle-2"></i></div>
                    <div class="stat-label">Resolved</div>
                    <div class="stat-value" data-count="<%= resolved %>"><%= resolved %></div>
                    <div style="font-size:11px; color:var(--text-muted); margin-top:4px;"><%= resolved == 0 ? "No resolutions yet" : "Successfully closed" %></div>
                </div>
            </div>

            <!-- Analytics Grid -->
            <div class="analytics-grid">
                <div class="chart-card">
                    <div class="chart-header">
                        <div>
                            <h3>Complaint Volume Trend</h3>
                            <div style="font-size:12px; color:var(--text-muted);">Weekly Analytics</div>
                        </div>
                        <div style="text-align: right;">
                            <div class="stat-value" style="font-size: 28px; margin-bottom: 0;"><%= total %></div>
                            <div style="font-size: 10px; color: var(--primary);">TOTAL</div>
                        </div>
                    </div>
                    <div class="chart-container">
                        <canvas id="trendChart"></canvas>
                    </div>
                </div>
                <div class="chart-card">
                    <div class="chart-header">
                        <h3>Live Activity Feed</h3>
                        <div class="topbar-badge" style="background:rgba(163,230,53,0.1); font-size:10px; padding:2px 8px;">LIVE SYNC</div>
                    </div>
                    <div class="activity-feed">
                        <%
                            List<Complaint> recentForFeed = (List<Complaint>) request.getAttribute("recentComplaints");
                            if (recentForFeed != null && !recentForFeed.isEmpty()) {
                                for (Complaint c : recentForFeed) {
                        %>
                        <div class="activity-item live">
                            <div class="activity-dot"></div>
                            <div class="activity-content">
                                <div class="activity-time"><%= c.getSubmittedAt() %></div>
                                <div class="activity-desc">
                                    <b><%= c.getUserName() != null ? c.getUserName() : "User" %></b> submitted
                                    &ldquo;<%= c.getTitle() %>&rdquo;
                                </div>
                            </div>
                        </div>
                        <%      }
                            } else { %>
                        <div style="padding: 40px 20px; text-align: center; color: var(--text-muted);">
                            <i data-lucide="activity" style="width:32px; height:32px; opacity:0.2; margin-bottom:12px;display:block;margin-left:auto;margin-right:auto;"></i>
                            <div style="font-size:13px;">Waiting for system activity...</div>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>

            <!-- Recent Complaints Table -->
            <div class="section-card">
                <div class="section-header">
                    <h2>Recent Complaints</h2>
                    <a href="${pageContext.request.contextPath}/admin/allComplaints" class="btn-secondary">
                        View All <i data-lucide="arrow-right" style="width:14px;height:14px;"></i>
                    </a>
                </div>
                <div style="overflow-x:auto;">
                <table>
                    <thead>
                        <tr><th>ID</th><th>Details</th><th>Submitted By</th><th>Location</th><th>Status</th><th>Action</th></tr>
                    </thead>
                    <tbody>
                        <%
                            List<Complaint> recentComplaints = (List<Complaint>) request.getAttribute("recentComplaints");
                            if (recentComplaints != null && !recentComplaints.isEmpty()) {
                                for (Complaint c : recentComplaints) {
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
                            <td style="color:var(--text-muted);"><%= c.getLocationName() %></td>
                            <td><span class="<%= badgeClass %>"><%= status %></span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/complaintDetail?id=<%= c.getComplaintId() %>"
                                   class="btn-secondary" style="padding:6px 14px;font-size:13px;">Manage</a>
                            </td>
                        </tr>
                        <%      }
                            } else { %>
                        <tr>
                            <td colspan="6" style="padding: 60px 20px; text-align: center; color: var(--text-subtle);">
                                <i data-lucide="inbox" style="width:40px; height:40px; margin-bottom:12px; opacity:0.2;display:block;margin-left:auto;margin-right:auto;"></i>
                                <div style="font-size:15px; font-weight:500;">No recent complaints found</div>
                                <p style="font-size:13px; margin-top:4px;">Incoming complaints will appear here in real-time.</p>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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

    // Chart.js Trend Chart
    const ctx = document.getElementById('trendChart').getContext('2d');
    const gradient = ctx.createLinearGradient(0, 0, 0, 300);
    gradient.addColorStop(0, 'rgba(163, 230, 53, 0.3)');
    gradient.addColorStop(1, 'rgba(163, 230, 53, 0)');

    new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
            datasets: [{
                label: 'Complaints',
                data: [12, 19, 15, 25, 22, 30, 28],
                borderColor: '#a3e635',
                borderWidth: 3,
                tension: 0.4,
                fill: true,
                backgroundColor: gradient,
                pointBackgroundColor: '#a3e635',
                pointBorderColor: 'rgba(255,255,255,0.2)',
                pointHoverRadius: 6,
                pointRadius: 4
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            animation: {
                x: { type: 'number', easing: 'linear', duration: 200, from: NaN,
                    delay(ctx) { if (ctx.type !== 'data' || ctx.xStarted) return 0; ctx.xStarted = true; return ctx.index * 150; }
                },
                y: { type: 'number', easing: 'easeInOutQuart', duration: 600,
                    from: (ctx) => ctx.chart.scales.y.getPixelForValue(0),
                    delay(ctx) { if (ctx.type !== 'data' || ctx.yStarted) return 0; ctx.yStarted = true; return ctx.index * 150; }
                }
            },
            plugins: {
                legend: { display: false },
                tooltip: {
                    backgroundColor: '#1a2236', titleColor: '#f0f6ff', bodyColor: '#a3e635',
                    borderColor: 'rgba(255,255,255,0.1)', borderWidth: 1, padding: 12, displayColors: false
                }
            },
            scales: {
                y: { beginAtZero: true, grid: { color: 'rgba(255,255,255,0.05)', drawBorder: false }, ticks: { color: '#4a5f75', font: { size: 11 } } },
                x: { grid: { display: false }, ticks: { color: '#4a5f75', font: { size: 11 } } }
            }
        }
    });
</script>
</body>
</html>
