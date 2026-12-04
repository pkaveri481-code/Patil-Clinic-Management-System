<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Patient" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Patients - Patil Clinic</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        /* ================= BODY ================= */

        body {
            font-family: "Times New Roman", Times, serif;
            background: #f4f9fc;
            color: #172b4d;
            font-size: 17px;
            min-height: 100vh;
        }

        /* ================= TOP BAR ================= */

        .topbar {
            min-height: 82px;
            background: linear-gradient(135deg, #063b66, #087ea4);
            color: #ffffff;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 38px;

            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.10);
        }

        .brand {
            font-family: "Times New Roman", Times, serif;
            font-size: 32px;
            font-weight: bold;
            letter-spacing: 1.5px;
        }

        .topbar a {
            display: inline-block;

            text-decoration: none;
            color: #ffffff;

            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;

            padding: 10px 16px;

            border: 1px solid rgba(255, 255, 255, 0.55);
            border-radius: 8px;

            transition: 0.2s;
        }

        .topbar a:hover {
            background: #ffffff;
            color: #087ea4;
        }

        /* ================= CONTAINER ================= */

        .container {
            width: 90%;
            max-width: 1250px;
            margin: 45px auto;
        }

        /* ================= HEADING ================= */

        .heading {
            margin-bottom: 34px;
        }

        .heading h1 {
            font-family: "Times New Roman", Times, serif;
            font-size: 38px;
            font-weight: bold;
            color: #063b66;
            margin-bottom: 10px;
        }

        .heading p {
            font-family: "Times New Roman", Times, serif;
            color: #526773;
            font-size: 19px;
            line-height: 1.6;
        }

        /* ================= FORM BOX ================= */

        .form-box {
            background: #ffffff;

            padding: 35px;

            border-radius: 18px;

            border: 1px solid #dce8ee;
            border-top: 4px solid #087ea4;

            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.08);

            margin-bottom: 35px;
        }

        .form-title {
            font-family: "Times New Roman", Times, serif;
            font-size: 28px;
            font-weight: bold;
            color: #063b66;

            margin-bottom: 25px;
        }

        /* ================= FORM GRID ================= */

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .field {
            display: flex;
            flex-direction: column;
        }

        .field label {
            font-family: "Times New Roman", Times, serif;

            font-size: 17px;
            font-weight: bold;

            color: #385361;

            margin-bottom: 8px;
        }

        .field input,
        .field select {

            width: 100%;

            padding: 13px 14px;

            border: 1px solid #c9dfe6;

            border-radius: 8px;

            background: #ffffff;

            color: #1f2937;

            font-family: "Times New Roman", Times, serif;

            font-size: 16px;

            outline: none;

            transition: 0.2s;
        }

        .field input:hover,
        .field select:hover {
            border-color: #8fd5e2;
        }

        .field input:focus,
        .field select:focus {

            border-color: #087ea4;

            box-shadow:
                    0 0 0 3px rgba(8, 126, 164, 0.12);
        }

        .field input::placeholder {
            color: #8999a1;

            font-family: "Times New Roman", Times, serif;
        }

        /* ================= SUBMIT ================= */

        .submit-area {
            margin-top: 25px;
        }

        .btn {

            background: #087ea4;

            color: #ffffff;

            border: none;

            padding: 13px 24px;

            border-radius: 8px;

            font-family: "Times New Roman", Times, serif;

            font-size: 17px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.2s;
        }

        .btn:hover {
            background: #066985;
        }

        /* ================= TABLE BOX ================= */

        .table-box {

            background: #ffffff;

            border-radius: 18px;

            padding: 35px;

            border: 1px solid #dce8ee;
            border-top: 4px solid #087ea4;

            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.08);

            overflow-x: auto;
        }

        .table-title {

            font-family: "Times New Roman", Times, serif;

            font-size: 28px;

            font-weight: bold;

            color: #063b66;

            margin-bottom: 24px;
        }

        /* ================= TABLE ================= */

        table {

            width: 100%;

            min-width: 950px;

            border-collapse: collapse;
        }

        th {

            background: #eef8fc;

            color: #063b66;

            padding: 15px;

            text-align: left;

            font-family: "Times New Roman", Times, serif;

            font-size: 17px;

            font-weight: bold;

            border-bottom: 2px solid #c9e3eb;
        }

        td {

            padding: 15px;

            border-bottom: 1px solid #e3edf1;

            font-family: "Times New Roman", Times, serif;

            font-size: 16px;

            color: #4b5563;
        }

        tr:hover td {
            background: #fbfdfe;
        }

        /* ================= EMPTY ================= */

        .empty {

            text-align: center;

            padding: 32px;

            color: #718096;

            font-family: "Times New Roman", Times, serif;

            font-size: 17px;
        }

        /* ================= FOOTER ================= */

        .footer {

            margin-top: 50px;

            padding: 23px;

            text-align: center;

            background: #062d4d;

            color: #ffffff;

            font-family: "Times New Roman", Times, serif;

            font-size: 16px;
        }

        /* ================= RESPONSIVE ================= */

        @media (max-width: 900px) {

            .form-grid {
                grid-template-columns: repeat(2, 1fr);
            }

        }

        @media (max-width: 600px) {

            .form-grid {
                grid-template-columns: 1fr;
            }

            .topbar {

                padding: 18px;

                flex-direction: column;

                align-items: flex-start;

                gap: 12px;
            }

            .brand {
                font-size: 27px;
            }

            .topbar a {
                font-size: 15px;
                padding: 8px 12px;
            }

            .container {

                width: 94%;

                margin: 30px auto;
            }

            .heading h1 {
                font-size: 31px;
            }

            .heading p {
                font-size: 17px;
            }

            .form-box,
            .table-box {
                padding: 24px 20px;
            }

            .form-title,
            .table-title {
                font-size: 25px;
            }

        }

    </style>

</head>


<body>


<!-- ================= TOP BAR ================= -->

<header class="topbar">

    <div class="brand">
        PATIL CLINIC
    </div>

    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
        ← Admin Dashboard
    </a>

</header>


<!-- ================= MAIN ================= -->

<main class="container">


    <!-- ================= HEADING ================= -->

    <section class="heading">

        <h1>
            Patient Management
        </h1>

        <p>
            Register and manage patient information.
        </p>

    </section>


    <!-- ================= PATIENT FORM ================= -->

    <section class="form-box">

        <h2 class="form-title">
            Register New Patient
        </h2>


        <form action="<%= request.getContextPath() %>/patients"
              method="post">


            <div class="form-grid">


                <!-- PATIENT NAME -->

                <div class="field">

                    <label>
                        Patient Name
                    </label>

                    <input type="text"
                           name="patientName"
                           placeholder="Enter patient name"
                           required>

                </div>


                <!-- AGE -->

                <div class="field">

                    <label>
                        Age
                    </label>

                    <input type="number"
                           name="age"
                           min="1"
                           max="120"
                           placeholder="Enter age"
                           required>

                </div>


                <!-- GENDER -->

                <div class="field">

                    <label>
                        Gender
                    </label>

                    <select name="gender" required>

                        <option value="">
                            Select Gender
                        </option>

                        <option value="Male">
                            Male
                        </option>

                        <option value="Female">
                            Female
                        </option>

                        <option value="Other">
                            Other
                        </option>

                    </select>

                </div>


                <!-- CONTACT -->

                <div class="field">

                    <label>
                        Contact Number
                    </label>

                    <input type="text"
                           name="contactNumber"
                           maxlength="10"
                           placeholder="Enter contact number"
                           required>

                </div>


                <!-- ADDRESS -->

                <div class="field">

                    <label>
                        Address
                    </label>

                    <input type="text"
                           name="address"
                           placeholder="Enter address"
                           required>

                </div>


                <!-- DISEASE -->

                <div class="field">

                    <label>
                        Disease / Problem
                    </label>

                    <input type="text"
                           name="disease"
                           placeholder="Enter disease or problem"
                           required>

                </div>


            </div>


            <!-- SUBMIT -->

            <div class="submit-area">

                <button type="submit" class="btn">

                    + Register Patient

                </button>

            </div>


        </form>

    </section>


    <!-- ================= PATIENT LIST ================= -->

    <section class="table-box">

        <h2 class="table-title">
            Registered Patients
        </h2>


        <%

            List<Patient> patients =
                    (List<Patient>) request.getAttribute("patients");

        %>


        <%

            if (patients != null && !patients.isEmpty()) {

        %>


        <table>

            <thead>

            <tr>

                <th>
                    ID
                </th>

                <th>
                    Patient Name
                </th>

                <th>
                    Age
                </th>

                <th>
                    Gender
                </th>

                <th>
                    Contact
                </th>

                <th>
                    Address
                </th>

                <th>
                    Disease
                </th>

                <th>
                    Registration Date
                </th>

            </tr>

            </thead>


            <tbody>


            <%

                for (Patient patient : patients) {

            %>


            <tr>

                <td>
                    <%= patient.getPatientId() %>
                </td>

                <td>
                    <%= patient.getPatientName() %>
                </td>

                <td>
                    <%= patient.getAge() %>
                </td>

                <td>
                    <%= patient.getGender() %>
                </td>

                <td>
                    <%= patient.getContactNumber() %>
                </td>

                <td>
                    <%= patient.getAddress() %>
                </td>

                <td>
                    <%= patient.getDisease() %>
                </td>

                <td>
                    <%= patient.getRegistrationDate() %>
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

            No patients registered yet.

        </div>


        <%

            }

        %>


    </section>


</main>


<!-- ================= FOOTER ================= -->

<footer class="footer">

    © 2026 Patil Clinic | Clinic Management System

</footer>


</body>

</html>