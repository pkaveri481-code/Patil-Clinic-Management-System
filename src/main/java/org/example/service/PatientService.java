package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.Patient;
import org.example.repository.PatientRepository;

import java.sql.SQLException;
import java.util.List;

public class PatientService {

    private final PatientRepository patientRepository;

    public PatientService() {
        this.patientRepository = new PatientRepository();
    }

    public void addPatient(Patient patient) {

        try {
            patientRepository.save(patient);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save patient.", e);
        }
    }

    public List<Patient> getAllPatients() {

        try {
            return patientRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch patients.", e);
        }
    }

    public Patient getPatientById(int patientId) {

        try {
            Patient patient = patientRepository.findById(patientId);

            if (patient == null) {
                throw new NotFoundException(
                        "Patient not found with ID: " + patientId);
            }

            return patient;

        } catch (SQLException e) {
            throw new RuntimeException("Unable to find patient.", e);
        }
    }

    public void deletePatient(int patientId) {

        try {
            Patient patient = patientRepository.findById(patientId);

            if (patient == null) {
                throw new NotFoundException(
                        "Patient not found with ID: " + patientId);
            }

            patientRepository.deleteById(patientId);

        } catch (SQLException e) {
            throw new RuntimeException("Unable to delete patient.", e);
        }
    }
}