<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Doctor" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Doctors | Patil Clinic</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* ================= BODY ================= */

        body {
            font-family: "Times New Roman", Times, serif;
            background: #f4f9fc;
            color: #172b4d;
            min-height: 100vh;
            font-size: 17px;
        }

        /* ================= TOP BAR ================= */

        .topbar {
            min-height: 82px;
            background: linear-gradient(135deg, #063b66, #087ea4);
            color: #ffffff;

            padding: 0 38px;

            display: flex;
            align-items: center;
            justify-content: space-between;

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

            color: #ffffff;
            text-decoration: none;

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

        /* ================= MAIN CONTAINER ================= */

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
            color: #063b66;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .heading p {
            color: #526773;
            font-family: "Times New Roman", Times, serif;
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

            color: #063b66;

            margin-bottom: 25px;

            font-weight: bold;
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

        .field input {

            width: 100%;

            padding: 13px 14px;

            border: 1px solid #c9dfe6;

            border-radius: 8px;

            font-family: "Times New Roman", Times, serif;

            font-size: 16px;

            color: #1f2937;

            outline: none;

            background: #ffffff;

            transition: 0.2s;
        }

        .field input:hover {
            border-color: #8fd5e2;
        }

        .field input:focus {

            border-color: #087ea4;

            box-shadow:
                    0 0 0 3px rgba(8, 126, 164, 0.12);
        }

        .field input::placeholder {

            color: #8999a1;

            font-family: "Times New Roman", Times, serif;
        }

        /* ================= BUTTON ================= */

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

            color: #063b66;

            margin-bottom: 24px;

            font-weight: bold;
        }

        /* ================= TABLE ================= */

        table {

            width: 100%;

            border-collapse: collapse;

            min-width: 950px;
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
            Doctor Management
        </h1>

        <p>
            Manage doctor information and professional details.
        </p>

    </section>


    <!-- ================= ADD DOCTOR ================= -->

    <section class="form-box">

        <h2 class="form-title">
            Add New Doctor
        </h2>


        <form action="<%= request.getContextPath() %>/doctors"
              method="post">


            <div class="form-grid">


                <div class="field">

                    <label>
                        Doctor Name
                    </label>

                    <input type="text"
                           name="doctorName"
                           placeholder="Enter doctor name"
                           required>

                </div>


                <div class="field">

                    <label>
                        Qualification
                    </label>

                    <input type="text"
                           name="qualification"
                           placeholder="e.g. B.A.M.S."
                           required>

                </div>


                <div class="field">

                    <label>
                        Specialization
                    </label>

                    <input type="text"
                           name="specialization"
                           placeholder="e.g. General Practice"
                           required>

                </div>


                <div class="field">

                    <label>
                        Registration Number
                    </label>

                    <input type="text"
                           name="registrationNumber"
                           placeholder="Enter registration number"
                           required>

                </div>


                <div class="field">

                    <label>
                        Phone Number
                    </label>

                    <input type="text"
                           name="phoneNumber"
                           maxlength="10"
                           placeholder="Enter phone number"
                           required>

                </div>


                <div class="field">

                    <label>
                        Email
                    </label>

                    <input type="email"
                           name="email"
                           placeholder="Enter email address"
                           required>

                </div>


                <div class="field">

                    <label>
                        Address
                    </label>

                    <input type="text"
                           name="address"
                           placeholder="Enter address"
                           required>

                </div>


            </div>


            <div class="submit-area">

                <button type="submit" class="btn">
                    + Add Doctor
                </button>

            </div>


        </form>

    </section>


    <!-- ================= DOCTOR LIST ================= -->

    <section class="table-box">

        <h2 class="table-title">
            Registered Doctors
        </h2>


        <%
            List<Doctor> doctors =
                    (List<Doctor>) request.getAttribute("doctors");
        %>


        <%
            if (doctors != null && !doctors.isEmpty()) {
        %>


        <table>

            <thead>

            <tr>

                <th>ID</th>

                <th>Doctor Name</th>

                <th>Qualification</th>

                <th>Specialization</th>

                <th>Registration No.</th>

                <th>Phone</th>

                <th>Email</th>

                <th>Address</th>

            </tr>

            </thead>


            <tbody>


            <%
                for (Doctor doctor : doctors) {
            %>


            <tr>

                <td>
                    <%= doctor.getDoctorId() %>
                </td>

                <td>
                    <%= doctor.getDoctorName() %>
                </td>

                <td>
                    <%= doctor.getQualification() %>
                </td>

                <td>
                    <%= doctor.getSpecialization() %>
                </td>

                <td>
                    <%= doctor.getRegistrationNumber() %>
                </td>

                <td>
                    <%= doctor.getPhoneNumber() %>
                </td>

                <td>
                    <%= doctor.getEmail() %>
                </td>

                <td>
                    <%= doctor.getAddress() %>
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

            No doctors registered yet.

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