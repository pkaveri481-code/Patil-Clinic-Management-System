<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Billing" %>

<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Billing - Patil Clinic</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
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
            margin-top: 3px;
            opacity: 0.9;
        }

        .topbar a {
            color: white;
            text-decoration: none;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            font-weight: bold;
            padding: 10px 16px;
            border: 1px solid rgba(255,255,255,0.45);
            border-radius: 8px;
            transition: 0.2s;
        }

        .topbar a:hover {
            background: rgba(255,255,255,0.12);
        }

        /* ================= CONTAINER ================= */

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 45px auto;
        }

        .heading {
            margin-bottom: 25px;
        }

        .heading h1 {
            font-family: "Times New Roman", Times, serif;
            color: #063b66;
            font-size: 36px;
            margin: 0 0 10px;
            font-weight: bold;
        }

        .heading p {
            font-family: "Times New Roman", Times, serif;
            color: #667085;
            font-size: 19px;
            line-height: 1.6;
            margin: 0;
        }

        /* ================= BOX ================= */

        .form-box,
        .table-box {
            background: white;
            border-radius: 18px;
            padding: 35px;
            border: 1px solid #dce8ee;
            box-shadow: 0 10px 35px rgba(0,0,0,0.08);
        }

        .form-box {
            margin-bottom: 30px;
        }

        .form-title,
        .table-title {
            font-family: "Times New Roman", Times, serif;
            color: #063b66;
            font-size: 26px;
            font-weight: bold;
            margin-bottom: 24px;
        }

        /* ================= FORM ================= */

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
            color: #385361;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .field input,
        .field select {
            padding: 13px 14px;
            border: 1px solid #c9dfe6;
            border-radius: 8px;
            background: white;
            color: #1f2937;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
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
            box-shadow: 0 0 0 3px rgba(8,126,164,0.12);
        }

        .field input::placeholder {
            color: #8999a1;
            font-family: "Times New Roman", Times, serif;
        }

        /* ================= INFO ================= */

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
            margin-top: 22px;
        }

        .btn {
            background: #087ea4;
            color: white;
            border: none;
            padding: 13px 24px;
            border-radius: 8px;
            font-family: "Times New Roman", Times, serif;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .btn:hover {
            background: #066985;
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
            font-size: 17px;
            color: #4b5563;
            vertical-align: middle;
        }

        tr:hover td {
            background: #fbfdfe;
        }

        .amount {
            font-family: "Times New Roman", Times, serif;
            font-weight: bold;
            color: #087ea4;
        }

        .status {
            display: inline-block;
            padding: 6px 11px;
            border-radius: 20px;
            background: #e2f7f3;
            color: #008f83;
            border: 1px solid #b9e6df;
            font-family: "Times New Roman", Times, serif;
            font-size: 15px;
            font-weight: bold;
        }

        .empty {
            text-align: center;
            padding: 30px;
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
                grid-template-columns: 1fr 1fr;
            }

        }

        @media (max-width: 600px) {

            .topbar {
                padding: 18px;
            }

            .brand {
                font-size: 25px;
            }

            .subtitle {
                font-size: 16px;
            }

            .topbar a {
                font-size: 16px;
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
                font-size: 23px;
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
            Billing Management
        </div>

    </div>

    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
        ← Admin Dashboard
    </a>

</header>


<main class="container">

    <section class="heading">

        <h1>Billing Management</h1>

        <p>
            Create and manage patient consultation, medicine and other charges.
        </p>

    </section>


    <!-- ================= BILLING FORM ================= -->

    <section class="form-box">

        <h2 class="form-title">
            Create New Bill
        </h2>

        <form action="<%= request.getContextPath() %>/billing"
              method="post">

            <div class="form-grid">

                <div class="field">

                    <label>Patient ID</label>

                    <input type="number"
                           name="patientId"
                           min="1"
                           placeholder="Enter patient ID"
                           required>

                </div>


                <div class="field">

                    <label>Bill Date</label>

                    <input type="date"
                           name="billDate"
                           required>

                </div>


                <div class="field">

                    <label>Consultation Fee</label>

                    <input type="number"
                           name="consultationFee"
                           min="0"
                           step="0.01"
                           placeholder="Enter consultation fee"
                           required>

                </div>


                <div class="field">

                    <label>Medicine Charges</label>

                    <input type="number"
                           name="medicineCharges"
                           min="0"
                           step="0.01"
                           placeholder="Enter medicine charges"
                           required>

                </div>


                <div class="field">

                    <label>Other Charges</label>

                    <input type="number"
                           name="otherCharges"
                           min="0"
                           step="0.01"
                           placeholder="Enter other charges"
                           required>

                </div>


                <div class="field">

                    <label>Payment Status</label>

                    <select name="paymentStatus" required>

                        <option value="">Select Status</option>
                        <option value="Paid">Paid</option>
                        <option value="Pending">Pending</option>

                    </select>

                </div>

            </div>


            <div class="info">
                Total amount is automatically calculated from consultation,
                medicine and other charges.
            </div>


            <div class="submit-area">

                <button type="submit" class="btn">
                    + Create Bill
                </button>

            </div>

        </form>

    </section>


    <!-- ================= BILLING RECORDS ================= -->

    <section class="table-box">

        <h2 class="table-title">
            Billing Records
        </h2>


        <%
            List<Billing> bills =
                    (List<Billing>) request.getAttribute("bills");
        %>


        <%
            if (bills != null && !bills.isEmpty()) {
        %>

        <table>

            <thead>

            <tr>
                <th>Bill ID</th>
                <th>Patient ID</th>
                <th>Bill Date</th>
                <th>Consultation</th>
                <th>Medicine</th>
                <th>Other</th>
                <th>Total Amount</th>
                <th>Payment Status</th>
            </tr>

            </thead>


            <tbody>

            <%
                for (Billing bill : bills) {
            %>

            <tr>

                <td>
                    <%= bill.getBillId() %>
                </td>

                <td>
                    <%= bill.getPatientId() %>
                </td>

                <td>
                    <%= bill.getBillDate() %>
                </td>

                <td>
                    ₹ <%= String.format("%.2f", bill.getConsultationFee()) %>
                </td>

                <td>
                    ₹ <%= String.format("%.2f", bill.getMedicineCharges()) %>
                </td>

                <td>
                    ₹ <%= String.format("%.2f", bill.getOtherCharges()) %>
                </td>

                <td class="amount">
                    ₹ <%= String.format("%.2f", bill.getTotalAmount()) %>
                </td>

                <td>

                    <span class="status">
                        <%= bill.getPaymentStatus() %>
                    </span>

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
            No billing records available yet.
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