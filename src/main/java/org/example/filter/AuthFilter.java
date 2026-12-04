package org.example.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest =
                (HttpServletRequest) request;

        HttpServletResponse httpResponse =
                (HttpServletResponse) response;

        String requestURI = httpRequest.getRequestURI();

        // Allow the login page without authentication
        if (requestURI.endsWith("/admin/login.jsp")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session =
                httpRequest.getSession(false);

        boolean loggedIn =
                session != null &&
                        session.getAttribute("loggedInUser") != null;

        if (loggedIn) {

            chain.doFilter(request, response);

        } else {

            httpResponse.sendRedirect(
                    httpRequest.getContextPath()
                            + "/admin/login.jsp"
            );
        }
    }
}