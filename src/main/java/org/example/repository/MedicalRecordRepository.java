package org.example.repository;

import org.example.model.MedicalRecord;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MedicalRecordRepository {

    public void save(MedicalRecord record) throws SQLException {

        String sql = """
                INSERT INTO medical_record
                (patient_id, doctor_id, visit_date, symptoms,
                 diagnosis, treatment, notes)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql,
                     Statement.RETURN_GENERATED_KEYS)) {

            statement.setInt(1, record.getPatientId());
            statement.setInt(2, record.getDoctorId());
            statement.setDate(3, Date.valueOf(record.getVisitDate()));
            statement.setString(4, record.getSymptoms());
            statement.setString(5, record.getDiagnosis());
            statement.setString(6, record.getTreatment());
            statement.setString(7, record.getNotes());

            statement.executeUpdate();

            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {

                if (generatedKeys.next()) {
                    record.setRecordId(
                            generatedKeys.getInt(1)
                    );
                }
            }
        }
    }

    public List<MedicalRecord> findAll() throws SQLException {

        List<MedicalRecord> records = new ArrayList<>();

        String sql = "SELECT * FROM medical_record";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                MedicalRecord record = new MedicalRecord();

                record.setRecordId(resultSet.getInt("record_id"));
                record.setPatientId(resultSet.getInt("patient_id"));
                record.setDoctorId(resultSet.getInt("doctor_id"));

                Date visitDate = resultSet.getDate("visit_date");

                if (visitDate != null) {
                    record.setVisitDate(visitDate.toLocalDate());
                }

                record.setSymptoms(resultSet.getString("symptoms"));
                record.setDiagnosis(resultSet.getString("diagnosis"));
                record.setTreatment(resultSet.getString("treatment"));
                record.setNotes(resultSet.getString("notes"));

                records.add(record);
            }
        }

        return records;
    }

    public MedicalRecord findById(int recordId) throws SQLException {

        String sql =
                "SELECT * FROM medical_record WHERE record_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, recordId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    MedicalRecord record = new MedicalRecord();

                    record.setRecordId(
                            resultSet.getInt("record_id"));

                    record.setPatientId(
                            resultSet.getInt("patient_id"));

                    record.setDoctorId(
                            resultSet.getInt("doctor_id"));

                    Date visitDate =
                            resultSet.getDate("visit_date");

                    if (visitDate != null) {
                        record.setVisitDate(
                                visitDate.toLocalDate());
                    }

                    record.setSymptoms(
                            resultSet.getString("symptoms"));

                    record.setDiagnosis(
                            resultSet.getString("diagnosis"));

                    record.setTreatment(
                            resultSet.getString("treatment"));

                    record.setNotes(
                            resultSet.getString("notes"));

                    return record;
                }
            }
        }

        return null;
    }

    public void deleteById(int recordId) throws SQLException {

        String sql =
                "DELETE FROM medical_record WHERE record_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, recordId);

            statement.executeUpdate();
        }
    }
}