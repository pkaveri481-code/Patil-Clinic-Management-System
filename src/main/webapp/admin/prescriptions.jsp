<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Prescription" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Prescriptions | Patil Clinic</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Times New Roman", Times, serif;
            background: #f4f9fc;
            color: #172b4d;
            min-height: 100vh;
            font-size: 17px;
        }

        /* ================= HEADER ================= */

        .topbar {
            min-height: 78px;
            background: linear-gradient(135deg, #063b66, #087ea4);
            color: white;

            padding: 0 35px;

            display: flex;
            align-items: center;
            justify-content: space-between;

            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.10);
        }

        .brand {
            font-family: "Times New Roman", Times, serif;
            font-size: 30px;
            font-weight: bold;
            letter-spacing: 1.5px;
        }

        .topbar a {
            color: white;
            text-decoration: none;

            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;

            padding: 10px 17px;

            border: 1px solid rgba(255,255,255,0.45);
            border-radius: 8px;

            transition: 0.2s;
        }

        .topbar a:hover {
            background: rgba(255,255,255,0.10);
            border-color: white;
        }

        /* ================= MAIN ================= */

        .container {
            width: 90%;
            max-width: 1250px;
            margin: 45px auto;
        }

        /* ================= HEADING ================= */

        .heading {
            margin-bottom: 32px;
        }

        .heading h1 {
            font-family: "Times New Roman", Times, serif;
            font-size: 36px;
            color: #063b66;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .heading p {
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 19px;
            line-height: 1.6;
        }

        /* ================= FORM BOX ================= */

        .form-box {
            background: #ffffff;

            padding: 35px;

            border-radius: 18px;

            box-shadow: 0 10px 35px rgba(0,0,0,0.08);

            border: 1px solid #dce8ee;

            border-top: 4px solid #087ea4;

            margin-bottom: 35px;
        }

        .form-title {
            font-family: "Times New Roman", Times, serif;

            font-size: 27px;

            color: #063b66;

            margin-bottom: 25px;

            font-weight: bold;
        }

        /* ================= FORM GRID ================= */

        .form-grid {
            display: grid;

            grid-template-columns: repeat(3, 1fr);

            gap: 22px;
        }

        .field {
            display: flex;
            flex-direction: column;
        }

        .field.full-width {
            grid-column: span 3;
        }

        .field label {
            font-family: "Times New Roman", Times, serif;

            font-size: 17px;

            font-weight: bold;

            color: #385361;

            margin-bottom: 9px;
        }

        .field input,
        .field textarea {

            width: 100%;

            padding: 14px 15px;

            border: 1px solid #c9dfe6;

            border-radius: 8px;

            font-family: "Times New Roman", Times, serif;

            font-size: 17px;

            color: #1f2937;

            outline: none;

            background: #ffffff;

            transition: 0.2s;
        }

        .field input:hover,
        .field textarea:hover {
            border-color: #8fd5e2;
        }

        .field input:focus,
        .field textarea:focus {

            border-color: #087ea4;

            box-shadow:
                    0 0 0 3px rgba(8,126,164,0.12);
        }

        .field input::placeholder,
        .field textarea::placeholder {

            color: #8999a1;

            font-family: "Times New Roman", Times, serif;
        }

        .field textarea {

            min-height: 105px;

            resize: vertical;

            line-height: 1.5;
        }

        /* ================= INFORMATION ================= */

        .info {

            margin-top: 22px;

            padding: 15px 18px;

            background: #eef8fc;

            border-left: 5px solid #087ea4;

            border-radius: 8px;

            color: #667085;

            font-family: "Times New Roman", Times, serif;

            font-size: 17px;

            line-height: 1.6;
        }

        /* ================= BUTTON ================= */

        .button-area {

            margin-top: 27px;
        }

        .btn {

            background: #087ea4;

            color: white;

            border: none;

            padding: 14px 30px;

            border-radius: 8px;

            font-family: "Times New Roman", Times, serif;

            font-size: 18px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.25s;
        }

        .btn:hover {

            background: #066985;

            transform: translateY(-1px);
        }

        /* ================= TABLE BOX ================= */

        .table-box {

            background: #ffffff;

            border-radius: 18px;

            padding: 35px;

            box-shadow: 0 10px 35px rgba(0,0,0,0.08);

            border: 1px solid #dce8ee;

            border-top: 4px solid #087ea4;
        }

        .table-title {

            font-family: "Times New Roman", Times, serif;

            font-size: 27px;

            color: #063b66;

            margin-bottom: 24px;

            font-weight: bold;
        }

        /* ================= TABLE ================= */

        .table-wrapper {

            width: 100%;

            overflow-x: auto;
        }

        table {

            width: 100%;

            border-collapse: collapse;

            min-width: 950px;
        }

        th {

            background: #eef8fc;

            color: #063b66;

            padding: 16px;

            text-align: left;

            font-family: "Times New Roman", Times, serif;

            font-size: 17px;

            font-weight: bold;

            border-bottom: 2px solid #c9e3eb;
        }

        td {

            padding: 16px;

            border-bottom: 1px solid #e3edf1;

            font-family: "Times New Roman", Times, serif;

            font-size: 17px;

            color: #4b5563;

            vertical-align: top;
        }

        tr:hover td {

            background: #fbfdfe;
        }

        /* ================= EMPTY ================= */

        .empty-message {

            text-align: center;

            padding: 35px;

            color: #718096;

            font-family: "Times New Roman", Times, serif;

            font-size: 18px;
        }

        /* ================= FOOTER ================= */

        .footer {

            margin-top: 45px;

            padding: 23px;

            text-align: center;

            background: #062d4d;

            color: white;

            font-family: "Times New Roman", Times, serif;

            font-size: 16px;
        }

        /* ================= RESPONSIVE ================= */

        @media (max-width: 900px) {

            .form-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .field.full-width {
                grid-column: span 2;
            }

        }

        @media (max-width: 600px) {

            .topbar {

                padding: 18px;

                flex-direction: column;

                align-items: flex-start;

                gap: 15px;
            }

            .brand {
                font-size: 25px;
            }

            .topbar a {
                font-size: 15px;
                padding: 8px 11px;
            }

            .container {
                width: 94%;
                margin: 30px auto;
            }

            .heading h1 {
                font-size: 30px;
            }

            .heading p {
                font-size: 17px;
            }

            .form-box,
            .table-box {
                padding: 24px 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .field.full-width {
                grid-column: span 1;
            }

            .form-title,
            .table-title {
                font-size: 24px;
            }

        }

    </style>

</head>

<body>


<header class="topbar">

    <div class="brand">
        PATIL CLINIC
    </div>

    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
        ← Admin Dashboard
    </a>

</header>


<main class="container">


    <!-- ================= PAGE HEADING ================= -->

    <section class="heading">

        <h1>
            Prescription Management
        </h1>

        <p>
            Create and manage patient prescriptions and treatment details.
        </p>

    </section>


    <!-- ================= CREATE PRESCRIPTION ================= -->

    <section class="form-box">

        <h2 class="form-title">
            Create New Prescription
        </h2>


        <form action="<%= request.getContextPath() %>/prescriptions"
              method="post">


            <div class="form-grid">


                <div class="field">

                    <label for="patientId">
                        Patient ID
                    </label>

                    <input type="number"
                           id="patientId"
                           name="patientId"
                           placeholder="Enter Patient ID"
                           required>

                </div>


                <div class="field">

                    <label for="doctorId">
                        Doctor ID
                    </label>

                    <input type="number"
                           id="doctorId"
                           name="doctorId"
                           placeholder="Enter Doctor ID"
                           required>

                </div>


                <div class="field">

                    <label for="prescriptionDate">
                        Prescription Date
                    </label>

                    <input type="date"
                           id="prescriptionDate"
                           name="prescriptionDate"
                           required>

                </div>


                <div class="field full-width">

                    <label for="diagnosis">
                        Diagnosis
                    </label>

                    <textarea id="diagnosis"
                              name="diagnosis"
                              placeholder="Enter diagnosis details"
                              required></textarea>

                </div>


                <div class="field full-width">

                    <label for="medicines">
                        Medicines
                    </label>

                    <textarea id="medicines"
                              name="medicines"
                              placeholder="Enter prescribed medicines and dosage"
                              required></textarea>

                </div>


                <div class="field full-width">

                    <label for="instructions">
                        Instructions
                    </label>

                    <textarea id="instructions"
                              name="instructions"
                              placeholder="Enter treatment instructions"></textarea>

                </div>


            </div>


            <div class="info">

                Enter valid Patient ID and Doctor ID from the registered records.

            </div>


            <div class="button-area">

                <button type="submit" class="btn">
                    + Create Prescription
                </button>

            </div>


        </form>

    </section>


    <!-- ================= PRESCRIPTION RECORDS ================= -->

    <section class="table-box">

        <h2 class="table-title">
            Prescription Records
        </h2>


        <div class="table-wrapper">


            <table>

                <thead>

                <tr>

                    <th>ID</th>

                    <th>Patient ID</th>

                    <th>Doctor ID</th>

                    <th>Date</th>

                    <th>Diagnosis</th>

                    <th>Medicines</th>

                    <th>Instructions</th>

                </tr>

                </thead>


                <tbody>


                <%
                    List<Prescription> prescriptions =
                            (List<Prescription>) request.getAttribute("prescriptions");

                    if (prescriptions != null && !prescriptions.isEmpty()) {

                        for (Prescription prescription : prescriptions) {
                %>


                <tr>

                    <td>
                        <%= prescription.getPrescriptionId() %>
                    </td>

                    <td>
                        <%= prescription.getPatientId() %>
                    </td>

                    <td>
                        <%= prescription.getDoctorId() %>
                    </td>

                    <td>
                        <%= prescription.getPrescriptionDate() %>
                    </td>

                    <td>
                        <%= prescription.getDiagnosis() %>
                    </td>

                    <td>
                        <%= prescription.getMedicines() %>
                    </td>

                    <td>
                        <%= prescription.getInstructions() %>
                    </td>

                </tr>


                <%
                    }

                } else {
                %>


                <tr>

                    <td colspan="7" class="empty-message">

                        No prescriptions available yet.

                    </td>

                </tr>


                <%
                    }
                %>


                </tbody>

            </table>


        </div>

    </section>


</main>


<footer class="footer">

    © 2026 Patil Clinic | Clinic Management System

</footer>


</body>

</html>