package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.Doctor;
import org.example.service.DoctorService;

import java.io.IOException;

@WebServlet("/doctors")
public class DoctorController extends HttpServlet {

    private DoctorService doctorService;

    @Override
    public void init() {
        doctorService = new DoctorService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "doctors",
                doctorService.getAllDoctors()
        );

        request.getRequestDispatcher(
                "/admin/doctors.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String doctorName =
                    request.getParameter("doctorName");

            String qualification =
                    request.getParameter("qualification");

            String specialization =
                    request.getParameter("specialization");

            String registrationNumber =
                    request.getParameter("registrationNumber");

            String phoneNumber =
                    request.getParameter("phoneNumber");

            String email =
                    request.getParameter("email");

            String address =
                    request.getParameter("address");


            Doctor doctor = new Doctor();

            doctor.setDoctorName(doctorName);
            doctor.setQualification(qualification);
            doctor.setSpecialization(specialization);
            doctor.setRegistrationNumber(registrationNumber);
            doctor.setPhoneNumber(phoneNumber);
            doctor.setEmail(email);
            doctor.setAddress(address);


            // Save doctor into database
            doctorService.addDoctor(doctor);


            // Send saved doctor details to success page
            request.setAttribute(
                    "doctorId",
                    doctor.getDoctorId()
            );

            request.setAttribute(
                    "doctorName",
                    doctor.getDoctorName()
            );

            request.setAttribute(
                    "qualification",
                    doctor.getQualification()
            );

            request.setAttribute(
                    "specialization",
                    doctor.getSpecialization()
            );

            request.setAttribute(
                    "registrationNumber",
                    doctor.getRegistrationNumber()
            );

            request.setAttribute(
                    "phoneNumber",
                    doctor.getPhoneNumber()
            );

            request.setAttribute(
                    "email",
                    doctor.getEmail()
            );

            request.setAttribute(
                    "address",
                    doctor.getAddress()
            );


            request.getRequestDispatcher(
                    "/admin/doctor-success.jsp"
            ).forward(request, response);


        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save doctor.",
                    e
            );
        }
    }
}