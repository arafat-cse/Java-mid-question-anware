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
            box-sizing: border-box;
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
