package org.example.service;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionService {

    private static final String URL =
            "jdbc:mysql://localhost:3306/clinic_db";

    private static final String USER =
            System.getenv("CLINIC_DB_USER");

    private static final String PASSWORD =
            System.getenv("CLINIC_DB_PASSWORD");

    // Database Connection Method
    public static Connection getConnection() throws SQLException {

        if (USER == null || USER.isBlank()
                || PASSWORD == null || PASSWORD.isBlank()) {

            throw new SQLException(
                    "Database username or password is not configured. " +
                            "Please set CLINIC_DB_USER and CLINIC_DB_PASSWORD."
            );
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

        } catch (ClassNotFoundException e) {

            throw new SQLException(
                    "MySQL JDBC Driver not found.", e
            );
        }

        return DriverManager.getConnection(
                URL,
                USER,
                PASSWORD
        );
    }

    // Database Connection Test
    public static void main(String[] args) {

        System.out.println("Checking Clinic Database Connection...");

        try (Connection connection = getConnection()) {

            if (connection != null && !connection.isClosed()) {

                System.out.println("----------------------------------");
                System.out.println(
                        "Clinic Database Connected Successfully!"
                );
                System.out.println("Database: clinic_db");
                System.out.println("----------------------------------");
            }

        } catch (SQLException e) {

            System.out.println("Database Connection Failed!");
            System.out.println("Please check MySQL Server and credentials.");
            e.printStackTrace();
        }
    }
}
