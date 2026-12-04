<%@ page import="java.util.List" %>
<%@ page import="org.example.model.Patient" %>
<%@ page import="org.example.model.Doctor" %>
<%@ page import="org.example.model.Appointment" %>
<%@ page import="org.example.model.Prescription" %>
<%@ page import="org.example.model.MedicalRecord" %>
<%@ page import="org.example.model.Medicine" %>
<%@ page import="org.example.model.Billing" %>
<%@ page import="org.example.model.User" %>

<%
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
    List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
    List<Appointment> appointments = (List<Appointment>) request.getAttribute("appointments");
    List<Prescription> prescriptions = (List<Prescription>) request.getAttribute("prescriptions");
    List<MedicalRecord> medicalRecords = (List<MedicalRecord>) request.getAttribute("medicalRecords");
    List<Medicine> medicines = (List<Medicine>) request.getAttribute("medicines");
    List<Billing> bills = (List<Billing>) request.getAttribute("bills");
    List<User> users = (List<User>) request.getAttribute("users");

    if (patients == null) patients = java.util.Collections.emptyList();
    if (doctors == null) doctors = java.util.Collections.emptyList();
    if (appointments == null) appointments = java.util.Collections.emptyList();
    if (prescriptions == null) prescriptions = java.util.Collections.emptyList();
    if (medicalRecords == null) medicalRecords = java.util.Collections.emptyList();
    if (medicines == null) medicines = java.util.Collections.emptyList();
    if (bills == null) bills = java.util.Collections.emptyList();
    if (users == null) users = java.util.Collections.emptyList();
%>

<%!
    public String safe(Object value) {
        if (value == null) return "";
        return String.valueOf(value)
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clinic Reports | PATIL CLINIC</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: "Times New Roman", serif;
            background: #f4f9fc;
            color: #263746;
        }

        /* Clinic header */
        .topbar {
            background: linear-gradient(120deg, #123b50, #087e8b);
            padding: 22px 5%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            flex-wrap: wrap;
        }

        .brand {
            color: #72f0ee;
            font-size: 29px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .tagline {
            color: #ffffff;
            font-size: 15px;
            margin-top: 5px;
        }

        .dashboard-link {
            display: inline-block;
            color: #ffffff;
            border: 1px solid #bce7e8;
            padding: 9px 15px;
            border-radius: 5px;
            text-decoration: none;
        }

        .dashboard-link:hover {
            background: rgba(255,255,255,.12);
        }

        .container {
            width: 94%;
            max-width: 1450px;
            margin: 28px auto;
        }

        .page-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 22px;
        }

        h1 {
            color: #123b50;
            margin: 0 0 6px;
            font-size: 29px;
        }

        .description {
            color: #607481;
            font-size: 16px;
        }

        h2 {
            color: #123b50;
            font-size: 22px;
            margin: 0;
        }

        button {
            font-family: "Times New Roman", serif;
            font-size: 15px;
            border: none;
            border-radius: 5px;
            padding: 10px 15px;
            cursor: pointer;
        }

        .print-button {
            background: #087e8b;
            color: white;
        }

        .print-button:hover {
            background: #066773;
        }

        .full-print-button {
            background: #123b50;
            color: white;
        }

        .full-print-button:hover {
            background: #0b2c3d;
        }

        /* Report cards */
        .report-section {
            background: #ffffff;
            border: 1px solid #c8e6eb;
            border-radius: 9px;
            padding: 20px;
            margin-bottom: 24px;
            box-shadow: 0 3px 10px rgba(18,59,80,.06);
        }

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 15px;
        }

        .record-count {
            color: #087e8b;
            font-size: 14px;
            margin-top: 6px;
        }

        .table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        th, td {
            border: 1px solid #d5e3e8;
            padding: 9px 10px;
            text-align: left;
            vertical-align: top;
            overflow-wrap: anywhere;
        }

        th {
            background: #e8f5f7;
            color: #123b50;
            font-weight: bold;
        }

        tbody tr:nth-child(even) {
            background: #f7fbfc;
        }

        .empty-row {
            text-align: center;
            color: #607481;
            padding: 18px;
        }

        footer {
            text-align: center;
            padding: 20px;
            color: #607481;
            font-size: 14px;
        }

        /* Print layout */
        @page {
            size: landscape;
            margin: 10mm;
        }

        @media print {
            body {
                background: #ffffff !important;
                color: #000000;
                font-size: 10pt;
            }

            .no-print,
            footer {
                display: none !important;
            }

            .topbar {
                background: #ffffff !important;
                border-bottom: 2px solid #123b50;
                padding: 8px 0;
            }

            .brand,
            .tagline {
                color: #000000 !important;
            }

            .container {
                width: 100%;
                max-width: none;
                margin: 10px 0;
            }

            .report-section {
                box-shadow: none;
                border: 1px solid #999999;
                border-radius: 0;
                padding: 10px;
                margin-bottom: 15px;
            }

            th {
                background: #eeeeee !important;
                color: #000000 !important;
            }

            tbody tr:nth-child(even) {
                background: #ffffff !important;
            }

            .table-wrap {
                overflow: visible;
            }

            table {
                font-size: 9pt;
            }

            th, td {
                padding: 5px;
            }

            h1, h2 {
                color: #000000;
            }

            /* Print only the selected report */
            body.printing-one .report-section {
                display: none !important;
            }

            body.printing-one[data-print-target="patients"] #patients-report,
            body.printing-one[data-print-target="doctors"] #doctors-report,
            body.printing-one[data-print-target="appointments"] #appointments-report,
            body.printing-one[data-print-target="prescriptions"] #prescriptions-report,
            body.printing-one[data-print-target="medical-records"] #medical-records-report,
            body.printing-one[data-print-target="medicines"] #medicines-report,
            body.printing-one[data-print-target="billing"] #billing-report,
            body.printing-one[data-print-target="users"] #users-report {
                display: block !important;
            }
        }

        @media screen and (max-width: 700px) {
            .container {
                width: 96%;
            }

            .report-section {
                padding: 12px;
            }

            .brand {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>

<header class="topbar">
    <div>
        <div class="brand">PATIL CLINIC</div>
        <div class="tagline">Ayurvedha for a Healthier Life</div>
    </div>

    <div class="no-print">
        <a class="dashboard-link"
           href="<%= request.getContextPath() %>/admin/dashboard.jsp">
            Dashboard
        </a>
    </div>
</header>

<main class="container">

    <div class="page-heading">
        <div>
            <h1>Clinic Reports</h1>
            <div class="description">
                View and print clinic records
            </div>
        </div>

        <button type="button" class="full-print-button no-print"
                onclick="printFullReport()">
            Print Full Report
        </button>
    </div>

    <!-- 1. Patient Report -->
    <section class="report-section" id="patients-report">
        <div class="section-heading">
            <div>
                <h2>1. Patient Report</h2>
                <div class="record-count">Total Records: <%= patients.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('patients')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th><th>Patient Name</th><th>Age</th><th>Gender</th>
                    <th>Contact</th><th>Address</th><th>Disease</th><th>Registration Date</th>
                </tr>
                </thead>
                <tbody>
                <% if (patients.isEmpty()) { %>
                <tr><td colspan="8" class="empty-row">No patient records available.</td></tr>
                <% } else { for (Patient p : patients) { %>
                <tr>
                    <td><%= p.getPatientId() %></td>
                    <td><%= safe(p.getPatientName()) %></td>
                    <td><%= p.getAge() %></td>
                    <td><%= safe(p.getGender()) %></td>
                    <td><%= safe(p.getContactNumber()) %></td>
                    <td><%= safe(p.getAddress()) %></td>
                    <td><%= safe(p.getDisease()) %></td>
                    <td><%= safe(p.getRegistrationDate()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

    <!-- 2. Doctor Report -->
    <section class="report-section" id="doctors-report">
        <div class="section-heading">
            <div>
                <h2>2. Doctor Report</h2>
                <div class="record-count">Total Records: <%= doctors.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('doctors')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th><th>Doctor Name</th><th>Qualification</th>
                    <th>Specialization</th><th>Registration No.</th><th>Phone</th><th>Email</th>
                </tr>
                </thead>
                <tbody>
                <% if (doctors.isEmpty()) { %>
                <tr><td colspan="7" class="empty-row">No doctor records available.</td></tr>
                <% } else { for (Doctor d : doctors) { %>
                <tr>
                    <td><%= d.getDoctorId() %></td>
                    <td><%= safe(d.getDoctorName()) %></td>
                    <td><%= safe(d.getQualification()) %></td>
                    <td><%= safe(d.getSpecialization()) %></td>
                    <td><%= safe(d.getRegistrationNumber()) %></td>
                    <td><%= safe(d.getPhoneNumber()) %></td>
                    <td><%= safe(d.getEmail()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

    <!-- 3. Appointment Report -->
    <section class="report-section" id="appointments-report">
        <div class="section-heading">
            <div>
                <h2>3. Appointment Report</h2>
                <div class="record-count">Total Records: <%= appointments.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('appointments')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th><th>Patient ID</th><th>Doctor ID</th>
                    <th>Date</th><th>Time</th><th>Status</th><th>Reason</th>
                </tr>
                </thead>
                <tbody>
                <% if (appointments.isEmpty()) { %>
                <tr><td colspan="7" class="empty-row">No appointment records available.</td></tr>
                <% } else { for (Appointment a : appointments) { %>
                <tr>
                    <td><%= a.getAppointmentId() %></td>
                    <td><%= a.getPatientId() %></td>
                    <td><%= a.getDoctorId() %></td>
                    <td><%= safe(a.getAppointmentDate()) %></td>
                    <td><%= safe(a.getAppointmentTime()) %></td>
                    <td><%= safe(a.getStatus()) %></td>
                    <td><%= safe(a.getReason()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

    <!-- 4. Prescription Report -->
    <section class="report-section" id="prescriptions-report">
        <div class="section-heading">
            <div>
                <h2>4. Prescription Report</h2>
                <div class="record-count">Total Records: <%= prescriptions.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('prescriptions')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th><th>Patient ID</th><th>Doctor ID</th><th>Date</th>
                    <th>Diagnosis</th><th>Medicines</th><th>Instructions</th>
                </tr>
                </thead>
                <tbody>
                <% if (prescriptions.isEmpty()) { %>
                <tr><td colspan="7" class="empty-row">No prescription records available.</td></tr>
                <% } else { for (Prescription p : prescriptions) { %>
                <tr>
                    <td><%= p.getPrescriptionId() %></td>
                    <td><%= p.getPatientId() %></td>
                    <td><%= p.getDoctorId() %></td>
                    <td><%= safe(p.getPrescriptionDate()) %></td>
                    <td><%= safe(p.getDiagnosis()) %></td>
                    <td><%= safe(p.getMedicines()) %></td>
                    <td><%= safe(p.getInstructions()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

    <!-- 5. Medical Records Report -->
    <section class="report-section" id="medical-records-report">
        <div class="section-heading">
            <div>
                <h2>5. Medical Records Report</h2>
                <div class="record-count">Total Records: <%= medicalRecords.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('medical-records')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th><th>Patient ID</th><th>Doctor ID</th><th>Visit Date</th>
                    <th>Symptoms</th><th>Diagnosis</th><th>Treatment</th><th>Notes</th>
                </tr>
                </thead>
                <tbody>
                <% if (medicalRecords.isEmpty()) { %>
                <tr><td colspan="8" class="empty-row">No medical records available.</td></tr>
                <% } else { for (MedicalRecord m : medicalRecords) { %>
                <tr>
                    <td><%= m.getRecordId() %></td>
                    <td><%= m.getPatientId() %></td>
                    <td><%= m.getDoctorId() %></td>
                    <td><%= safe(m.getVisitDate()) %></td>
                    <td><%= safe(m.getSymptoms()) %></td>
                    <td><%= safe(m.getDiagnosis()) %></td>
                    <td><%= safe(m.getTreatment()) %></td>
                    <td><%= safe(m.getNotes()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

    <!-- 6. Medicine Report -->
    <section class="report-section" id="medicines-report">
        <div class="section-heading">
            <div>
                <h2>6. Medicine Report</h2>
                <div class="record-count">Total Records: <%= medicines.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('medicines')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>ID</th><th>Medicine Name</th><th>Type</th>
                    <th>Quantity</th><th>Price</th><th>Description</th>
                </tr>
                </thead>
                <tbody>
                <% if (medicines.isEmpty()) { %>
                <tr><td colspan="6" class="empty-row">No medicine records available.</td></tr>
                <% } else { for (Medicine m : medicines) { %>
                <tr>
                    <td><%= m.getMedicineId() %></td>
                    <td><%= safe(m.getMedicineName()) %></td>
                    <td><%= safe(m.getMedicineType()) %></td>
                    <td><%= m.getQuantity() %></td>
                    <td><%= m.getPrice() %></td>
                    <td><%= safe(m.getDescription()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

    <!-- 7. Billing Report -->
    <section class="report-section" id="billing-report">
        <div class="section-heading">
            <div>
                <h2>7. Billing Report</h2>
                <div class="record-count">Total Records: <%= bills.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('billing')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th>Bill ID</th><th>Patient ID</th><th>Bill Date</th>
                    <th>Consultation Fee</th><th>Medicine Charges</th>
                    <th>Other Charges</th><th>Total Amount</th><th>Payment Status</th>
                </tr>
                </thead>
                <tbody>
                <% if (bills.isEmpty()) { %>
                <tr><td colspan="8" class="empty-row">No billing records available.</td></tr>
                <% } else { for (Billing b : bills) { %>
                <tr>
                    <td><%= b.getBillId() %></td>
                    <td><%= b.getPatientId() %></td>
                    <td><%= safe(b.getBillDate()) %></td>
                    <td><%= b.getConsultationFee() %></td>
                    <td><%= b.getMedicineCharges() %></td>
                    <td><%= b.getOtherCharges() %></td>
                    <td><%= b.getTotalAmount() %></td>
                    <td><%= safe(b.getPaymentStatus()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

    <!-- 8. User Report: password is intentionally excluded -->
    <section class="report-section" id="users-report">
        <div class="section-heading">
            <div>
                <h2>8. User Report</h2>
                <div class="record-count">Total Records: <%= users.size() %></div>
            </div>
            <button type="button" class="print-button no-print"
                    onclick="printSection('users')">Print Report</button>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr><th>User ID</th><th>Username</th><th>Role</th></tr>
                </thead>
                <tbody>
                <% if (users.isEmpty()) { %>
                <tr><td colspan="3" class="empty-row">No user records available.</td></tr>
                <% } else { for (User u : users) { %>
                <tr>
                    <td><%= u.getUserId() %></td>
                    <td><%= safe(u.getUsername()) %></td>
                    <td><%= safe(u.getRole()) %></td>
                </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </section>

</main>

<footer>© 2026 Patil Clinic | Clinic Management System</footer>

<script>
    function printSection(name) {
        document.body.setAttribute("data-print-target", name);
        document.body.classList.add("printing-one");
        window.print();
    }

    function printFullReport() {
        document.body.removeAttribute("data-print-target");
        document.body.classList.remove("printing-one");
        window.print();
    }

    window.addEventListener("afterprint", function () {
        document.body.removeAttribute("data-print-target");
        document.body.classList.remove("printing-one");
    });
</script>

</body>
</html>
