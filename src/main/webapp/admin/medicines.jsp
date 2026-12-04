<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Medicine" %>

<%
    List<Medicine> medicines = (List<Medicine>) request.getAttribute("medicines");
%>

<!DOCTYPE html>
<html>
<head>sss
    <meta charset="UTF-8">
    <title>Medicine Management - Patil Clinic</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f9fc;
            color: #172b4d;
            min-height: 100vh;
        }

        /* TOP BAR */
        .topbar {
            background: linear-gradient(135deg, #063b66, #087ea4);
            color: white;
            min-height: 72px;
            padding: 0 35px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 15px rgba(0,0,0,0.10);
        }

        .brand {
            font-size: 25px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .subtitle {
            font-size: 13px;
            margin-top: 4px;
            opacity: 0.9;
        }

        .topbar a {
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            padding: 10px 16px;
            border: 1px solid rgba(255,255,255,0.45);
            border-radius: 8px;
        }

        .topbar a:hover {
            background: rgba(255,255,255,0.12);
        }

        /* MAIN */
        .container {
            width: 90%;
            max-width: 1100px;
            margin: 45px auto;
        }

        h1 {
            color: #063b66;
            font-size: 30px;
            margin: 0 0 8px;
            font-weight: bold;
        }

        .intro {
            color: #667085;
            font-size: 15px;
            line-height: 1.6;
            margin-bottom: 28px;
        }

        /* CARD */
        .box {
            background: white;
            border-radius: 18px;
            padding: 35px;
            border: 1px solid #dce8ee;
            box-shadow: 0 10px 35px rgba(0,0,0,0.08);
            margin-bottom: 30px;
        }

        .form-title,
        .table-title {
            color: #063b66;
            font-size: 21px;
            font-weight: bold;
            margin-bottom: 24px;
        }

        /* FORM */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .field {
            display: flex;
            flex-direction: column;
        }

        .field.full {
            grid-column: 1 / -1;
        }

        label {
            font-size: 13px;
            color: #385361;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input,
        textarea,
        select {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #c9dfe6;
            border-radius: 8px;
            background: white;
            color: #1f2937;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 14px;
            outline: none;
        }

        textarea {
            min-height: 100px;
            resize: vertical;
        }

        input:hover,
        textarea:hover,
        select:hover {
            border-color: #8fd5e2;
        }

        input:focus,
        textarea:focus,
        select:focus {
            border-color: #087ea4;
            box-shadow: 0 0 0 3px rgba(8,126,164,0.12);
        }

        input::placeholder,
        textarea::placeholder {
            color: #8999a1;
        }

        /* INFO */
        .info {
            margin-top: 22px;
            padding: 15px 18px;
            background: #eef8fc;
            border-left: 5px solid #087ea4;
            border-radius: 8px;
            color: #667085;
            font-size: 14px;
            line-height: 1.6;
        }

        /* BUTTON */
        .button-row {
            margin-top: 24px;
        }

        button {
            background: #087ea4;
            color: white;
            border: none;
            padding: 13px 24px;
            border-radius: 8px;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #066985;
        }

        /* RECORDS SECTION */
        .records-box {
            overflow: hidden;
        }

        .records-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 20px;
        }

        .records-header .table-title {
            margin-bottom: 0;
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #dce8ee;
            border-radius: 10px;
        }

        table {
            width: 100%;
            min-width: 850px;
            border-collapse: collapse;
            background: white;
        }

        th {
            background: #eef8fc;
            color: #063b66;
            padding: 15px;
            font-size: 13px;
            font-weight: bold;
            text-align: left;
            border-bottom: 2px solid #c9e3eb;
            white-space: nowrap;
        }

        td {
            padding: 15px;
            font-size: 14px;
            color: #4b5563;
            border-bottom: 1px solid #e3edf1;
            vertical-align: top;
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:hover td {
            background: #fbfdfe;
        }

        .description {
            min-width: 220px;
            max-width: 320px;
            line-height: 1.5;
            white-space: normal;
            word-break: break-word;
        }

        .price {
            font-weight: bold;
            color: #063b66;
            white-space: nowrap;
        }

        .empty {
            text-align: center;
            padding: 30px;
            color: #718096;
            font-size: 15px;
        }

        /* FOOTER */
        footer {
            margin-top: 45px;
            padding: 20px;
            background: #062d4d;
            color: white;
            text-align: center;
            font-size: 13px;
        }

        /* RESPONSIVE */
        @media (max-width: 900px) {

            .form-grid {
                grid-template-columns: repeat(2, 1fr);
            }

        }

        @media (max-width: 600px) {

            .topbar {
                padding: 18px;
            }

            .brand {
                font-size: 21px;
            }

            .topbar a {
                font-size: 13px;
                padding: 8px 11px;
            }

            .container {
                width: 94%;
                margin: 30px auto;
            }

            h1 {
                font-size: 26px;
            }

            .box {
                padding: 24px 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .records-header {
                align-items: flex-start;
                flex-direction: column;
            }

        }

    </style>
</head>

<body>

<!-- TOP BAR -->
<div class="topbar">

    <div>
        <div class="brand">PATIL CLINIC</div>
        <div class="subtitle">Clinic Management System</div>
    </div>

    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
        Back to Dashboard
    </a>

</div>


<!-- MAIN CONTENT -->
<div class="container">

    <h1>Medicine Management</h1>

    <p class="intro">
        Add and manage medicine information used in Patil Clinic.
    </p>


    <!-- ADD MEDICINE FORM -->
    <div class="box">

        <div class="form-title">
            Add Medicine
        </div>

        <form action="<%= request.getContextPath() %>/medicines"
              method="post">

            <div class="form-grid">

                <div class="field">
                    <label>Medicine Name</label>
                    <input type="text"
                           name="medicineName"
                           placeholder="Enter medicine name"
                           required>
                </div>


                <div class="field">
                    <label>Medicine Type</label>
                    <input type="text"
                           name="medicineType"
                           placeholder="e.g. Tablet, Syrup"
                           required>
                </div>


                <div class="field">
                    <label>Quantity</label>
                    <input type="number"
                           name="quantity"
                           placeholder="Enter quantity"
                           min="1"
                           required>
                </div>


                <div class="field">
                    <label>Price</label>
                    <input type="number"
                           name="price"
                           placeholder="Enter price"
                           step="0.01"
                           min="0"
                           required>
                </div>


                <div class="field full">
                    <label>Description</label>

                    <textarea name="description"
                              placeholder="Enter medicine description"></textarea>
                </div>

            </div>


            <div class="info">
                Please enter accurate medicine details before saving the record.
            </div>


            <div class="button-row">
                <button type="submit">
                    Add Medicine
                </button>
            </div>

        </form>

    </div>


    <!-- MEDICINE RECORDS -->
    <div class="box records-box">

        <div class="records-header">

            <div class="table-title">
                Medicine Records
            </div>

        </div>


        <div class="table-wrapper">

            <table>

                <thead>

                <tr>
                    <th>Medicine ID</th>
                    <th>Medicine Name</th>
                    <th>Medicine Type</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Description</th>
                </tr>

                </thead>


                <tbody>

                <%
                    if (medicines != null && !medicines.isEmpty()) {

                        for (Medicine medicine : medicines) {
                %>

                <tr>

                    <td>
                        <%= medicine.getMedicineId() %>
                    </td>

                    <td>
                        <%= medicine.getMedicineName() %>
                    </td>

                    <td>
                        <%= medicine.getMedicineType() %>
                    </td>

                    <td>
                        <%= medicine.getQuantity() %>
                    </td>

                    <td class="price">
                        &#8377; <%= String.format("%.2f", medicine.getPrice()) %>
                    </td>

                    <td class="description">
                        <%= medicine.getDescription() != null
                                ? medicine.getDescription()
                                : "-" %>
                    </td>

                </tr>

                <%
                    }

                } else {
                %>

                <tr>

                    <td colspan="6" class="empty">
                        No medicine records available yet.
                    </td>

                </tr>

                <%
                    }
                %>

                </tbody>

            </table>

        </div>

    </div>

</div>


<!-- FOOTER -->
<footer>
    © 2026 Patil Clinic | Clinic Management System
</footer>

</body>
</html>