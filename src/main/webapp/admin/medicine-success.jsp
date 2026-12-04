<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="org.example.model.Medicine" %>

<%
    Medicine medicine = (Medicine) request.getAttribute("medicine");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Medicine Added - Patil Clinic</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Times New Roman", Times, serif;
            background: #f4f9fc;
            color: #172b4d;
            font-size: 17px;
        }

        /* ================= HEADER ================= */

        .header {
            min-height: 78px;
            background: linear-gradient(135deg, #063b66, #087ea4);
            color: white;
            padding: 0 35px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 15px rgba(0,0,0,0.10);
        }

        .header-brand h1 {
            margin: 0;
            font-size: 30px;
            letter-spacing: 1px;
            font-weight: bold;
        }

        .header-brand p {
            margin: 4px 0 0;
            font-size: 17px;
            opacity: 0.95;
        }

        .header-link {
            color: white;
            text-decoration: none;
            font-size: 17px;
            font-weight: bold;
            padding: 10px 16px;
            border: 1px solid rgba(255,255,255,0.45);
            border-radius: 8px;
        }

        .header-link:hover {
            background: rgba(255,255,255,0.12);
        }

        /* ================= CONTAINER ================= */

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 45px auto;
        }

        /* ================= SUCCESS CARD ================= */

        .success-card {
            background: white;
            border-radius: 18px;
            padding: 35px;
            border: 1px solid #dce8ee;
            box-shadow: 0 10px 35px rgba(0,0,0,0.08);
        }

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

        .success-title {
            text-align: center;
            color: #063b66;
            font-size: 34px;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .success-message {
            text-align: center;
            color: #667085;
            font-size: 18px;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        /* ================= DETAILS ================= */

        .details {
            border: 1px solid #c9dfe6;
            border-radius: 12px;
            overflow: hidden;
        }

        .row {
            display: grid;
            grid-template-columns: 35% 65%;
            border-bottom: 1px solid #dcebef;
        }

        .row:last-child {
            border-bottom: none;
        }

        .label {
            background: #eef8fc;
            padding: 15px 18px;
            font-weight: bold;
            color: #063b66;
            font-size: 17px;
        }

        .value {
            padding: 15px 18px;
            font-size: 18px;
            color: #263746;
            word-break: break-word;
        }

        /* ================= BUTTONS ================= */

        .buttons {
            text-align: center;
            margin-top: 30px;
        }

        .btn {
            display: inline-block;
            text-decoration: none;
            padding: 13px 24px;
            margin: 5px;
            border-radius: 8px;
            font-size: 17px;
            font-weight: bold;
            font-family: "Times New Roman", Times, serif;
        }

        .primary {
            background: #087ea4;
            color: white;
        }

        .primary:hover {
            background: #066985;
        }

        .secondary {
            background: white;
            color: #063b66;
            border: 1px solid #063b66;
        }

        .secondary:hover {
            background: #063b66;
            color: white;
        }

        /* ================= FOOTER ================= */

        .footer {
            margin-top: 45px;
            background: #062d4d;
            color: white;
            text-align: center;
            padding: 20px;
            font-size: 16px;
        }

        /* ================= RESPONSIVE ================= */

        @media (max-width: 650px) {

            .header {
                padding: 18px;
                min-height: auto;
                gap: 15px;
                flex-direction: column;
                text-align: center;
            }

            .header-brand h1 {
                font-size: 25px;
            }

            .header-brand p {
                font-size: 16px;
            }

            .container {
                width: 94%;
                margin: 30px auto;
            }

            .success-card {
                padding: 24px 20px;
            }

            .success-title {
                font-size: 27px;
            }

            .row {
                grid-template-columns: 1fr;
            }

            .label {
                border-bottom: 1px solid #dcebef;
            }

            .value {
                font-size: 17px;
            }
        }

        /* ================= PRINT ================= */

        @media print {

            .header-link,
            .buttons,
            .footer {
                display: none;
            }

            body {
                background: white;
            }

            .success-card {
                box-shadow: none;
                border: 1px solid #ccc;
            }
        }
    </style>
</head>

<body>

<div class="header">

    <div class="header-brand">
        <h1>PATIL CLINIC</h1>
        <p>Medicine Management</p>
    </div>

    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp"
       class="header-link">
        Dashboard
    </a>

</div>

<div class="container">

    <div class="success-card">

        <div class="success-icon">
            ✓
        </div>

        <div class="success-title">
            Medicine Added Successfully
        </div>

        <div class="success-message">
            The medicine record has been successfully saved.
        </div>

        <% if (medicine != null) { %>

        <div class="details">

            <div class="row">
                <div class="label">Medicine ID</div>
                <div class="value">
                    <%= medicine.getMedicineId() %>
                </div>
            </div>

            <div class="row">
                <div class="label">Medicine Name</div>
                <div class="value">
                    <%= medicine.getMedicineName() %>
                </div>
            </div>

            <div class="row">
                <div class="label">Medicine Type</div>
                <div class="value">
                    <%= medicine.getMedicineType() %>
                </div>
            </div>

            <div class="row">
                <div class="label">Quantity</div>
                <div class="value">
                    <%= medicine.getQuantity() %>
                </div>
            </div>

            <div class="row">
                <div class="label">Price</div>
                <div class="value">
                    &#8377; <%= medicine.getPrice() %>
                </div>
            </div>

            <div class="row">
                <div class="label">Description</div>
                <div class="value">
                    <%= medicine.getDescription() != null
                            ? medicine.getDescription()
                            : "-" %>
                </div>
            </div>

        </div>

        <% } %>

        <div class="buttons">

            <a href="<%= request.getContextPath() %>/medicines"
               class="btn primary">
                ← Medicine Records
            </a>

            <a href="<%= request.getContextPath() %>/admin/dashboard.jsp"
               class="btn secondary">
                Dashboard
            </a>

        </div>

    </div>

</div>

<div class="footer">
    © 2026 Patil Clinic | Clinic Management System
</div>

</body>
</html>