package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.MedicalRecord;
import org.example.service.MedicalRecordService;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/medical-records")
public class MedicalRecordController extends HttpServlet {

    private MedicalRecordService medicalRecordService;

    @Override
    public void init() {
        medicalRecordService = new MedicalRecordService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("medicalRecords",
                medicalRecordService.getAllMedicalRecords());

        request.getRequestDispatcher(
                "/admin/medical-records.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            MedicalRecord record = new MedicalRecord();

            record.setPatientId(
                    Integer.parseInt(
                            request.getParameter("patientId")));

            record.setDoctorId(
                    Integer.parseInt(
                            request.getParameter("doctorId")));

            record.setVisitDate(
                    LocalDate.parse(
                            request.getParameter("visitDate")));

            record.setSymptoms(
                    request.getParameter("symptoms"));

            record.setDiagnosis(
                    request.getParameter("diagnosis"));

            record.setTreatment(
                    request.getParameter("treatment"));

            record.setNotes(
                    request.getParameter("notes"));

            medicalRecordService.addMedicalRecord(record);

            request.setAttribute(
                     "medicalRecord",
                    record);

            request.getRequestDispatcher(
                    "/admin/medical-record-success.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save medical record.", e);
        }
    }
}