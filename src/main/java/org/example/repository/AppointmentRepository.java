package org.example.repository;

import org.example.model.Appointment;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AppointmentRepository {

    // =========================================================
    // SAVE APPOINTMENT
    // =========================================================

    public void save(Appointment appointment) throws SQLException {

        String sql = """
                INSERT INTO appointment
                (patient_id, doctor_id, appointment_date,
                 appointment_time, status, reason)
                VALUES (?, ?, ?, ?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql,
                     Statement.RETURN_GENERATED_KEYS)) {

            statement.setInt(
                    1,
                    appointment.getPatientId()
            );

            statement.setInt(
                    2,
                    appointment.getDoctorId()
            );

            statement.setDate(
                    3,
                    Date.valueOf(
                            appointment.getAppointmentDate()
                    )
            );

            statement.setTime(
                    4,
                    Time.valueOf(
                            appointment.getAppointmentTime()
                    )
            );

            statement.setString(
                    5,
                    appointment.getStatus()
            );

            statement.setString(
                    6,
                    appointment.getReason()
            );

            statement.executeUpdate();

            // Get automatically generated Appointment ID
            try (ResultSet generatedKeys =
                         statement.getGeneratedKeys()) {

                if (generatedKeys.next()) {

                    appointment.setAppointmentId(
                            generatedKeys.getInt(1)
                    );
                }
            }
        }
    }


    // =========================================================
    // FIND ALL APPOINTMENTS
    // =========================================================

    public List<Appointment> findAll() throws SQLException {

        List<Appointment> appointments = new ArrayList<>();

        String sql = "SELECT * FROM appointment";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql);
             ResultSet resultSet =
                     statement.executeQuery()) {

            while (resultSet.next()) {

                Appointment appointment = new Appointment();

                appointment.setAppointmentId(
                        resultSet.getInt("appointment_id")
                );

                appointment.setPatientId(
                        resultSet.getInt("patient_id")
                );

                appointment.setDoctorId(
                        resultSet.getInt("doctor_id")
                );

                Date appointmentDate =
                        resultSet.getDate("appointment_date");

                if (appointmentDate != null) {

                    appointment.setAppointmentDate(
                            appointmentDate.toLocalDate()
                    );
                }

                Time appointmentTime =
                        resultSet.getTime("appointment_time");

                if (appointmentTime != null) {

                    appointment.setAppointmentTime(
                            appointmentTime.toLocalTime()
                    );
                }

                appointment.setStatus(
                        resultSet.getString("status")
                );

                appointment.setReason(
                        resultSet.getString("reason")
                );

                appointments.add(appointment);
            }
        }

        return appointments;
    }


    // =========================================================
    // FIND APPOINTMENT BY ID
    // =========================================================

    public Appointment findById(
            int appointmentId
    ) throws SQLException {

        String sql =
                "SELECT * FROM appointment WHERE appointment_id = ?";

        try (Connection connection =
                     ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, appointmentId);

            try (ResultSet resultSet =
                         statement.executeQuery()) {

                if (resultSet.next()) {

                    Appointment appointment =
                            new Appointment();

                    appointment.setAppointmentId(
                            resultSet.getInt("appointment_id")
                    );

                    appointment.setPatientId(
                            resultSet.getInt("patient_id")
                    );

                    appointment.setDoctorId(
                            resultSet.getInt("doctor_id")
                    );

                    Date appointmentDate =
                            resultSet.getDate(
                                    "appointment_date"
                            );

                    if (appointmentDate != null) {

                        appointment.setAppointmentDate(
                                appointmentDate.toLocalDate()
                        );
                    }

                    Time appointmentTime =
                            resultSet.getTime(
                                    "appointment_time"
                            );

                    if (appointmentTime != null) {

                        appointment.setAppointmentTime(
                                appointmentTime.toLocalTime()
                        );
                    }

                    appointment.setStatus(
                            resultSet.getString("status")
                    );

                    appointment.setReason(
                            resultSet.getString("reason")
                    );

                    return appointment;
                }
            }
        }

        return null;
    }


    // =========================================================
    // DELETE APPOINTMENT BY ID
    // =========================================================

    public void deleteById(
            int appointmentId
    ) throws SQLException {

        String sql =
                "DELETE FROM appointment WHERE appointment_id = ?";

        try (Connection connection =
                     ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, appointmentId);

            statement.executeUpdate();
        }
    }
}