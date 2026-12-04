<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="org.example.model.User" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>User Management - Patil Clinic</title>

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

        /* ================= WARNING ================= */

        .warning {
            margin-bottom: 25px;
            padding: 15px 18px;
            background: #eef8fc;
            border-left: 5px solid #087ea4;
            border-radius: 8px;
            color: #667085;
            font-family: "Times New Roman", Times, serif;
            font-size: 17px;
            line-height: 1.6;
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
            min-width: 650px;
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
        }

        tr:hover td {
            background: #fbfdfe;
        }

        .role {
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
            User Management
        </div>

    </div>

    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
        ← Admin Dashboard
    </a>

</header>


<main class="container">

    <section class="heading">

        <h1>User Management</h1>

        <p>
            Manage authorized users and roles for the clinic management system.
        </p>

    </section>


    <div class="warning">
        User accounts contain login information. Use this section only for authorized clinic staff.
    </div>


    <!-- ================= CREATE USER ================= -->

    <section class="form-box">

        <h2 class="form-title">
            Create New User
        </h2>

        <form action="<%= request.getContextPath() %>/users"
              method="post">

            <div class="form-grid">

                <div class="field">

                    <label>Username</label>

                    <input type="text"
                           name="username"
                           placeholder="Enter username"
                           required>

                </div>


                <div class="field">

                    <label>Password</label>

                    <input type="password"
                           name="password"
                           placeholder="Enter password"
                           required>

                </div>


                <div class="field">

                    <label>Role</label>

                    <select name="role" required>

                        <option value="">Select Role</option>
                        <option value="Admin">Admin</option>
                        <option value="Staff">Staff</option>

                    </select>

                </div>

            </div>


            <div class="submit-area">

                <button type="submit" class="btn">
                    + Create User
                </button>

            </div>

        </form>

    </section>


    <!-- ================= USER LIST ================= -->

    <section class="table-box">

        <h2 class="table-title">
            Registered Users
        </h2>


        <%
            List<User> users =
                    (List<User>) request.getAttribute("users");
        %>


        <%
            if (users != null && !users.isEmpty()) {
        %>

        <table>

            <thead>

            <tr>
                <th>User ID</th>
                <th>Username</th>
                <th>Password</th>
                <th>Role</th>
            </tr>

            </thead>


            <tbody>

            <%
                for (User user : users) {
            %>

            <tr>

                <td>
                    <%= user.getUserId() %>
                </td>

                <td>
                    <%= user.getUsername() %>
                </td>

                <td>
                    ********
                </td>

                <td>

                    <span class="role">
                        <%= user.getRole() %>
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
            No users registered yet.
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