package org.example.repository;

import org.example.model.Billing;
import org.example.service.ConnectionService;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BillingRepository {

    public void save(Billing billing) throws SQLException {

        String sql = """
                INSERT INTO billing
                (patient_id, bill_date, consultation_fee,
                 medicine_charges, other_charges, total_amount, payment_status)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """;

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     sql, Statement.RETURN_GENERATED_KEYS)) {

            statement.setInt(1, billing.getPatientId());
            statement.setDate(2, Date.valueOf(billing.getBillDate()));
            statement.setDouble(3, billing.getConsultationFee());
            statement.setDouble(4, billing.getMedicineCharges());
            statement.setDouble(5, billing.getOtherCharges());
            statement.setDouble(6, billing.getTotalAmount());
            statement.setString(7, billing.getPaymentStatus());

            statement.executeUpdate();

            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {

                if (generatedKeys.next()) {
                    billing.setBillId(
                            generatedKeys.getInt(1));
                }
            }
        }
    }

    public List<Billing> findAll() throws SQLException {

        List<Billing> bills = new ArrayList<>();

        String sql = "SELECT * FROM billing";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                Billing billing = new Billing();

                billing.setBillId(
                        resultSet.getInt("bill_id"));

                billing.setPatientId(
                        resultSet.getInt("patient_id"));

                Date billDate =
                        resultSet.getDate("bill_date");

                if (billDate != null) {
                    billing.setBillDate(
                            billDate.toLocalDate());
                }

                billing.setConsultationFee(
                        resultSet.getDouble("consultation_fee"));

                billing.setMedicineCharges(
                        resultSet.getDouble("medicine_charges"));

                billing.setOtherCharges(
                        resultSet.getDouble("other_charges"));

                billing.setTotalAmount(
                        resultSet.getDouble("total_amount"));

                billing.setPaymentStatus(
                        resultSet.getString("payment_status"));

                bills.add(billing);
            }
        }

        return bills;
    }

    public Billing findById(int billId) throws SQLException {

        String sql =
                "SELECT * FROM billing WHERE bill_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, billId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    Billing billing = new Billing();

                    billing.setBillId(
                            resultSet.getInt("bill_id"));

                    billing.setPatientId(
                            resultSet.getInt("patient_id"));

                    Date billDate =
                            resultSet.getDate("bill_date");

                    if (billDate != null) {
                        billing.setBillDate(
                                billDate.toLocalDate());
                    }

                    billing.setConsultationFee(
                            resultSet.getDouble("consultation_fee"));

                    billing.setMedicineCharges(
                            resultSet.getDouble("medicine_charges"));

                    billing.setOtherCharges(
                            resultSet.getDouble("other_charges"));

                    billing.setTotalAmount(
                            resultSet.getDouble("total_amount"));

                    billing.setPaymentStatus(
                            resultSet.getString("payment_status"));

                    return billing;
                }
            }
        }

        return null;
    }

    public void deleteById(int billId) throws SQLException {

        String sql =
                "DELETE FROM billing WHERE bill_id = ?";

        try (Connection connection = ConnectionService.getConnection();
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(1, billId);

            statement.executeUpdate();
        }
    }
}