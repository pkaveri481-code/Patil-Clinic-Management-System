<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Appointment" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Appointments | Patil Clinic</title>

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

        /* ================= BOX ================= */

        .form-box,
        .table-box {

            background: #ffffff;

            border-radius: 18px;

            padding: 35px;

            border: 1px solid #dce8ee;

            box-shadow: 0 10px 35px rgba(0,0,0,0.08);

        }

        .form-box {

            margin-bottom: 35px;

            border-top: 4px solid #087ea4;

        }

        .table-box {

            border-top: 4px solid #087ea4;

            overflow-x: auto;

        }

        .form-title,
        .table-title {

            font-family: "Times New Roman", Times, serif;

            font-size: 27px;

            color: #063b66;

            margin-bottom: 25px;

            font-weight: bold;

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

        .field input {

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

        .field input:hover {

            border-color: #8fd5e2;

        }

        .field input:focus {

            border-color: #087ea4;

            box-shadow:
                    0 0 0 3px rgba(8,126,164,0.12);

        }

        .field input::placeholder {

            color: #8999a1;

            font-family: "Times New Roman", Times, serif;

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

        /* ================= TABLE ================= */

        table {

            width: 100%;

            border-collapse: collapse;

            min-width: 900px;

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

        }

        tr:hover td {

            background: #fbfdfe;

        }

        /* ================= STATUS ================= */

        .status {

            display: inline-block;

            padding: 6px 13px;

            border-radius: 20px;

            background: #e2f7f3;

            color: #008f83;

            font-family: "Times New Roman", Times, serif;

            font-size: 15px;

            font-weight: bold;

            border: 1px solid #b9e6df;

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
            Appointment Management
        </h1>

        <p>
            Schedule and manage patient appointments.
        </p>

    </section>


    <!-- ================= APPOINTMENT FORM ================= -->

    <section class="form-box">

        <h2 class="form-title">
            Schedule New Appointment
        </h2>


        <form action="<%= request.getContextPath() %>/appointments"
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
                        Appointment Date
                    </label>

                    <input type="date"
                           name="appointmentDate"
                           required>

                </div>


                <div class="field">

                    <label>
                        Appointment Time
                    </label>

                    <input type="time"
                           name="appointmentTime"
                           required>

                </div>


                <div class="field">

                    <label>
                        Reason / Problem
                    </label>

                    <input type="text"
                           name="reason"
                           placeholder="Enter reason for visit"
                           required>

                </div>


            </div>


            <div class="info">

                Enter a valid Patient ID and Doctor ID from the registered records.
                Appointment status will automatically be set to Scheduled.

            </div>


            <div class="submit-area">

                <button type="submit" class="btn">
                    + Schedule Appointment
                </button>

            </div>


        </form>

    </section>


    <!-- ================= APPOINTMENT LIST ================= -->

    <section class="table-box">

        <h2 class="table-title">
            Scheduled Appointments
        </h2>


        <%
            List<Appointment> appointments =
                    (List<Appointment>) request.getAttribute("appointments");
        %>


        <%
            if (appointments != null && !appointments.isEmpty()) {
        %>


        <table>

            <thead>

            <tr>

                <th>ID</th>

                <th>Patient ID</th>

                <th>Doctor ID</th>

                <th>Date</th>

                <th>Time</th>

                <th>Status</th>

                <th>Reason</th>

            </tr>

            </thead>


            <tbody>


            <%
                for (Appointment appointment : appointments) {
            %>


            <tr>

                <td>
                    <%= appointment.getAppointmentId() %>
                </td>

                <td>
                    <%= appointment.getPatientId() %>
                </td>

                <td>
                    <%= appointment.getDoctorId() %>
                </td>

                <td>
                    <%= appointment.getAppointmentDate() %>
                </td>

                <td>
                    <%= appointment.getAppointmentTime() %>
                </td>

                <td>

                    <span class="status">
                        <%= appointment.getStatus() %>
                    </span>

                </td>

                <td>
                    <%= appointment.getReason() %>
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

            No appointments scheduled yet.

        </div>


        <%
            }
        %>


    </section>


</main>


<footer class="footer">

    © 2026 Patil Clinic | Clinic Management System

</footer>


</body>

</html>