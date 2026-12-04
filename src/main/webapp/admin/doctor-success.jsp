<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Object doctorIdObj = request.getAttribute("doctorId");
    Object doctorNameObj = request.getAttribute("doctorName");
    Object qualificationObj = request.getAttribute("qualification");
    Object specializationObj = request.getAttribute("specialization");
    Object registrationNumberObj = request.getAttribute("registrationNumber");
    Object phoneNumberObj = request.getAttribute("phoneNumber");
    Object emailObj = request.getAttribute("email");
    Object addressObj = request.getAttribute("address");

    String doctorId = doctorIdObj != null ? String.valueOf(doctorIdObj) : "";
    String doctorName = doctorNameObj != null ? String.valueOf(doctorNameObj) : "";
    String qualification = qualificationObj != null ? String.valueOf(qualificationObj) : "";
    String specialization = specializationObj != null ? String.valueOf(specializationObj) : "";
    String registrationNumber = registrationNumberObj != null ? String.valueOf(registrationNumberObj) : "";
    String phoneNumber = phoneNumberObj != null ? String.valueOf(phoneNumberObj) : "";
    String email = emailObj != null ? String.valueOf(emailObj) : "";
    String address = addressObj != null ? String.valueOf(addressObj) : "";
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Doctor Added | Patil Clinic</title>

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
            background: linear-gradient(135deg, #063b66, #087ea4);
            color: white;
            min-height: 78px;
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
            margin-top: 5px;
            opacity: 0.9;
        }

        .topbar-link {
            text-decoration: none;
            color: white;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;
            padding: 10px 16px;
            border: 1px solid rgba(255,255,255,0.45);
            border-radius: 8px;
        }

        .topbar-link:hover {
            background: rgba(255,255,255,0.10);
        }

        /* ================= CONTAINER ================= */

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 45px auto;
        }

        /* ================= SUCCESS BOX ================= */

        .success-box {
            background: white;
            border-radius: 18px;
            padding: 35px;
            border: 1px solid #dce8ee;
            box-shadow: 0 10px 35px rgba(0,0,0,0.08);
        }

        /* ================= SUCCESS ICON ================= */

        .success-icon {
            width: 72px;
            height: 72px;
            margin: 0 auto 20px;
            border-radius: 50%;
            background: #e2f7f3;
            color: #087ea4;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            font-weight: bold;
        }

        /* ================= HEADINGS ================= */

        .success-title {
            text-align: center;
            color: #063b66;
            font-family: "Times New Roman", Times, serif;
            font-size: 34px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .success-message {
            text-align: center;
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        /* ================= DOCTOR ID ================= */

        .doctor-id {
            margin-top: 22px;
            margin-bottom: 30px;
            padding: 15px 18px;
            background: #eef8fc;
            border-left: 5px solid #087ea4;
            border-radius: 8px;
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            line-height: 1.6;
        }

        .doctor-id strong {
            color: #063b66;
        }

        /* ================= DETAILS ================= */

        .details-title {
            color: #063b66;
            font-family: "Times New Roman", Times, serif;
            font-size: 27px;
            font-weight: bold;
            margin-bottom: 24px;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .detail-box {
            border: 1px solid #c9dfe6;
            border-radius: 8px;
            padding: 16px 18px;
            background: white;
        }

        .detail-box:hover {
            border-color: #8fd5e2;
        }

        .detail-label {
            display: block;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            color: #385361;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .detail-value {
            display: block;
            font-family: "Times New Roman", Times, serif;
            font-size: 18px;
            color: #1f2937;
            font-weight: 600;
            word-break: break-word;
            line-height: 1.5;
        }

        /* ================= BUTTONS ================= */

        .buttons {
            margin-top: 30px;
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .btn {
            text-decoration: none;
            padding: 13px 24px;
            border-radius: 8px;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;
            display: inline-block;
        }

        .btn-primary {
            background: #087ea4;
            color: white;
        }

        .btn-primary:hover {
            background: #066985;
        }

        .btn-secondary {
            background: #063b66;
            color: white;
        }

        .btn-secondary:hover {
            background: #042c4d;
        }

        /* ================= FOOTER ================= */

        .footer {
            margin-top: 45px;
            padding: 23px;
            background: #062d4d;
            color: white;
            text-align: center;
            font-family: "Times New Roman", Times, serif;
            font-size: 16px;
        }

        /* ================= RESPONSIVE ================= */

        @media (max-width: 900px) {

            .details-grid {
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
                font-size: 26px;
            }

            .subtitle {
                font-size: 15px;
            }

            .topbar-link {
                font-size: 15px;
                padding: 8px 11px;
            }

            .container {
                width: 94%;
                margin: 30px auto;
            }

            .success-box {
                padding: 24px 20px;
            }

            .success-title {
                font-size: 29px;
            }

            .success-message {
                font-size: 17px;
            }

            .details-grid {
                grid-template-columns: 1fr;
            }

            .details-title {
                font-size: 24px;
            }

        }

    </style>

</head>

<body>

<!-- ================= TOP BAR ================= -->

<header class="topbar">

    <div>

        <div class="brand">
            PATIL CLINIC
        </div>

        <div class="subtitle">
            Professional Clinic Management System
        </div>

    </div>

    <a href="<%= request.getContextPath() %>/admin/doctors.jsp"
       class="topbar-link">
        Back to Doctors
    </a>

</header>


<!-- ================= MAIN ================= -->

<main class="container">

    <div class="success-box">

        <!-- SUCCESS ICON -->

        <div class="success-icon">
            ✓
        </div>


        <!-- SUCCESS MESSAGE -->

        <h1 class="success-title">
            Doctor Added Successfully
        </h1>

        <p class="success-message">
            The doctor information has been successfully saved
            in the Patil Clinic database.
        </p>


        <!-- DOCTOR ID -->

        <div class="doctor-id">

            <strong>Doctor ID:</strong>

            <%= doctorId %>

        </div>


        <!-- DETAILS -->

        <h2 class="details-title">
            Doctor Registration Details
        </h2>


        <div class="details-grid">


            <div class="detail-box">

                <span class="detail-label">
                    Doctor Name
                </span>

                <span class="detail-value">
                    <%= doctorName %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Qualification
                </span>

                <span class="detail-value">
                    <%= qualification %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Specialization
                </span>

                <span class="detail-value">
                    <%= specialization %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Registration Number
                </span>

                <span class="detail-value">
                    <%= registrationNumber %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Phone Number
                </span>

                <span class="detail-value">
                    <%= phoneNumber %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Email
                </span>

                <span class="detail-value">
                    <%= email %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Address
                </span>

                <span class="detail-value">
                    <%= address %>
                </span>

            </div>


        </div>


        <!-- BUTTONS -->

        <div class="buttons">

            <a class="btn btn-primary"
               href="<%= request.getContextPath() %>/admin/doctors.jsp">

                Back to Doctors

            </a>


            <a class="btn btn-secondary"
               href="<%= request.getContextPath() %>/">

                Back to Patil Clinic

            </a>

        </div>


    </div>

</main>


<!-- ================= FOOTER ================= -->

<footer class="footer">

    © 2026 Patil Clinic | Clinic Management System

</footer>

</body>

</html>