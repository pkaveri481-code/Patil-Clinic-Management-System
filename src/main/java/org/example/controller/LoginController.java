package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.example.model.User;
import org.example.service.UserService;

import java.io.IOException;

public class LoginController extends HttpServlet {

    private UserService userService;

    @Override
    public void init() {
        userService = new UserService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            User user = userService.getUserByUsername(username);

            if (user != null && user.getPassword().equals(password)) {

                HttpSession session = request.getSession();
                session.setAttribute("loggedInUser", user);

                response.sendRedirect(
                        request.getContextPath() + "/admin/dashboard.jsp"
                );

            } else {

                request.setAttribute(
                        "error",
                        "Invalid username or password."
                );

                request.getRequestDispatcher(
                        "/admin/login.jsp"
                ).forward(request, response);
            }

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to process login.",
                    e

            );
        }
    }
}