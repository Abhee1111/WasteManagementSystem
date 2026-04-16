package com.waste.filter;

import com.waste.model.User;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        String contextPath = httpRequest.getContextPath();
        String requestURI = httpRequest.getRequestURI();
        String path = requestURI.substring(contextPath.length());

        // Allow public URLs without session check
        if (path.equals("/login")
                || path.equals("/register")
                || path.startsWith("/css/")
                || path.startsWith("/images/")
                || path.startsWith("/js/")) {
            chain.doFilter(request, response);
            return;
        }

        // Get session — do NOT create a new one
        HttpSession session = httpRequest.getSession(false);

        // Check if user is logged in
        User loggedInUser = null;
        if (session != null) {
            loggedInUser = (User) session.getAttribute("loggedInUser");
        }

        // Not logged in — send to login
        if (loggedInUser == null) {
            httpResponse.sendRedirect(contextPath + "/login");
            return;
        }

        String role = loggedInUser.getRole();

        // Normal user trying to access admin pages
        if (path.startsWith("/admin/") && !"admin".equals(role)) {
            httpResponse.sendRedirect(contextPath + "/dashboard");
            return;
        }

        // Already logged in user trying to access login or register
        if (path.equals("/login") || path.equals("/register")) {
            if ("admin".equals(role)) {
                httpResponse.sendRedirect(contextPath + "/admin/dashboard");
            } else {
                httpResponse.sendRedirect(contextPath + "/dashboard");
            }
            return;
        }

        // All good — continue
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}