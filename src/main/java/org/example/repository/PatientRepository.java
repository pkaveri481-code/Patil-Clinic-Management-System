package org.example.repository;

import org.example.model.Patient;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PatientRepository {

    public void save(Patient patient) throws SQLException {

        String sql = """
                INSERT INTO patient
                (patient_name, age, gender, contact_number, address, disease, registration_date)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql,
                     Statement.RETURN_GENERATED_KEYS)) {

            statement.setString(1, patient.getPatientName());
            statement.setInt(2, patient.getAge());
            statement.setString(3, patient.getGender());
            statement.setString(4, patient.getContactNumber());
            statement.setString(5, patient.getAddress());
            statement.setString(6, patient.getDisease());
            statement.setDate(7, Date.valueOf(patient.getRegistrationDate()));

            statement.executeUpdate();

            // Get the automatically generated Patient ID
            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {

                if (generatedKeys.next()) {
                    patient.setPatientId(generatedKeys.getInt(1));
                }
            }
        }
    }

    public List<Patient> findAll() throws SQLException {

        List<Patient> patients = new ArrayList<>();

        String sql = "SELECT * FROM patient";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                Patient patient = new Patient();

                patient.setPatientId(resultSet.getInt("patient_id"));
                patient.setPatientName(resultSet.getString("patient_name"));
                patient.setAge(resultSet.getInt("age"));
                patient.setGender(resultSet.getString("gender"));
                patient.setContactNumber(resultSet.getString("contact_number"));
                patient.setAddress(resultSet.getString("address"));
                patient.setDisease(resultSet.getString("disease"));

                Date registrationDate =
                        resultSet.getDate("registration_date");

                if (registrationDate != null) {
                    patient.setRegistrationDate(
                            registrationDate.toLocalDate());
                }

                patients.add(patient);
            }
        }

        return patients;
    }

    public Patient findById(int patientId) throws SQLException {

        String sql = "SELECT * FROM patient WHERE patient_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, patientId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    Patient patient = new Patient();

                    patient.setPatientId(
                            resultSet.getInt("patient_id"));

                    patient.setPatientName(
                            resultSet.getString("patient_name"));

                    patient.setAge(
                            resultSet.getInt("age"));

                    patient.setGender(
                            resultSet.getString("gender"));

                    patient.setContactNumber(
                            resultSet.getString("contact_number"));

                    patient.setAddress(
                            resultSet.getString("address"));

                    patient.setDisease(
                            resultSet.getString("disease"));

                    Date registrationDate =
                            resultSet.getDate("registration_date");

                    if (registrationDate != null) {
                        patient.setRegistrationDate(
                                registrationDate.toLocalDate());
                    }

                    return patient;
                }
            }
        }

        return null;
    }

    public void deleteById(int patientId) throws SQLException {

        String sql =
                "DELETE FROM patient WHERE patient_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, patientId);
            statement.executeUpdate();
        }
    }
}