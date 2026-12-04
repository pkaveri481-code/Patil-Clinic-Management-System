package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.Patient;
import org.example.service.PatientService;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/patients")
public class PatientController extends HttpServlet {

    private PatientService patientService;

    @Override
    public void init() {
        patientService = new PatientService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "patients",
                patientService.getAllPatients()
        );

        request.getRequestDispatcher(
                "/admin/patients.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String patientName =
                    request.getParameter("patientName");

            String ageValue =
                    request.getParameter("age");

            String gender =
                    request.getParameter("gender");

            String contactNumber =
                    request.getParameter("contactNumber");

            String address =
                    request.getParameter("address");

            String disease =
                    request.getParameter("disease");

            // Validate required fields
            if (patientName == null || patientName.isBlank()
                    || ageValue == null || ageValue.isBlank()
                    || gender == null || gender.isBlank()
                    || contactNumber == null || contactNumber.isBlank()
                    || address == null || address.isBlank()
                    || disease == null || disease.isBlank()) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Please fill in all required fields."
                );
                return;
            }

            // Validate age format
            int age;

            try {
                age = Integer.parseInt(ageValue);
            } catch (NumberFormatException e) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Please enter a valid age."
                );
                return;
            }

            // Validate age range
            if (age < 1 || age > 120) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Age must be between 1 and 120."
                );
                return;
            }

            // Validate gender
            if (!gender.equals("Male")
                    && !gender.equals("Female")
                    && !gender.equals("Other")) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Please select a valid gender."
                );
                return;
            }

            // Validate contact number
            if (!contactNumber.matches("[0-9]{10}")) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Contact number must contain exactly 10 digits."
                );
                return;
            }

            // Create patient object
            Patient patient = new Patient();

            patient.setPatientName(patientName.trim());
            patient.setAge(age);
            patient.setGender(gender);
            patient.setContactNumber(contactNumber);
            patient.setAddress(address.trim());
            patient.setDisease(disease.trim());
            patient.setRegistrationDate(LocalDate.now());

            // Save patient to database
            patientService.addPatient(patient);

            // Confirm that the database generated a patient ID
            if (patient.getPatientId() <= 0) {
                throw new ServletException(
                        "Patient was saved, but the generated ID was not returned."
                );
            }

            // Send saved patient details to success page
            request.setAttribute(
                    "patientId",
                    patient.getPatientId()
            );

            request.setAttribute(
                    "patientName",
                    patient.getPatientName()
            );

            request.setAttribute(
                    "age",
                    patient.getAge()
            );

            request.setAttribute(
                    "gender",
                    patient.getGender()
            );

            request.setAttribute(
                    "contactNumber",
                    patient.getContactNumber()
            );

            request.setAttribute(
                    "address",
                    patient.getAddress()
            );

            request.setAttribute(
                    "disease",
                    patient.getDisease()
            );

            request.setAttribute(
                    "registrationDate",
                    patient.getRegistrationDate()
            );

            request.getRequestDispatcher(
                    "/admin/patient-success.jsp"
            ).forward(request, response);

        } catch (ServletException e) {
            throw e;

        } catch (Exception e) {
            throw new ServletException(
                    "Unable to save patient.",
                    e
            );
        }
    }
}
