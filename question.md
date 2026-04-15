# Central Health Database System

## 1. Use Case Diagram

You can draw the use case diagram using the following representation:

```mermaid
usecaseDiagram
actor Citizen
actor Doctor
actor Nurse
actor LabTechnician as "Lab Technician"
actor Admin as "System Admin"

rectangle CentralHealthDatabaseSystem {
  Citizen --> (Register in System)
  Admin --> (Generate Unique Health ID)
  Doctor --> (Login Securely)
  Nurse --> (Login Securely)
  LabTechnician --> (Login Securely)
  Admin --> (Manage User Accounts)
  Admin --> (Assign Roles and Permissions)
  Doctor --> (View Patient Medical History)
  Nurse --> (View Patient Medical History)
  Doctor --> (Create Prescription)
  Doctor --> (Update Diagnosis and Treatment)
  LabTechnician --> (Upload Test Results)
  Doctor --> (View Test Results)
  Nurse --> (Update Patient Visit Info)
  Doctor --> (Search Patient by Health ID)
  Nurse --> (Search Patient by Health ID)
}
```

Main actors:

- `Citizen`
- `Doctor`
- `Nurse`
- `Lab Technician`
- `System Admin`

Main use cases:

- Register citizen
- Generate unique health ID
- Login securely
- Search patient by health ID
- View medical history
- Create prescription
- Update diagnosis/treatment
- Upload test results
- Manage user accounts and permissions

---

## 2. JSP Page to Create a New Prescription

File: `src/main/webapp/createPrescription.jsp`

```jsp
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Prescription</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f4f7fb;
        }
        .container {
            width: 500px;
            margin: auto;
            background: white;
            padding: 24px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
        }
        button {
            background-color: #007b5e;
            color: white;
            border: none;
            padding: 10px 16px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Create New Prescription</h2>

        <form action="createPrescription" method="post">
            <label>Patient Health ID:</label>
            <input type="text" name="healthId" required>

            <label>Doctor Name:</label>
            <input type="text" name="doctorName" required>

            <label>Diagnosis:</label>
            <input type="text" name="diagnosis" required>

            <label>Medicines:</label>
            <textarea name="medicines" rows="4" required></textarea>

            <label>Advice:</label>
            <textarea name="advice" rows="3"></textarea>

            <button type="submit">Save Prescription</button>
        </form>
    </div>
</body>
</html>
```

---

## 3. Servlet Class to Handle the Prescription Form

File: `src/main/java/com/health/servlet/PrescriptionServlet.java`

```java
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
```

Explanation:

- The servlet receives form data using `request.getParameter()`
- Then it processes the values
- Finally, it forwards to a success JSP page

---

## 4. Controller Method to Forward Upcoming Patients List

File: `src/main/java/com/health/controller/PatientController.java`

```java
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
```

---

## 5. JSP Page to View the List of Upcoming Patients

File: `src/main/webapp/upcomingPatients.jsp`

```jsp
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upcoming Patients</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f9fafb;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }
        th {
            background-color: #007b5e;
            color: white;
        }
        a.button {
            background-color: #007bff;
            color: white;
            padding: 6px 10px;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <h2>Upcoming Patients</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Age</th>
            <th>Appointment Time</th>
            <th>Action</th>
        </tr>

        <c:forEach var="patient" items="${patients}">
            <tr>
                <td>${patient.id}</td>
                <td>${patient.name}</td>
                <td>${patient.age}</td>
                <td>${patient.appointmentTime}</td>
                <td>
                    <a class="button" href="patientDetails?id=${patient.id}">View Details</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
```

---

## Extra: Sample `Patient` Model Class

File: `src/main/java/com/health/model/Patient.java`

```java
package com.health.model;

public class Patient {
    private int id;
    private String name;
    private int age;
    private String appointmentTime;

    public Patient(int id, String name, int age, String appointmentTime) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.appointmentTime = appointmentTime;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getAppointmentTime() {
        return appointmentTime;
    }
}
```

---

## Extra: Success JSP Page

File: `src/main/webapp/prescriptionSuccess.jsp`

```jsp
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Prescription Saved</title>
</head>
<body>
    <h2>${message}</h2>
    <p><strong>Doctor:</strong> ${doctorName}</p>
    <p><strong>Diagnosis:</strong> ${diagnosis}</p>
    <p><strong>Medicines:</strong> ${medicines}</p>
    <p><strong>Advice:</strong> ${advice}</p>
</body>
</html>
```

---

## Small Project Structure

```text
Java-mid-question-anware/
│-- question.md
│-- pom.xml
└── src/
    └── main/
        ├── java/
        │   └── com/
        │       └── health/
        │           ├── controller/
        │           │   └── PatientController.java
        │           ├── model/
        │           │   └── Patient.java
        │           └── servlet/
        │               └── PrescriptionServlet.java
        └── webapp/
            ├── createPrescription.jsp
            ├── prescriptionSuccess.jsp
            ├── upcomingPatients.jsp
            └── WEB-INF/
                └── web.xml
```

This is a complete exam-style answer. If you want, this answer can be written in a shorter handwritten-exam format too.
