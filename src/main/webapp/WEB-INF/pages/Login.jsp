<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Waste Management System</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>

<div class="auth-page">
    <!-- LEFT BRANDING -->
    <div class="auth-branding">
        <div class="branding-content">
            <div class="branding-logo">
                <img src="${pageContext.request.contextPath}/images/wms_logo.png" alt="WMS Logo">
                <span>Waste<em>MS</em></span>
            </div>

            <div class="branding-illustration">
                <img src="${pageContext.request.contextPath}/images/wms_reference_img.png" alt="WMS Illustration">
            </div>

            <div class="branding-text">
                <h2>Clean Cities,<br><span>Smarter Solutions</span></h2>
                <p>Report waste issues in your community and track resolutions in real-time. Together we build a cleaner, greener Kathmandu.</p>
            </div>

            <div class="branding-grid">
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="shield-check" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Secure Access</h4>
                        <p>Enterprise-grade security for your account.</p>
                    </div>
                </div>
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="zap" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Real-time Updates</h4>
                        <p>Track complaint status live.</p>
                    </div>
                </div>
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="map-pin" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Location Tracking</h4>
                        <p>Pinpoint issues on the map.</p>
                    </div>
                </div>
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="bar-chart-2" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Analytics</h4>
                        <p>Insights on waste patterns.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- RIGHT FORM -->
    <div class="auth-form-side">
        <div class="auth-notice">
            Don't have an account? <a href="${pageContext.request.contextPath}/register">Join us today</a>
        </div>

        <div class="auth-container">
            <div class="auth-card">
                <div class="auth-header">
                    <div class="logo-wrapper">
                        <img src="${pageContext.request.contextPath}/images/wms_logo.png" alt="WMS" style="height:32px;">
                    </div>
                    <h2>Welcome back</h2>
                    <p>Sign in to manage your complaints</p>
                </div>

                <% if (request.getAttribute("success") != null) { %>
                    <div class="alert alert-success">
                        <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                        <%= request.getAttribute("success") %>
                    </div>
                <% } %>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email"
                               class="form-control"
                               placeholder="name@example.com"
                               required autocomplete="email" />
                    </div>

                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="password-wrapper">
                            <input type="password" id="password" name="password"
                                   class="form-control"
                                   placeholder="Enter your password"
                                   required autocomplete="current-password" />
                            <button type="button" class="eye-btn" onclick="togglePassword('password', this)">
                                <i data-lucide="eye" style="width:18px;height:18px;"></i>
                            </button>
                        </div>
                    </div>

                    <button type="submit" class="btn-primary" style="margin-top:8px;">
                        <i data-lucide="log-in" style="width:16px;height:16px;"></i>
                        Sign In
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    lucide.createIcons();
    function togglePassword(fieldId, btn) {
        const input = document.getElementById(fieldId);
        const icon = btn.querySelector('i');
        if (input.type === "password") {
            input.type = "text";
            icon.setAttribute('data-lucide', 'eye-off');
        } else {
            input.type = "password";
            icon.setAttribute('data-lucide', 'eye');
        }
        lucide.createIcons();
    }
</script>
</body>
</html>
