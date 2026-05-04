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

        // ✅ Allow static resources + public pages
        if (uri.contains("/css/")
                || uri.contains("/images/")
                || uri.contains("/js/")
                || uri.endsWith("/login")
                || uri.endsWith("/register")) {

            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        // ❌ Not logged in
        if (user == null) {
            res.sendRedirect(contextPath + "/login");
            return;
        }

        String role = user.getRole();

        // ❌ Normal user accessing admin
        if (uri.contains("/admin/") && !"admin".equals(role)) {
            res.sendRedirect(contextPath + "/dashboard");
            return;
        }

        // ❌ Logged-in user trying to access login/register
        if (uri.endsWith("/login") || uri.endsWith("/register")) {
            if ("admin".equals(role)) {
                res.sendRedirect(contextPath + "/admin/dashboard");
            } else {
                res.sendRedirect(contextPath + "/dashboard");
            }
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}