package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.Prescription;
import org.example.repository.PrescriptionRepository;

import java.sql.SQLException;
import java.util.List;

public class PrescriptionService {

    private final PrescriptionRepository prescriptionRepository;

    public PrescriptionService() {
        this.prescriptionRepository = new PrescriptionRepository();
    }

    public void addPrescription(Prescription prescription) {
        try {
            prescriptionRepository.save(prescription);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save prescription.", e);
        }
    }

    public List<Prescription> getAllPrescriptions() {
        try {
            return prescriptionRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch prescriptions.", e);
        }
    }

    public Prescription getPrescriptionById(int prescriptionId) {
        try {
            Prescription prescription =
                    prescriptionRepository.findById(prescriptionId);

            if (prescription == null) {
                throw new NotFoundException(
                        "Prescription not found with ID: " + prescriptionId);
            }

            return prescription;

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to find prescription.", e);
        }
    }

    public void deletePrescription(int prescriptionId) {
        try {
            Prescription prescription =
                    prescriptionRepository.findById(prescriptionId);

            if (prescription == null) {
                throw new NotFoundException(
                        "Prescription not found with ID: " + prescriptionId);
            }

            prescriptionRepository.deleteById(prescriptionId);

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to delete prescription.", e);
        }
    }
}