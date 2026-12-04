package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.Doctor;
import org.example.repository.DoctorRepository;

import java.sql.SQLException;
import java.util.List;

public class DoctorService {

    private final DoctorRepository doctorRepository;

    public DoctorService() {
        this.doctorRepository = new DoctorRepository();
    }

    public void addDoctor(Doctor doctor) {

        try {
            doctorRepository.save(doctor);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save doctor.", e);
        }
    }

    public List<Doctor> getAllDoctors() {

        try {
            return doctorRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch doctors.", e);
        }
    }

    public Doctor getDoctorById(int doctorId) {

        try {
            Doctor doctor = doctorRepository.findById(doctorId);

            if (doctor == null) {
                throw new NotFoundException(
                        "Doctor not found with ID: " + doctorId);
            }

            return doctor;

        } catch (SQLException e) {
            throw new RuntimeException("Unable to find doctor.", e);
        }
    }

    public void deleteDoctor(int doctorId) {

        try {
            Doctor doctor = doctorRepository.findById(doctorId);

            if (doctor == null) {
                throw new NotFoundException(
                        "Doctor not found with ID: " + doctorId);
            }

            doctorRepository.deleteById(doctorId);

        } catch (SQLException e) {
            throw new RuntimeException("Unable to delete doctor.", e);
        }
    }
}