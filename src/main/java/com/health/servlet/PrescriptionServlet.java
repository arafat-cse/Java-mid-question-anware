package com.health.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/createPrescription")
public class PrescriptionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String healthId = request.getParameter("healthId");
        String doctorName = request.getParameter("doctorName");
        String diagnosis = request.getParameter("diagnosis");
        String medicines = request.getParameter("medicines");
        String advice = request.getParameter("advice");

        request.setAttribute("message", "Prescription created successfully for Health ID: " + healthId);
        request.setAttribute("healthId", healthId);
        request.setAttribute("doctorName", doctorName);
        request.setAttribute("diagnosis", diagnosis);
        request.setAttribute("medicines", medicines);
        request.setAttribute("advice", advice);

        request.getRequestDispatcher("/prescriptionSuccess.jsp").forward(request, response);
    }
}
