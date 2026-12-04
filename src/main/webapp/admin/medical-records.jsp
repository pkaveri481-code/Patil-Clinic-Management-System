<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.MedicalRecord" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Medical Records | Patil Clinic</title>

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

        /* ================= TOP BAR ================= */

        .topbar {
            min-height: 78px;
            background: linear-gradient(135deg, #063b66, #087ea4);
            color: white;

            padding: 0 35px;

            display: flex;
            align-items: center;
            justify-content: space-between;

            box-shadow: 0 4px 15px rgba(0,0,0,0.10);
        }

        .brand {
            font-family: "Times New Roman", Times, serif;
            font-size: 30px;
            font-weight: bold;
            letter-spacing: 1.5px;
        }

        .subtitle {
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            margin-top: 3px;
            opacity: 0.9;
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
            background: rgba(255,255,255,0.12);
            border-color: white;
        }

        /* ================= MAIN ================= */

        .container {
            width: 90%;
            max-width: 1250px;
            margin: 45px auto;
        }

        .heading {
            margin-bottom: 32px;
        }

        .heading h1 {
            font-family: "Times New Roman", Times, serif;
            color: #063b66;
            font-size: 36px;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .heading p {
            font-family: "Times New Roman", Times, serif;
            color: #667085;
            font-size: 19px;
            line-height: 1.6;
        }

        /* ================= BOX ================= */

        .form-box,
        .table-box {
            background: #ffffff;
            border-radius: 18px;
            padding: 35px;

            border: 1px solid #dce8ee;
            border-top: 4px solid #087ea4;

            box-shadow: 0 10px 35px rgba(0,0,0,0.08);
        }

        .form-box {
            margin-bottom: 35px;
        }

        .form-title,
        .table-title {
            font-family: "Times New Roman", Times, serif;
            color: #063b66;
            font-size: 27px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        /* ================= FORM ================= */

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
        }

        .field {
            display: flex;
            flex-direction: column;
        }

        .field label {
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            color: #385361;
            font-weight: bold;
            margin-bottom: 9px;
        }

        .field input,
        .field textarea {
            width: 100%;

            padding: 14px 15px;

            border: 1px solid #c9dfe6;
            border-radius: 8px;

            background: #ffffff;
            color: #1f2937;

            font-family: "Times New Roman", Times, serif;
            font-size: 17px;

            outline: none;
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

        .full-width {
            grid-column: 1 / 4;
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

        .submit-area {
            margin-top: 25px;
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

        /* ================= TABLE ================= */

        .table-box {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1100px;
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

        .empty {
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

            .full-width {
                grid-column: 1 / 3;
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

            .subtitle {
                font-size: 16px;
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

            .full-width {
                grid-column: 1;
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

    <div>

        <div class="brand">
            PATIL CLINIC
        </div>

        <div class="subtitle">
            Medical Record Management
        </div>

    </div>


    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
        Admin Dashboard
    </a>

</header>


<main class="container">


    <section class="heading">

        <h1>
            Medical Record Management
        </h1>

        <p>
            Maintain patient visit history, symptoms, diagnosis and treatment details.
        </p>

    </section>


    <!-- ================= ADD MEDICAL RECORD ================= -->

    <section class="form-box">

        <h2 class="form-title">
            Add Medical Record
        </h2>


        <form action="<%= request.getContextPath() %>/medical-records"
              method="post">


            <div class="form-grid">


                <div class="field">

                    <label>
                        Patient ID
                    </label>

                    <input type="number"
                           name="patientId"
                           min="1"
                           placeholder="Enter patient ID"
                           required>

                </div>


                <div class="field">

                    <label>
                        Doctor ID
                    </label>

                    <input type="number"
                           name="doctorId"
                           min="1"
                           placeholder="Enter doctor ID"
                           required>

                </div>


                <div class="field">

                    <label>
                        Visit Date
                    </label>

                    <input type="date"
                           name="visitDate"
                           required>

                </div>


                <div class="field full-width">

                    <label>
                        Symptoms
                    </label>

                    <textarea name="symptoms"
                              placeholder="Enter patient symptoms"
                              required></textarea>

                </div>


                <div class="field full-width">

                    <label>
                        Diagnosis
                    </label>

                    <textarea name="diagnosis"
                              placeholder="Enter diagnosis"
                              required></textarea>

                </div>


                <div class="field full-width">

                    <label>
                        Treatment
                    </label>

                    <textarea name="treatment"
                              placeholder="Enter treatment details"
                              required></textarea>

                </div>


                <div class="field full-width">

                    <label>
                        Notes
                    </label>

                    <textarea name="notes"
                              placeholder="Enter additional notes"></textarea>

                </div>


            </div>


            <div class="info">

                Enter valid Patient ID and Doctor ID from the registered records.

            </div>


            <div class="submit-area">

                <button type="submit" class="btn">
                    + Add Medical Record
                </button>

            </div>


        </form>

    </section>


    <!-- ================= MEDICAL RECORD LIST ================= -->

    <section class="table-box">

        <h2 class="table-title">
            Medical Records
        </h2>


        <%
            List<MedicalRecord> records =
                    (List<MedicalRecord>) request.getAttribute("medicalRecords");
        %>


        <%
            if (records != null && !records.isEmpty()) {
        %>


        <table>

            <thead>

            <tr>

                <th>ID</th>
                <th>Patient ID</th>
                <th>Doctor ID</th>
                <th>Visit Date</th>
                <th>Symptoms</th>
                <th>Diagnosis</th>
                <th>Treatment</th>
                <th>Notes</th>

            </tr>

            </thead>


            <tbody>


            <%
                for (MedicalRecord record : records) {
            %>


            <tr>

                <td>
                    <%= record.getRecordId() %>
                </td>

                <td>
                    <%= record.getPatientId() %>
                </td>

                <td>
                    <%= record.getDoctorId() %>
                </td>

                <td>
                    <%= record.getVisitDate() %>
                </td>

                <td>
                    <%= record.getSymptoms() %>
                </td>

                <td>
                    <%= record.getDiagnosis() %>
                </td>

                <td>
                    <%= record.getTreatment() %>
                </td>

                <td>
                    <%= record.getNotes() %>
                </td>

            </tr>


            <%
                }
            %>


            </tbody>

        </table>


        <%
        } else {
        %>


        <div class="empty">

            No medical records available yet.

        </div>


        <%
            }
        %>


    </section>


</main>


<footer class="footer">

    Copyright 2026 Patil Clinic | Clinic Management System

</footer>


</body>

</html>