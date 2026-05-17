<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - Server Error | WMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>

<div style="min-height:100vh; display:flex; align-items:center; justify-content:center; background:#f0f4f8;">
    <div style="text-align:center; padding:40px;">

        <div style="font-size:120px; font-weight:800; color:#c62828; line-height:1;">500</div>

        <div style="margin:20px auto; width:60px; height:4px; background:#c62828; border-radius:4px;"></div>

        <h2 style="font-size:24px; color:#333; margin-bottom:12px;">Internal Server Error</h2>

        <p style="font-size:15px; color:#777; max-width:400px; margin:0 auto 32px;">
            Something went wrong on our end. Please try again later or
            contact the administrator if the problem persists.
        </p>

        <div style="display:flex; gap:12px; justify-content:center; flex-wrap:wrap;">
            <a href="${pageContext.request.contextPath}/dashboard"
               style="display:inline-flex; align-items:center; gap:8px;
                      padding:12px 24px; background:#2e7d32; color:#fff;
                      border-radius:8px; font-size:14px; font-weight:600;
                      text-decoration:none;">
                <i data-lucide="layout-dashboard" style="width:16px;height:16px;"></i>
                Go to Dashboard
            </a>
            <a href="javascript:history.back()"
               style="display:inline-flex; align-items:center; gap:8px;
                      padding:12px 24px; background:#fff; color:#2e7d32;
                      border:1px solid #2e7d32; border-radius:8px;
                      font-size:14px; font-weight:600; text-decoration:none;">
                <i data-lucide="arrow-left" style="width:16px;height:16px;"></i>
                Go Back
            </a>
        </div>

    </div>
</div>

<script>lucide.createIcons();</script>
</body>
</html>