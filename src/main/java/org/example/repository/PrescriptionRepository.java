package org.example.repository;

import org.example.model.Prescription;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PrescriptionRepository {

    public void save(Prescription prescription) throws SQLException {

        String sql = """
                INSERT INTO prescription
                (patient_id, doctor_id, prescription_date,
                 diagnosis, medicines, instructions)
                VALUES (?, ?, ?, ?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql, Statement.RETURN_GENERATED_KEYS)) {

            statement.setInt(1, prescription.getPatientId());
            statement.setInt(2, prescription.getDoctorId());
            statement.setDate(3,
                    Date.valueOf(prescription.getPrescriptionDate()));
            statement.setString(4, prescription.getDiagnosis());
            statement.setString(5, prescription.getMedicines());
            statement.setString(6, prescription.getInstructions());

            statement.executeUpdate();

            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    prescription.setPrescriptionId(
                            generatedKeys.getInt(1));
                }
            }
        }
    }

    public List<Prescription> findAll() throws SQLException {

        List<Prescription> prescriptions = new ArrayList<>();

        String sql = "SELECT * FROM prescription";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                Prescription prescription = new Prescription();

                prescription.setPrescriptionId(
                        resultSet.getInt("prescription_id"));

                prescription.setPatientId(
                        resultSet.getInt("patient_id"));

                prescription.setDoctorId(
                        resultSet.getInt("doctor_id"));

                Date prescriptionDate =
                        resultSet.getDate("prescription_date");

                if (prescriptionDate != null) {
                    prescription.setPrescriptionDate(
                            prescriptionDate.toLocalDate());
                }

                prescription.setDiagnosis(
                        resultSet.getString("diagnosis"));

                prescription.setMedicines(
                        resultSet.getString("medicines"));

                prescription.setInstructions(
                        resultSet.getString("instructions"));

                prescriptions.add(prescription);
            }
        }

        return prescriptions;
    }

    public Prescription findById(int prescriptionId) throws SQLException {

        String sql =
                "SELECT * FROM prescription WHERE prescription_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, prescriptionId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    Prescription prescription = new Prescription();

                    prescription.setPrescriptionId(
                            resultSet.getInt("prescription_id"));

                    prescription.setPatientId(
                            resultSet.getInt("patient_id"));

                    prescription.setDoctorId(
                            resultSet.getInt("doctor_id"));

                    Date prescriptionDate =
                            resultSet.getDate("prescription_date");

                    if (prescriptionDate != null) {
                        prescription.setPrescriptionDate(
                                prescriptionDate.toLocalDate());
                    }

                    prescription.setDiagnosis(
                            resultSet.getString("diagnosis"));

                    prescription.setMedicines(
                            resultSet.getString("medicines"));

                    prescription.setInstructions(
                            resultSet.getString("instructions"));

                    return prescription;
                }
            }
        }

        return null;
    }

    public void deleteById(int prescriptionId) throws SQLException {

        String sql =
                "DELETE FROM prescription WHERE prescription_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, prescriptionId);
            statement.executeUpdate();
        }
    }
}