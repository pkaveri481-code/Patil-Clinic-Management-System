<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Login - Patil Clinic</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: "Times New Roman", Times, serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #eaf7fb, #f7fbfd);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: #172b4d;
        }

        .login-wrapper {
            width: 100%;
            max-width: 460px;
        }

        /* ================= CLINIC HEADER ================= */

        .clinic-header {
            text-align: center;
            margin-bottom: 24px;
        }

        .clinic-name {
            font-family: "Times New Roman", Times, serif;
            font-size: 34px;
            font-weight: bold;
            color: #087ea4;
            letter-spacing: 2px;
        }

        .clinic-tagline {
            margin-top: 8px;
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
        }

        /* ================= LOGIN CARD ================= */

        .login-card {
            background: white;
            border-radius: 18px;
            padding: 38px;
            box-shadow: 0 12px 35px rgba(20, 70, 90, 0.12);
            border: 1px solid #dce8ee;
            border-top: 5px solid #087ea4;
        }

        .login-title {
            text-align: center;
            color: #063b66;
            font-family: "Times New Roman", Times, serif;
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 9px;
        }

        .login-subtitle {
            text-align: center;
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            line-height: 1.5;
            margin-bottom: 30px;
        }

        /* ================= FORM ================= */

        .field {
            margin-bottom: 21px;
        }

        .field label {
            display: block;
            color: #385361;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .field input {
            width: 100%;
            padding: 14px;
            border: 1px solid #c9dfe6;
            border-radius: 8px;
            background: white;
            color: #1f2937;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            outline: none;
            transition: 0.2s;
        }

        .field input::placeholder {
            color: #8999a1;
            font-family: "Times New Roman", Times, serif;
        }

        .field input:hover {
            border-color: #8fd5e2;
        }

        .field input:focus {
            border-color: #087ea4;
            box-shadow: 0 0 0 3px rgba(8,126,164,0.12);
        }

        /* ================= LOGIN BUTTON ================= */

        .login-btn {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            background: #087ea4;
            color: white;
            font-family: "Times New Roman", Times, serif;
            font-size: 19px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .login-btn:hover {
            background: #066985;
        }

        /* ================= BACK LINK ================= */

        .back-link {
            display: block;
            text-align: center;
            margin-top: 21px;
            color: #087ea4;
            text-decoration: none;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        /* ================= SECURITY NOTE ================= */

        .security-note {
            text-align: center;
            margin-top: 21px;
            padding: 12px;
            background: #eef8fc;
            border-left: 4px solid #087ea4;
            border-radius: 7px;
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 15px;
            line-height: 1.5;
        }

        /* ================= FOOTER ================= */

        .footer {
            text-align: center;
            margin-top: 22px;
            color: #718096;
            font-family: "Times New Roman", Times, serif;
            font-size: 16px;
        }

        /* ================= RESPONSIVE ================= */

        @media (max-width: 500px) {

            .login-card {
                padding: 28px 22px;
            }

            .clinic-name {
                font-size: 28px;
            }

            .clinic-tagline {
                font-size: 16px;
            }

            .login-title {
                font-size: 26px;
            }

        }

    </style>

</head>

<body>

<div class="login-wrapper">

    <div class="clinic-header">

        <div class="clinic-name">
            PATIL CLINIC
        </div>

        <div class="clinic-tagline">
            Ayurvedha for a Healthier Life
        </div>

    </div>


    <div class="login-card">

        <h1 class="login-title">
            Admin Login
        </h1>

        <p class="login-subtitle">
            Authorized clinic staff can access the management system.
        </p>


        <form action="<%= request.getContextPath() %>/login"
              method="post">

            <div class="field">

                <label for="username">
                    Username
                </label>

                <input
                        type="text"
                        id="username"
                        name="username"
                        placeholder="Enter username"
                        required>

            </div>


            <div class="field">

                <label for="password">
                    Password
                </label>

                <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="Enter password"
                        required>

            </div>


            <button type="submit" class="login-btn">
                Login to Admin Panel
            </button>

        </form>


        <a href="<%= request.getContextPath() %>/index.jsp"
           class="back-link">
            ← Back to Patil Clinic
        </a>


        <div class="security-note">
            This area is restricted to authorized clinic staff.
        </div>

    </div>


    <div class="footer">
        © 2026 Patil Clinic | Clinic Management System
    </div>

</div>

</body>

</html>