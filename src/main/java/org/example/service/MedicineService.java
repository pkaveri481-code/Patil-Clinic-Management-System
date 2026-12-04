package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.Medicine;
import org.example.repository.MedicineRepository;

import java.sql.SQLException;
import java.util.List;

public class MedicineService {

    private final MedicineRepository medicineRepository;

    public MedicineService() {
        this.medicineRepository = new MedicineRepository();
    }

    public void addMedicine(Medicine medicine) {
        try {
            medicineRepository.save(medicine);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save medicine.", e);
        }
    }

    public List<Medicine> getAllMedicines() {
        try {
            return medicineRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch medicines.", e);
        }
    }

    public Medicine getMedicineById(int medicineId) {
        try {
            Medicine medicine = medicineRepository.findById(medicineId);

            if (medicine == null) {
                throw new NotFoundException(
                        "Medicine not found with ID: " + medicineId);
            }

            return medicine;

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to find medicine.", e);
        }
    }

    public void deleteMedicine(int medicineId) {
        try {
            Medicine medicine = medicineRepository.findById(medicineId);

            if (medicine == null) {
                throw new NotFoundException(
                        "Medicine not found with ID: " + medicineId);
            }

            medicineRepository.deleteById(medicineId);

        } catch (SQLException e) {
            throw new RuntimeException(
                    "Unable to delete medicine.", e);
        }
    }
}