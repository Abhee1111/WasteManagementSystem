<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password | WMS</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>

<%
    String step = request.getAttribute("step") != null
                  ? (String) request.getAttribute("step") : "phone";
    String verifiedPhone = request.getAttribute("verifiedPhone") != null
                           ? (String) request.getAttribute("verifiedPhone") : "";
%>

<div class="auth-page">

    <!-- LEFT BRANDING -->
    <div class="auth-branding">
        <div class="branding-content">
            <div class="branding-logo">
                <img src="${pageContext.request.contextPath}/images/wms_logo.png"
                     alt="WMS Logo" style="height:36px;width:auto;">
                <span>WMS</span>
            </div>
            <div class="branding-text" style="margin-top: auto;">
                <h2>Reset Your<br><span>Password</span></h2>
                <p>Enter your registered phone number to verify your identity and set a new password.</p>
            </div>
            <div class="branding-grid">
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="phone" style="width:18px;height:18px;"></i>
                    </div>
                    <div><h4>Step 1</h4><p>Enter your registered phone number.</p></div>
                </div>
                <div class="grid-item">
                    <div class="grid-item-icon">
                        <i data-lucide="lock" style="width:18px;height:18px;"></i>
                    </div>
                    <div><h4>Step 2</h4><p>Set your new password securely.</p></div>
                </div>
            </div>
        </div>
    </div>

    <!-- RIGHT FORM -->
    <div class="auth-form-side">
        <div class="auth-notice">
            Remember your password?
            <a href="${pageContext.request.contextPath}/login">Sign in</a>
        </div>

        <div class="auth-container">
            <div class="auth-card">

                <div class="auth-header">
                    <div class="logo-wrapper">
                        <i data-lucide="key-round" style="height:32px;width:32px;color:#0b1120;"></i>
                    </div>
                    <h2>Forgot Password</h2>
                    <p><%= "phone".equals(step)
                           ? "Enter your phone number to continue"
                           : "Set your new password" %></p>
                </div>

                <!-- Alerts -->
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <i data-lucide="alert-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>

                <% if (request.getAttribute("success") != null) { %>
                    <div class="alert alert-success">
                        <i data-lucide="check-circle" style="width:16px;height:16px;flex-shrink:0;"></i>
                        <%= request.getAttribute("success") %>
                    </div>
                <% } %>

                <!-- STEP 1: Phone verification -->
                <% if ("phone".equals(step)) { %>
                <form action="${pageContext.request.contextPath}/forgotPassword" method="post">
                    <input type="hidden" name="action" value="verifyPhone" />

                    <div class="form-group">
                        <label for="phone">Registered Phone Number</label>
                        <input type="text" id="phone" name="phone"
                               class="form-control"
                               placeholder="Enter your 10 digit phone number"
                               maxlength="10"
                               required />
                    </div>

                    <button type="submit" class="btn-primary" style="margin-top:8px;">
                        <i data-lucide="arrow-right" style="width:16px;height:16px;"></i>
                        Verify Phone Number
                    </button>
                </form>
                <% } %>

                <!-- STEP 2: Reset password -->
                <% if ("reset".equals(step)) { %>
                <form action="${pageContext.request.contextPath}/forgotPassword" method="post">
                    <input type="hidden" name="action" value="resetPassword" />
                    <input type="hidden" name="phone" value="<%= verifiedPhone %>" />

                    <div class="form-group">
                        <label>New Password</label>
                        <div class="password-wrapper">
                            <input type="password" id="newPassword" name="newPassword"
                                   class="form-control"
                                   placeholder="Enter new password"
                                   required />
                            <button type="button" class="eye-btn"
                                    onclick="togglePassword('newPassword', this)">
                                <i data-lucide="eye" style="width:18px;height:18px;"></i>
                            </button>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Confirm New Password</label>
                        <div class="password-wrapper">
                            <input type="password" id="retypePassword" name="retypePassword"
                                   class="form-control"
                                   placeholder="Retype new password"
                                   required />
                            <button type="button" class="eye-btn"
                                    onclick="togglePassword('retypePassword', this)">
                                <i data-lucide="eye" style="width:18px;height:18px;"></i>
                            </button>
                        </div>
                    </div>

                    <button type="submit" class="btn-primary" style="margin-top:8px;">
                        <i data-lucide="check" style="width:16px;height:16px;"></i>
                        Reset Password
                    </button>
                </form>
                <% } %>

            </div>
        </div>
    </div>
</div>

<script>
    lucide.createIcons();

    function togglePassword(fieldId, btn) {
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