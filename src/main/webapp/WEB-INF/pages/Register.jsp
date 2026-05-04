<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | Waste Management System</title>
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
                <h2>Join the<br><span>Green Movement</span></h2>
                <p>Start your journey towards a cleaner neighbourhood. Report waste issues and track improvements in your locality.</p>
            </div>

            <div class="branding-grid">
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="shield-check" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Secure Access</h4>
                        <p>Enterprise-grade security.</p>
                    </div>
                </div>
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="zap" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Real-time Updates</h4>
                        <p>Track collection live.</p>
                    </div>
                </div>
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="users" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Community</h4>
                        <p>Join thousands of citizens.</p>
                    </div>
                </div>
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="leaf" style="width:18px;height:18px;"></i>
                    </div>
                    <div>
                        <h4>Go Green</h4>
                        <p>Help build a cleaner city.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- RIGHT FORM -->
    <div class="auth-form-side">
        <div class="auth-notice">
            Already have an account? <a href="${pageContext.request.contextPath}/login">Sign in here</a>
        </div>

        <div class="auth-container" style="max-width:480px;">
            <div class="auth-card">
                <div class="auth-header">
                    <div class="logo-wrapper">
                        <img src="${pageContext.request.contextPath}/images/wms_logo.png" alt="WMS" style="height:32px;">
                    </div>
                    <h2>Create your account</h2>
                    <p>Join our mission for a cleaner, greener environment</p>
                </div>

                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>

                <form action="${pageContext.request.contextPath}/register" method="POST">
                    <div class="form-group">
                        <label for="fullName">Full Name</label>
                        <input type="text" id="fullName" name="fullName"
                               class="form-control" placeholder="John Doe" required />
                    </div>

                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email"
                               class="form-control" placeholder="john@example.com" required />
                    </div>

                    <div class="form-group">
                        <label for="phone">Phone Number</label>
                        <input type="text" id="phone" name="phone"
                               class="form-control" placeholder="98XXXXXXXX" required />
                    </div>

                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="password-wrapper">
                            <input type="password" id="password" name="password"
                                   class="form-control" placeholder="Min. 8 characters" required />
                            <button type="button" class="eye-btn" onclick="togglePassword('password', this)">
                                <i data-lucide="eye" style="width:18px;height:18px;"></i>
                            </button>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="retypePassword">Confirm Password</label>
                        <div class="password-wrapper">
                            <input type="password" id="retypePassword" name="retypePassword"
                                   class="form-control" placeholder="Retype password" required />
                            <button type="button" class="eye-btn" onclick="togglePassword('retypePassword', this)">
                                <i data-lucide="eye" style="width:18px;height:18px;"></i>
                            </button>
                        </div>
                    </div>

                    <button type="submit" class="btn-primary" style="margin-top:10px;">
                        <i data-lucide="user-plus" style="width:16px;height:16px;"></i>
                        Create Account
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
