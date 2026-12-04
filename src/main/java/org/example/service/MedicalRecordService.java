package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.MedicalRecord;
import org.example.repository.MedicalRecordRepository;

import java.sql.SQLException;
import java.util.List;

public class MedicalRecordService {

    private final MedicalRecordRepository medicalRecordRepository;

    public MedicalRecordService() {
        this.medicalRecordRepository = new MedicalRecordRepository();
    }

    public void addMedicalRecord(MedicalRecord record) {
        try {
            medicalRecordRepository.save(record);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save medical record.", e);
        }
    }

    public List<MedicalRecord> getAllMedicalRecords() {
        try {
            return medicalRecordRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to fetch medical records.", e);
        }
    }

    public MedicalRecord getMedicalRecordById(int recordId) {
        try {
            MedicalRecord record =
                    medicalRecordRepository.findById(recordId);

            if (record == null) {
                throw new NotFoundException(
                        "Medical record not found with ID: " + recordId);
            }

            return record;

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to find medical record.", e);
        }
    }

    public void deleteMedicalRecord(int recordId) {
        try {
            MedicalRecord record =
                    medicalRecordRepository.findById(recordId);

            if (record == null) {
                throw new NotFoundException(
                        "Medical record not found with ID: " + recordId);
            }

            medicalRecordRepository.deleteById(recordId);

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to delete medical record.", e);
        }
    }
}