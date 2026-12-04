package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.service.PatientService;
import org.example.service.DoctorService;
import org.example.service.AppointmentService;
import org.example.service.PrescriptionService;
import org.example.service.MedicalRecordService;
import org.example.service.MedicineService;
import org.example.service.BillingService;
import org.example.service.UserService;

import java.io.IOException;

@WebServlet("/reports")
public class ReportsController extends HttpServlet {

    private PatientService patientService;
    private DoctorService doctorService;
    private AppointmentService appointmentService;
    private PrescriptionService prescriptionService;
    private MedicalRecordService medicalRecordService;
    private MedicineService medicineService;
    private BillingService billingService;
    private UserService userService;

    @Override
    public void init() {
        patientService = new PatientService();
        doctorService = new DoctorService();
        appointmentService = new AppointmentService();
        prescriptionService = new PrescriptionService();
        medicalRecordService = new MedicalRecordService();
        medicineService = new MedicineService();
        billingService = new BillingService();
        userService = new UserService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {
            request.setAttribute(
                    "patients", patientService.getAllPatients());

            request.setAttribute(
                    "doctors", doctorService.getAllDoctors());

            request.setAttribute(
                    "appointments", appointmentService.getAllAppointments());

            request.setAttribute(
                    "prescriptions", prescriptionService.getAllPrescriptions());

            request.setAttribute(
                    "medicalRecords",
                    medicalRecordService.getAllMedicalRecords());

            request.setAttribute(
                    "medicines", medicineService.getAllMedicines());

            request.setAttribute(
                    "bills", billingService.getAllBills());

            request.setAttribute(
                    "users", userService.getAllUsers());

            request.getRequestDispatcher(
                    "/admin/reports.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                    "Unable to load clinic reports.", e);
        }
    }
}
