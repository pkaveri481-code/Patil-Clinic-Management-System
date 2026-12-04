package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.User;
import org.example.repository.UserRepository;

import java.sql.SQLException;
import java.util.List;

public class UserService {

    private final UserRepository userRepository;

    public UserService() {
        this.userRepository = new UserRepository();
    }

    public void addUser(User user) {
        try {
            userRepository.save(user);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save user.", e);
        }
    }

    public List<User> getAllUsers() {
        try {
            return userRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch users.", e);
        }
    }

    public User getUserById(int userId) {
        try {
            User user = userRepository.findById(userId);

            if (user == null) {
                throw new NotFoundException(
                        "User not found with ID: " + userId);
            }

            return user;

        } catch (SQLException e) {
            throw new RuntimeException("Unable to find user.", e);
        }
    }

    public User getUserByUsername(String username) {
        try {
            return userRepository.findByUsername(username);
        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to find user by username.", e);
        }
    }

    public void deleteUser(int userId) {
        try {
            User user = userRepository.findById(userId);

            if (user == null) {
                throw new NotFoundException(
                        "User not found with ID: " + userId);
            }

            userRepository.deleteById(userId);

        } catch (SQLException e) {
            throw new RuntimeException("Unable to delete user.", e);
        }
    }
}