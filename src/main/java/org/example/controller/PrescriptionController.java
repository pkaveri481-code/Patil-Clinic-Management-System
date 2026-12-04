package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.Prescription;
import org.example.service.PrescriptionService;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/prescriptions")
public class PrescriptionController extends HttpServlet {

    private PrescriptionService prescriptionService;

    @Override
    public void init() {
        prescriptionService = new PrescriptionService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "prescriptions",
                prescriptionService.getAllPrescriptions()
        );

        request.getRequestDispatcher(
                "/admin/prescriptions.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int patientId = Integer.parseInt(
                    request.getParameter("patientId")
            );

            int doctorId = Integer.parseInt(
                    request.getParameter("doctorId")
            );

            LocalDate prescriptionDate = LocalDate.parse(
                    request.getParameter("prescriptionDate")
            );

            String diagnosis =
                    request.getParameter("diagnosis");

            String medicines =
                    request.getParameter("medicines");

            String instructions =
                    request.getParameter("instructions");


            Prescription prescription = new Prescription();

            prescription.setPatientId(patientId);
            prescription.setDoctorId(doctorId);
            prescription.setPrescriptionDate(prescriptionDate);
            prescription.setDiagnosis(diagnosis);
            prescription.setMedicines(medicines);
            prescription.setInstructions(instructions);


            // Save prescription into database
            prescriptionService.addPrescription(prescription);


            // Send saved prescription details to success page
            request.setAttribute(
                    "prescription",
                    prescription
            );


            // Open professional success page
            request.getRequestDispatcher(
                    "/admin/prescription-success.jsp"
            ).forward(request, response);


        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save prescription.",
                    e
            );
        }
    }
}