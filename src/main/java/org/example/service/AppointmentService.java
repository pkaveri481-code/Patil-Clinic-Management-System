package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.Appointment;
import org.example.repository.AppointmentRepository;

import java.sql.SQLException;
import java.util.List;

public class AppointmentService {

    private final AppointmentRepository appointmentRepository;

    public AppointmentService() {
        this.appointmentRepository = new AppointmentRepository();
    }

    public void addAppointment(Appointment appointment) {

        try {
            appointmentRepository.save(appointment);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save appointment.", e);
        }
    }

    public List<Appointment> getAllAppointments() {

        try {
            return appointmentRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch appointments.", e);
        }
    }

    public Appointment getAppointmentById(int appointmentId) {

        try {
            Appointment appointment =
                    appointmentRepository.findById(appointmentId);

            if (appointment == null) {
                throw new NotFoundException(
                        "Appointment not found with ID: " + appointmentId);
            }

            return appointment;

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to find appointment.", e);
        }
    }

    public void deleteAppointment(int appointmentId) {

        try {
            Appointment appointment =
                    appointmentRepository.findById(appointmentId);

            if (appointment == null) {
                throw new NotFoundException(
                        "Appointment not found with ID: " + appointmentId);
            }

            appointmentRepository.deleteById(appointmentId);

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to delete appointment.", e);
        }
    }
}