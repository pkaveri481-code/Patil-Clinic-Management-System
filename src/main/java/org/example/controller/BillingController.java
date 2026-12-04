package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.Billing;
import org.example.service.BillingService;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/billing")
public class BillingController extends HttpServlet {

    private BillingService billingService;

    @Override
    public void init() {
        billingService = new BillingService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("bills",
                billingService.getAllBills());

        request.getRequestDispatcher(
                "/admin/billing.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Billing billing = new Billing();

            billing.setPatientId(
                    Integer.parseInt(
                            request.getParameter("patientId")));

            billing.setBillDate(
                    LocalDate.parse(
                            request.getParameter("billDate")));

            billing.setConsultationFee(
                    Double.parseDouble(
                            request.getParameter("consultationFee")));

            billing.setMedicineCharges(
                    Double.parseDouble(
                            request.getParameter("medicineCharges")));

            billing.setOtherCharges(
                    Double.parseDouble(
                            request.getParameter("otherCharges")));

            double totalAmount =
                    billing.getConsultationFee()
                            + billing.getMedicineCharges()
                            + billing.getOtherCharges();

            billing.setTotalAmount(totalAmount);

            billing.setPaymentStatus(
                    request.getParameter("paymentStatus"));

            billingService.addBilling(billing);

            request.setAttribute(
                    "billing",
                    billing);

            request.getRequestDispatcher(
                    "/admin/billing-success.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save billing record.", e);
        }
    }
}