package org.example.service;

import org.example.exception.NotFoundException;
import org.example.model.Billing;
import org.example.repository.BillingRepository;

import java.sql.SQLException;
import java.util.List;

public class BillingService {

    private final BillingRepository billingRepository;

    public BillingService() {
        this.billingRepository = new BillingRepository();
    }

    public void addBilling(Billing billing) {
        try {
            billingRepository.save(billing);
        } catch (SQLException e) {
            throw new RuntimeException("Unable to save billing.", e);
        }
    }

    public List<Billing> getAllBills() {
        try {
            return billingRepository.findAll();
        } catch (SQLException e) {
            throw new RuntimeException("Unable to fetch bills.", e);
        }
    }

    public Billing getBillById(int billId) {
        try {
            Billing billing = billingRepository.findById(billId);

            if (billing == null) {
                throw new NotFoundException(
                        "Bill not found with ID: " + billId);
            }

            return billing;

        } catch (SQLException e) {
            throw new RuntimeException("Unable to find bill.", e);
        }
    }

    public void deleteBill(int billId) {
        try {
            Billing billing = billingRepository.findById(billId);

            if (billing == null) {
                throw new NotFoundException(
                        "Bill not found with ID: " + billId);
            }

            billingRepository.deleteById(billId);

        } catch (SQLException e) {
            throw new RuntimeException("Unable to delete bill.", e);
        }
    }
}