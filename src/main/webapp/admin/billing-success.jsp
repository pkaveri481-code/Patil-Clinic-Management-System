<%@ page import="org.example.model.Billing" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    Billing billing =
            (Billing) request.getAttribute("billing");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Billing Success | Patil Clinic</title>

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

        /* ================= TITLE ================= */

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
            line-height: 1.5;
            word-break: break-word;
        }

        /* ================= TOTAL ================= */

        .total-box {
            border: 2px solid #087ea4;
            background: #eef8fc;
        }

        .total-value {
            color: #087ea4;
            font-family: "Times New Roman", Times, serif;
            font-size: 20px;
            font-weight: bold;
        }

        /* ================= PAYMENT STATUS ================= */

        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            background: #e2f7f3;
            color: #087ea4;
            border: 1px solid #b9e6df;
            font-family: "Times New Roman", Times, serif;
            font-size: 16px;
            font-weight: bold;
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
            border: none;
            cursor: pointer;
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

        /* ================= NOTE ================= */

        .note {
            margin-top: 22px;
            padding: 15px 18px;
            background: #eef8fc;
            border-left: 5px solid #087ea4;
            border-radius: 8px;
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            line-height: 1.6;
            text-align: center;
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

        /* ================= PRINT ================= */

        @media print {

            .buttons,
            .note,
            .topbar-link {
                display: none;
            }

            body {
                background: white;
            }

            .success-box {
                box-shadow: none;
            }

            .footer {
                background: white;
                color: #333;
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
            Billing Management
        </div>

    </div>

    <a href="<%= request.getContextPath() %>/admin/billing.jsp"
       class="topbar-link">

        Back to Billing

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
            Bill Generated Successfully
        </h1>

        <p class="success-message">
            The billing record has been saved successfully
            in the Patil Clinic system.
        </p>


        <!-- DETAILS -->

        <h2 class="details-title">
            Billing Details
        </h2>


        <div class="details-grid">


            <div class="detail-box">

                <span class="detail-label">
                    Bill ID
                </span>

                <span class="detail-value">
                    <%= billing.getBillId() %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Patient ID
                </span>

                <span class="detail-value">
                    <%= billing.getPatientId() %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Bill Date
                </span>

                <span class="detail-value">
                    <%= billing.getBillDate() %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Consultation Fee
                </span>

                <span class="detail-value">
                    ₹ <%= billing.getConsultationFee() %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Medicine Charges
                </span>

                <span class="detail-value">
                    ₹ <%= billing.getMedicineCharges() %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Other Charges
                </span>

                <span class="detail-value">
                    ₹ <%= billing.getOtherCharges() %>
                </span>

            </div>


            <div class="detail-box total-box">

                <span class="detail-label">
                    Total Amount
                </span>

                <span class="detail-value total-value">
                    ₹ <%= billing.getTotalAmount() %>
                </span>

            </div>


            <div class="detail-box">

                <span class="detail-label">
                    Payment Status
                </span>

                <span class="detail-value">

                    <span class="status">
                        <%= billing.getPaymentStatus() %>
                    </span>

                </span>

            </div>


        </div>


        <!-- BUTTONS -->

        <div class="buttons">

            <a class="btn btn-primary"
               href="<%= request.getContextPath() %>/admin/billing.jsp">

                ← Create Another Bill

            </a>


            <a class="btn btn-secondary"
               href="<%= request.getContextPath() %>/admin/dashboard.jsp">

                Back to Dashboard

            </a>

        </div>


        <!-- NOTE -->

        <div class="note">

            The billing record has been successfully added
            to the Patil Clinic management system.

        </div>


    </div>

</main>


<!-- ================= FOOTER ================= -->

<footer class="footer">

    © 2026 Patil Clinic | Dr. Girish R. Patil, B.A.M.S.

</footer>


</body>

</html>