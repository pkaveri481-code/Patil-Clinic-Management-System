package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.Appointment;
import org.example.service.AppointmentService;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;

@WebServlet("/appointments")
public class AppointmentController extends HttpServlet {

    private AppointmentService appointmentService;

    @Override
    public void init() {
        appointmentService = new AppointmentService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "appointments",
                appointmentService.getAllAppointments()
        );

        request.getRequestDispatcher(
                "/admin/appointments.jsp"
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

            LocalDate appointmentDate = LocalDate.parse(
                    request.getParameter("appointmentDate")
            );

            LocalTime appointmentTime = LocalTime.parse(
                    request.getParameter("appointmentTime")
            );

            String reason = request.getParameter("reason");

            Appointment appointment = new Appointment();

            appointment.setPatientId(patientId);
            appointment.setDoctorId(doctorId);
            appointment.setAppointmentDate(appointmentDate);
            appointment.setAppointmentTime(appointmentTime);
            appointment.setStatus("Scheduled");
            appointment.setReason(reason);

            // Save appointment into database
            appointmentService.addAppointment(appointment);

            // Send appointment details to success page
            request.setAttribute("appointment", appointment);

            // Open professional success page
            request.getRequestDispatcher(
                    "/admin/appointment-success.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save appointment.",
                    e
            );
        }
    }
}