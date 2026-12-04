package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.example.model.Medicine;
import org.example.service.MedicineService;

import java.io.IOException;

@WebServlet("/medicines")
public class MedicineController extends HttpServlet {

    private MedicineService medicineService;

    @Override
    public void init() {
        medicineService = new MedicineService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("medicines",
                medicineService.getAllMedicines());

        request.getRequestDispatcher(
                "/admin/medicines.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Medicine medicine = new Medicine();

            medicine.setMedicineName(
                    request.getParameter("medicineName"));

            medicine.setMedicineType(
                    request.getParameter("medicineType"));

            medicine.setQuantity(
                    Integer.parseInt(
                            request.getParameter("quantity")));

            medicine.setPrice(
                    Double.parseDouble(
                            request.getParameter("price")));

            medicine.setDescription(
                    request.getParameter("description"));

            medicineService.addMedicine(medicine);

            request.setAttribute(
                    "medicine",
                    medicine);

            request.getRequestDispatcher(
                    "/admin/medicine-success.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save medicine.", e);
        }
    }
}