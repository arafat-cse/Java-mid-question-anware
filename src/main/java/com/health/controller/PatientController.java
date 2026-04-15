package com.health.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.health.model.Patient;

@Controller
public class PatientController {

    @GetMapping("/upcoming-patients")
    public String showUpcomingPatients(Model model) {
        List<Patient> patients = new ArrayList<>();

        patients.add(new Patient(1, "Rahim Uddin", 35, "2025-08-16 10:00 AM"));
        patients.add(new Patient(2, "Karim Hasan", 42, "2025-08-16 11:00 AM"));
        patients.add(new Patient(3, "Sumaiya Akter", 28, "2025-08-16 12:00 PM"));

        model.addAttribute("patients", patients);
        return "upcomingPatients";
    }
}
