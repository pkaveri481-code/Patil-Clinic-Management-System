package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.User;
import org.example.service.UserService;

import java.io.IOException;

@WebServlet("/users")
public class UserController extends HttpServlet {

    private UserService userService;

    @Override
    public void init() {
        userService = new UserService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "users",
                userService.getAllUsers()
        );

        request.getRequestDispatcher(
                "/admin/users.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String username =
                    request.getParameter("username");

            String password =
                    request.getParameter("password");

            String role =
                    request.getParameter("role");


            if (role == null || role.isBlank()) {
                role = "ADMIN";
            }


            User user = new User();

            user.setUsername(username);
            user.setPassword(password);
            user.setRole(role);


            // Save user into database
            userService.addUser(user);


            // Send saved user details to success page
            request.setAttribute(
                    "userId",
                    user.getUserId()
            );

            request.setAttribute(
                    "username",
                    user.getUsername()
            );

            request.setAttribute(
                    "role",
                    user.getRole()
            );


            // Open professional success page
            request.getRequestDispatcher(
                    "/admin/user-success.jsp"
            ).forward(request, response);


        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save user.",
                    e
            );
        }
    }
}