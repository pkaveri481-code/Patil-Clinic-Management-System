<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patil Clinic - Admin Dashboard</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: "Times New Roman", Times, serif;
            background: #f4f9fc;
            color: #172b4d;
            font-size: 17px;
            min-height: 100vh;
        }

        /* TOP BAR */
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

        .admin-area {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .admin-label {
            font-family: "Times New Roman", Times, serif;
            font-size: 19px;
            letter-spacing: 0.4px;
        }

        .logout-btn {
            display: inline-block;
            padding: 9px 18px;
            border: 1px solid rgba(255, 255, 255, 0.7);
            border-radius: 7px;
            color: #ffffff;
            background: transparent;
            text-decoration: none;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;
            transition: 0.2s;
        }

        .logout-btn:hover {
            background: #ffffff;
            color: #087ea4;
        }

        /* MAIN CONTAINER */
        .container {
            width: 90%;
            max-width: 1250px;
            margin: 45px auto;
        }

        /* WELCOME */
        .welcome {
            margin-bottom: 34px;
        }

        .welcome h1 {
            font-family: "Times New Roman", Times, serif;
            font-size: 38px;
            font-weight: bold;
            color: #063b66;
            margin-bottom: 10px;
        }

        .welcome p {
            font-family: "Times New Roman", Times, serif;
            color: #526773;
            font-size: 19px;
            line-height: 1.6;
        }

        /* MODULE CARDS */
        .cards {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 22px;
            margin-bottom: 45px;
        }

        .card {
            background: #ffffff;
            border-radius: 14px;
            padding: 25px;
            border: 1px solid #c9dfe6;
            border-top: 4px solid #087ea4;
            box-shadow: 0 8px 25px rgba(6, 59, 102, 0.08);
            transition: 0.25s;
        }

        .card:hover {
            transform: translateY(-4px);
            border-color: #8fd5e2;
            box-shadow: 0 12px 30px rgba(6, 59, 102, 0.12);
        }

        .card-icon {
            font-size: 32px;
            margin-bottom: 15px;
        }

        .card h3 {
            font-family: "Times New Roman", Times, serif;
            font-size: 25px;
            font-weight: bold;
            color: #063b66;
            margin-bottom: 10px;
        }

        .card p {
            font-family: "Times New Roman", Times, serif;
            color: #526773;
            font-size: 17px;
            line-height: 1.6;
        }

        .card a {
            display: inline-block;
            margin-top: 17px;
            color: #087ea4;
            text-decoration: none;
            font-family: "Times New Roman", Times, serif;
            font-weight: bold;
            font-size: 17px;
        }

        .card a:hover {
            color: #063b66;
            text-decoration: underline;
        }

        /* QUICK ACCESS */
        .section-title {
            font-family: "Times New Roman", Times, serif;
            font-size: 30px;
            font-weight: bold;
            color: #063b66;
            margin-bottom: 20px;
        }

        .quick-links {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .quick-link {
            background: #ffffff;
            border: 1px solid #c9dfe6;
            border-radius: 10px;
            padding: 19px;
            text-decoration: none;
            color: #063b66;
            font-family: "Times New Roman", Times, serif;
            font-weight: bold;
            font-size: 18px;
            box-shadow: 0 5px 15px rgba(6, 59, 102, 0.06);
            transition: 0.2s;
        }

        .quick-link:hover {
            background: #eef8fc;
            color: #087ea4;
            border-color: #8fd5e2;
            transform: translateY(-2px);
        }

        /* FOOTER */
        .footer {
            margin-top: 50px;
            padding: 23px;
            text-align: center;
            background: #062d4d;
            color: #ffffff;
            font-family: "Times New Roman", Times, serif;
            font-size: 16px;
        }

        /* RESPONSIVE */
        @media (max-width: 1000px) {
            .cards,
            .quick-links {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 600px) {
            .cards,
            .quick-links {
                grid-template-columns: 1fr;
            }

            .topbar {
                padding: 18px;
                flex-direction: column;
                align-items: flex-start;
                gap: 12px;
            }

            .admin-area {
                width: 100%;
                justify-content: space-between;
            }

            .brand {
                font-size: 27px;
            }

            .admin-label {
                font-size: 16px;
            }

            .logout-btn {
                font-size: 16px;
                padding: 8px 14px;
            }

            .container {
                width: 94%;
                margin: 30px auto;
            }

            .welcome h1 {
                font-size: 31px;
            }

            .welcome p {
                font-size: 17px;
            }

            .card h3 {
                font-size: 23px;
            }

            .section-title {
                font-size: 26px;
            }
        }
    </style>
</head>

<body>

<!-- TOP BAR -->
<header class="topbar">

    <div class="brand">
        PATIL CLINIC
    </div>

    <div class="admin-area">
        <div class="admin-label">
            Clinic Administration
        </div>

        <a href="<%= request.getContextPath() %>/logout"
           class="logout-btn">
            Logout
        </a>
    </div>

</header>

<!-- MAIN -->
<main class="container">

    <!-- WELCOME -->
    <section class="welcome">
        <h1>Admin Dashboard</h1>
        <p>Welcome to Patil Clinic Management System.</p>
    </section>

    <!-- MODULE CARDS -->
    <section class="cards">

        <!-- PATIENTS -->
        <div class="card">
            <div class="card-icon">👤</div>
            <h3>Patients</h3>
            <p>Manage patient registration and patient information.</p>
            <a href="<%= request.getContextPath() %>/patients">
                Manage Patients →
            </a>
        </div>

        <!-- DOCTORS -->
        <div class="card">
            <div class="card-icon">🩺</div>
            <h3>Doctors</h3>
            <p>Manage doctor information and professional details.</p>
            <a href="<%= request.getContextPath() %>/doctors">
                Manage Doctors →
            </a>
        </div>

        <!-- APPOINTMENTS -->
        <div class="card">
            <div class="card-icon">📅</div>
            <h3>Appointments</h3>
            <p>View and manage clinic appointments.</p>
            <a href="<%= request.getContextPath() %>/appointments">
                Manage Appointments →
            </a>
        </div>

        <!-- MEDICINES -->
        <div class="card">
            <div class="card-icon">💊</div>
            <h3>Medicines</h3>
            <p>Manage medicine records, quantity and pricing.</p>
            <a href="<%= request.getContextPath() %>/medicines">
                Manage Medicines →
            </a>
        </div>

        <!-- PRESCRIPTIONS -->
        <div class="card">
            <div class="card-icon">📋</div>
            <h3>Prescriptions</h3>
            <p>Manage patient prescriptions and medicines.</p>
            <a href="<%= request.getContextPath() %>/prescriptions">
                Manage Prescriptions →
            </a>
        </div>

        <!-- MEDICAL RECORDS -->
        <div class="card">
            <div class="card-icon">🗂️</div>
            <h3>Medical Records</h3>
            <p>View and manage patient medical records.</p>
            <a href="<%= request.getContextPath() %>/medical-records">
                Medical Records →
            </a>
        </div>

        <!-- BILLING -->
        <div class="card">
            <div class="card-icon">💳</div>
            <h3>Billing</h3>
            <p>Manage consultation, medicine and other charges.</p>
            <a href="<%= request.getContextPath() %>/billing">
                Manage Billing →
            </a>
        </div>

        <!-- USERS -->
        <div class="card">
            <div class="card-icon">🔐</div>
            <h3>Users</h3>
            <p>Manage clinic system users and access.</p>
            <a href="<%= request.getContextPath() %>/users">
                Manage Users →
            </a>
        </div>

        <!-- NEW: CLINIC REPORTS -->
        <div class="card">
            <div class="card-icon">📊</div>
            <h3>Clinic Reports</h3>
            <p>View and print patient, doctor, appointment, prescription, medical, medicine, billing and user reports.</p>
            <a href="<%= request.getContextPath() %>/reports">
                View Reports →
            </a>
        </div>

    </section>

    <!-- QUICK ACCESS -->
    <h2 class="section-title">Quick Access</h2>

    <section class="quick-links">

        <a class="quick-link"
           href="<%= request.getContextPath() %>/patients">
            Patient Management
        </a>

        <a class="quick-link"
           href="<%= request.getContextPath() %>/doctors">
            Doctor Management
        </a>

        <a class="quick-link"
           href="<%= request.getContextPath() %>/appointments">
            Appointment Management
        </a>

        <a class="quick-link"
           href="<%= request.getContextPath() %>/billing">
            Billing Management
        </a>

        <!-- NEW: REPORTS QUICK ACCESS -->
        <a class="quick-link"
           href="<%= request.getContextPath() %>/reports">
            📊 Clinic Reports
        </a>

    </section>

</main>

<!-- FOOTER -->
<footer class="footer">
    © 2026 Patil Clinic | Clinic Management System
</footer>

</body>
</html>
