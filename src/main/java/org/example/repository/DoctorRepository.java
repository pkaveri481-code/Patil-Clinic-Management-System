package org.example.repository;

import org.example.model.Doctor;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DoctorRepository {

    public void save(Doctor doctor) throws SQLException {

        String sql = """
                INSERT INTO doctor
                (doctor_name, qualification, specialization,
                 registration_number, phone_number, email, address)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql,
                     Statement.RETURN_GENERATED_KEYS)) {

            statement.setString(1, doctor.getDoctorName());
            statement.setString(2, doctor.getQualification());
            statement.setString(3, doctor.getSpecialization());
            statement.setString(4, doctor.getRegistrationNumber());
            statement.setString(5, doctor.getPhoneNumber());
            statement.setString(6, doctor.getEmail());
            statement.setString(7, doctor.getAddress());

            statement.executeUpdate();

            // Get automatically generated Doctor ID
            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {

                if (generatedKeys.next()) {
                    doctor.setDoctorId(generatedKeys.getInt(1));
                }
            }
        }
    }

    public List<Doctor> findAll() throws SQLException {

        List<Doctor> doctors = new ArrayList<>();

        String sql = "SELECT * FROM doctor";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                Doctor doctor = new Doctor();

                doctor.setDoctorId(
                        resultSet.getInt("doctor_id"));

                doctor.setDoctorName(
                        resultSet.getString("doctor_name"));

                doctor.setQualification(
                        resultSet.getString("qualification"));

                doctor.setSpecialization(
                        resultSet.getString("specialization"));

                doctor.setRegistrationNumber(
                        resultSet.getString("registration_number"));

                doctor.setPhoneNumber(
                        resultSet.getString("phone_number"));

                doctor.setEmail(
                        resultSet.getString("email"));

                doctor.setAddress(
                        resultSet.getString("address"));

                doctors.add(doctor);
            }
        }

        return doctors;
    }

    public Doctor findById(int doctorId) throws SQLException {

        String sql =
                "SELECT * FROM doctor WHERE doctor_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, doctorId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    Doctor doctor = new Doctor();

                    doctor.setDoctorId(
                            resultSet.getInt("doctor_id"));

                    doctor.setDoctorName(
                            resultSet.getString("doctor_name"));

                    doctor.setQualification(
                            resultSet.getString("qualification"));

                    doctor.setSpecialization(
                            resultSet.getString("specialization"));

                    doctor.setRegistrationNumber(
                            resultSet.getString("registration_number"));

                    doctor.setPhoneNumber(
                            resultSet.getString("phone_number"));

                    doctor.setEmail(
                            resultSet.getString("email"));

                    doctor.setAddress(
                            resultSet.getString("address"));

                    return doctor;
                }
            }
        }

        return null;
    }

    public void deleteById(int doctorId) throws SQLException {

        String sql =
                "DELETE FROM doctor WHERE doctor_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, doctorId);
            statement.executeUpdate();
        }
    }
}