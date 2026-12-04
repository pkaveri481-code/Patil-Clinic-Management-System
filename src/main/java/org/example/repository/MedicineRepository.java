package org.example.repository;

import org.example.model.Medicine;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MedicineRepository {

    public void save(Medicine medicine) throws SQLException {

        String sql = """
                INSERT INTO medicine
                (medicine_name, medicine_type, quantity, price, description)
                VALUES (?, ?, ?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql,
                     Statement.RETURN_GENERATED_KEYS)) {

            statement.setString(1, medicine.getMedicineName());
            statement.setString(2, medicine.getMedicineType());
            statement.setInt(3, medicine.getQuantity());
            statement.setDouble(4, medicine.getPrice());
            statement.setString(5, medicine.getDescription());

            statement.executeUpdate();

            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {

                if (generatedKeys.next()) {
                    medicine.setMedicineId(
                            generatedKeys.getInt(1)
                    );
                }
            }
        }
    }

    public List<Medicine> findAll() throws SQLException {

        List<Medicine> medicines = new ArrayList<>();

        String sql = "SELECT * FROM medicine";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql);
             ResultSet resultSet =
                     statement.executeQuery()) {

            while (resultSet.next()) {

                Medicine medicine = new Medicine();

                medicine.setMedicineId(
                        resultSet.getInt("medicine_id"));

                medicine.setMedicineName(
                        resultSet.getString("medicine_name"));

                medicine.setMedicineType(
                        resultSet.getString("medicine_type"));

                medicine.setQuantity(
                        resultSet.getInt("quantity"));

                medicine.setPrice(
                        resultSet.getDouble("price"));

                medicine.setDescription(
                        resultSet.getString("description"));

                medicines.add(medicine);
            }
        }

        return medicines;
    }

    public Medicine findById(int medicineId)
            throws SQLException {

        String sql =
                "SELECT * FROM medicine WHERE medicine_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, medicineId);

            try (ResultSet resultSet =
                         statement.executeQuery()) {

                if (resultSet.next()) {

                    Medicine medicine = new Medicine();

                    medicine.setMedicineId(
                            resultSet.getInt("medicine_id"));

                    medicine.setMedicineName(
                            resultSet.getString("medicine_name"));

                    medicine.setMedicineType(
                            resultSet.getString("medicine_type"));

                    medicine.setQuantity(
                            resultSet.getInt("quantity"));

                    medicine.setPrice(
                            resultSet.getDouble("price"));

                    medicine.setDescription(
                            resultSet.getString("description"));

                    return medicine;
                }
            }
        }

        return null;
    }

    public void deleteById(int medicineId)
            throws SQLException {

        String sql =
                "DELETE FROM medicine WHERE medicine_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, medicineId);

            statement.executeUpdate();
        }
    }
}
