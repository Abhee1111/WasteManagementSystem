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

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();

        // ✅ Always allow static resources
        if (uri.contains("/css/")
                || uri.contains("/images/")
                || uri.contains("/js/")
                || uri.contains(".css")
                || uri.contains(".js")
                || uri.contains(".png")
                || uri.contains(".jpg")
                || uri.contains(".ico")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        // ── Root URL, login, register, forgotPassword ──
        if (uri.endsWith("/")
                || uri.equals(contextPath)
                || uri.endsWith("/login")
                || uri.endsWith("/register")
                || uri.endsWith("/forgotPassword")) {

            if (user != null) {
                // Already logged in
                if ("admin".equals(user.getRole())) {
                    res.sendRedirect(contextPath + "/admin/dashboard");
                } else {
                    res.sendRedirect(contextPath + "/dashboard");
                }
                return;
            }
            // Not logged in — redirect root to login
            if (uri.endsWith("/") || uri.equals(contextPath)) {
                res.sendRedirect(contextPath + "/login");
                return;
            }
            chain.doFilter(request, response);
            return;
        }

        // ── Must be logged in for everything else ──
        if (user == null) {
            res.sendRedirect(contextPath + "/login");
            return;
        }

        // ── Normal user trying to access admin ──
        if (uri.contains("/admin/") && !"admin".equals(user.getRole())) {
            res.sendRedirect(contextPath + "/dashboard");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}