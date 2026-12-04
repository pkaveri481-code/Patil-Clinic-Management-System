package org.example.repository;

import org.example.model.User;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserRepository {

    public void save(User user) throws SQLException {

        String sql = """
                INSERT INTO user
                (username, password, role)
                VALUES (?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql,
                     Statement.RETURN_GENERATED_KEYS)) {

            statement.setString(1, user.getUsername());
            statement.setString(2, user.getPassword());
            statement.setString(3, user.getRole());

            statement.executeUpdate();

            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {

                if (generatedKeys.next()) {
                    user.setUserId(generatedKeys.getInt(1));
                }
            }
        }
    }

    public List<User> findAll() throws SQLException {

        List<User> users = new ArrayList<>();

        String sql = "SELECT * FROM user";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                User user = new User();

                user.setUserId(resultSet.getInt("user_id"));
                user.setUsername(resultSet.getString("username"));
                user.setPassword(resultSet.getString("password"));
                user.setRole(resultSet.getString("role"));

                users.add(user);
            }
        }

        return users;
    }

    public User findById(int userId) throws SQLException {

        String sql = "SELECT * FROM user WHERE user_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, userId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    User user = new User();

                    user.setUserId(
                            resultSet.getInt("user_id"));

                    user.setUsername(
                            resultSet.getString("username"));

                    user.setPassword(
                            resultSet.getString("password"));

                    user.setRole(
                            resultSet.getString("role"));

                    return user;
                }
            }
        }

        return null;
    }

    public User findByUsername(String username) throws SQLException {

        String sql = "SELECT * FROM user WHERE username = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, username);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    User user = new User();

                    user.setUserId(
                            resultSet.getInt("user_id"));

                    user.setUsername(
                            resultSet.getString("username"));

                    user.setPassword(
                            resultSet.getString("password"));

                    user.setRole(
                            resultSet.getString("role"));

                    return user;
                }
            }
        }

        return null;
    }

    public void deleteById(int userId) throws SQLException {

        String sql = "DELETE FROM user WHERE user_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, userId);

            statement.executeUpdate();
        }
    }
}