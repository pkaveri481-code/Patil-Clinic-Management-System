<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Patil Clinic | Dr. Girish R. Patil B.A.M.S.
    </title>

    <style>

        /* =========================================================
           PATIL CLINIC
           CLEAN PROFESSIONAL PUBLIC WEBSITE
           ADMIN DASHBOARD MATCHING THEME
           ========================================================= */

        :root{
            --navy:#123b52;
            --blue:#087ea4;
            --blue-dark:#066985;
            --cyan:#0b9ac2;
            --cyan-light:#eef9fc;
            --blue-light:#f4f8fb;
            --white:#ffffff;

            --text:#263746;
            --muted:#667784;
            --border:#e5edf2;

            --shadow:0 10px 30px rgba(18,59,82,.09);
            --shadow-hover:0 16px 38px rgba(18,59,82,.15);
        }

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        html{
            scroll-behavior:smooth;
        }

        body{
            font-family:"Times New Roman", Times, serif;
            background:#ffffff;
            color:var(--text);
            line-height:1.7;
            font-size:17px;
        }

        a{
            text-decoration:none;
            color:inherit;
        }

        img{
            max-width:100%;
            display:block;
        }

        button,
        input,
        select,
        textarea{
            font-family:inherit;
        }


        /* =========================================================
           NAVBAR
        ========================================================= */

        .navbar{
            position:sticky;
            top:0;
            z-index:1000;
            background:#ffffff;
            border-bottom:1px solid var(--border);
            box-shadow:0 4px 18px rgba(18,59,82,.08);
        }

        .nav-container{
            max-width:1200px;
            margin:auto;
            padding:17px 25px;
            display:flex;
            justify-content:space-between;
            align-items:center;
        }

        .logo{
            font-size:26px;
            font-weight:800;
            color:#123b52;
            letter-spacing:1.2px;
        }

        .logo span{
            display:block;
            font-size:12px;
            color:var(--blue);
            letter-spacing:2px;
            font-weight:700;
        }

        .nav-links{
            display:flex;
            gap:9px;
            list-style:none;
            align-items:center;
        }

        .nav-links a{
            font-size:16px;
            font-weight:600;
            color:var(--navy);
            padding:10px 13px;
            border-radius:8px;
            transition:.25s;
            white-space:nowrap;
        }

        .nav-links a:hover{
            color:var(--blue);
            background:var(--blue-light);
        }

        .nav-button{
            background:var(--blue);
            color:white!important;
            padding:11px 19px!important;
            border-radius:9px!important;
            box-shadow:0 6px 16px rgba(8,126,164,.20);
            font-size:16px!important;
        }

        .nav-button:hover{
            background:var(--blue-dark)!important;
        }


        /* =========================================================
           HERO
        ========================================================= */

        .hero{
            min-height:680px;
            display:flex;
            align-items:center;

            background:
                    linear-gradient(
                            90deg,
                            rgba(18,59,82,.68) 0%,
                            rgba(18,59,82,.35) 38%,
                            rgba(18,59,82,.08) 70%,
                            rgba(255,255,255,0) 100%
                    ),
                    url('images/clinic-building.jpg');

            background-size:cover;
            background-position:center;
        }

        .hero-container{
            max-width:1200px;
            width:100%;
            margin:auto;
            padding:80px 25px;
        }

        .hero-content{
            max-width:700px;
            color:white;
        }

        .hero-small{
            display:inline-block;
            padding:9px 16px;
            border:1px solid rgba(255,255,255,.40);
            border-radius:30px;
            font-size:14px;
            margin-bottom:20px;
            background:rgba(8,126,164,.22);
            color:#eefaff;
            letter-spacing:.3px;
        }

        .hero h1{
            font-family:"Times New Roman", Times, serif;
            font-size:64px;
            line-height:1.05;
            letter-spacing:1.5px;
            font-weight:700;

            /* Clean and clearly visible over the clinic image */
            color:#ffffff;

            margin-bottom:18px;

            text-shadow:
                    0 3px 10px rgba(0,0,0,.45);
        }

        .hero h1 span{
            color:#ffffff;
        }

        .hero-doctor{
            font-size:28px;
            font-weight:600;
            margin-bottom:6px;
        }

        .hero-qualification{
            font-size:18px;
            margin-bottom:15px;
            color:#f1f8fb;
        }

        .tagline{
            font-size:23px;
            font-style:italic;
            color:#d9edf3;
            margin-bottom:28px;
        }

        .hero-buttons{
            display:flex;
            gap:15px;
            flex-wrap:wrap;
        }

        .btn-primary,
        .btn-secondary{
            padding:15px 27px;
            border-radius:8px;
            font-size:16px;
            font-weight:700;
            display:inline-block;
            transition:.25s;
        }

        .btn-primary{
            background:var(--blue);
            color:white;
            box-shadow:0 8px 22px rgba(8,126,164,.24);
        }

        .btn-primary:hover{
            background:var(--blue-dark);
            transform:translateY(-2px);
        }

        .btn-secondary{
            background:white;
            color:var(--blue);
            border:1px solid rgba(255,255,255,.55);
        }

        .btn-secondary:hover{
            background:var(--cyan-light);
            transform:translateY(-2px);
        }


        /* =========================================================
           INFORMATION BAR
        ========================================================= */

        .info-bar{
            background:#087ea4;
            color:white;
            border-bottom:3px solid #123b52;
        }

        .info-container{
            max-width:1150px;
            margin:auto;
            padding:22px 25px;
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:20px;
            text-align:center;
        }

        .info-item strong{
            display:block;
            font-size:16px;
            color:white;
        }

        .info-item span{
            font-size:14px;
            color:#e8f8fc;
        }


        /* =========================================================
           COMMON
        ========================================================= */

        .section{
            padding:85px 25px;
        }

        .container{
            max-width:1150px;
            margin:auto;
        }

        .section-heading{
            text-align:center;
            margin-bottom:50px;
        }

        .small-title{
            color:var(--blue);
            text-transform:uppercase;
            font-size:14px;
            font-weight:800;
            letter-spacing:2px;
            margin-bottom:8px;
        }

        .section-heading h2{
            font-size:40px;
            color:var(--navy);
            margin-bottom:12px;
        }

        .section-heading p{
            max-width:680px;
            margin:auto;
            color:var(--muted);
            font-size:17px;
        }


        /* =========================================================
           ABOUT
        ========================================================= */

        .about{
            background:white;
        }

        .about-grid{
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:60px;
            align-items:center;
        }

        .about-image{
            height:440px;
            border-radius:16px;
            overflow:hidden;
            box-shadow:var(--shadow);
            position:relative;
        }

        .about-image:after{
            content:"";
            position:absolute;
            right:-1px;
            bottom:-1px;
            width:90px;
            height:90px;
            border-right:5px solid var(--cyan);
            border-bottom:5px solid var(--cyan);
            border-radius:0 0 16px 0;
        }

        .about-image img{
            width:100%;
            height:100%;
            object-fit:cover;
        }

        .about-content h2{
            font-size:40px;
            color:var(--navy);
            margin-bottom:20px;
        }

        .about-content p{
            color:var(--muted);
            margin-bottom:18px;
            font-size:17px;
        }

        .check-list{
            list-style:none;
            margin-top:20px;
        }

        .check-list li{
            margin-bottom:12px;
            font-weight:600;
            color:var(--navy);
            display:flex;
            align-items:center;
            font-size:17px;
        }

        .check-list li:before{
            content:"✓";
            color:var(--blue);
            font-weight:bold;
            width:25px;
            height:25px;
            border-radius:50%;
            background:var(--cyan-light);
            display:inline-flex;
            align-items:center;
            justify-content:center;
            margin-right:10px;
        }


        /* =========================================================
           DOCTOR
        ========================================================= */

        .doctor-section{
            background:var(--blue-light);
        }

        .doctor-card{
            max-width:950px;
            margin:auto;
            background:white;
            border-radius:18px;
            padding:35px;
            display:grid;
            grid-template-columns:300px 1fr;
            gap:45px;
            align-items:center;
            box-shadow:var(--shadow);
            border:1px solid var(--border);
        }

        .doctor-photo{
            height:360px;
            border-radius:14px;
            overflow:hidden;
            background:var(--blue-light);
        }

        .doctor-photo img{
            width:100%;
            height:100%;
            object-fit:cover;
        }

        .doctor-info h2{
            color:var(--navy);
            font-size:34px;
            margin-bottom:8px;
        }

        .qualification{
            font-size:19px;
            font-weight:700;
            color:var(--blue);
            margin-bottom:15px;
        }

        .practice{
            display:inline-block;
            background:var(--cyan-light);
            color:var(--blue);
            padding:9px 16px;
            border-radius:7px;
            font-weight:700;
            margin-bottom:20px;
            font-size:16px;
        }

        .doctor-info p{
            color:var(--muted);
            margin-bottom:15px;
            font-size:17px;
        }


        /* =========================================================
           SERVICES
        ========================================================= */

        .services{
            background:white;
        }

        .service-grid{
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:22px;
        }

        .service-card{
            background:#fff;
            padding:30px 25px;
            border:1px solid var(--border);
            border-radius:14px;
            transition:.25s;
            box-shadow:0 5px 18px rgba(18,59,82,.05);
        }

        .service-card:hover{
            transform:translateY(-5px);
            box-shadow:0 10px 30px rgba(18,59,82,.12);
            border-color:rgba(11,154,194,.45);
        }

        .service-icon{
            width:52px;
            height:52px;
            border-radius:14px;
            background:var(--blue-light);
            color:var(--blue);
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:23px;
            margin-bottom:18px;
        }

        .service-card h3{
            color:var(--navy);
            margin-bottom:8px;
            font-size:21px;
        }

        .service-card p{
            color:var(--muted);
            font-size:16px;
        }


        /* =========================================================
           WHY US
        ========================================================= */

        .why-us{
            background:var(--blue-light);
            color:var(--text);
        }

        .why-us .section-heading h2{
            color:var(--navy);
        }

        .why-us .section-heading p{
            color:var(--muted);
        }

        .why-grid{
            display:grid;
            grid-template-columns:repeat(4,1fr);
            gap:25px;
        }

        .why-card{
            text-align:center;
            padding:27px 15px;
            background:white;
            border:1px solid var(--border);
            border-radius:14px;
            transition:.25s;
        }

        .why-card:hover{
            background:var(--cyan-light);
            transform:translateY(-4px);
        }

        .why-card .number{
            font-size:35px;
            margin-bottom:10px;
            color:var(--cyan);
            font-weight:800;
        }

        .why-card h3{
            color:var(--navy);
            margin-bottom:8px;
            font-size:21px;
        }

        .why-card p{
            color:var(--muted);
            font-size:16px;
        }


        /* =========================================================
           APPOINTMENT
           MASTER APPOINTMENT DESIGN - FUNCTIONALITY UNCHANGED
        ========================================================= */

        .appointment{
            background:var(--blue-light);
        }

        .appointment-form-box{
            max-width:900px;
            margin:auto;
            background:white;
            padding:45px;
            border-radius:18px;
            box-shadow:var(--shadow);
            border:1px solid var(--border);
        }

        .form-grid{
            display:grid;
            grid-template-columns:repeat(2,1fr);
            gap:22px;
        }

        .form-group{
            display:flex;
            flex-direction:column;
        }

        .form-group.full-width{
            grid-column:1/-1;
        }

        .form-group label{
            font-size:14px;
            font-weight:700;
            color:var(--navy);
            margin-bottom:8px;
        }

        .form-group input,
        .form-group textarea{
            width:100%;
            padding:13px 15px;
            border:1px solid #d5e2ea;
            border-radius:8px;
            background:#fbfdff;
            color:var(--text);
            font-size:14px;
            outline:none;
            transition:.25s;
        }

        .form-group input:focus,
        .form-group textarea:focus{
            border-color:var(--cyan);
            box-shadow:0 0 0 3px rgba(11,154,194,.14);
            background:white;
        }

        .form-group textarea{
            resize:vertical;
            min-height:120px;
        }

        .appointment-note{
            margin-top:28px;
            padding:20px;
            background:var(--cyan-light);
            border-radius:10px;
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:20px;
        }

        .appointment-note div{
            text-align:center;
        }

        .appointment-note strong{
            display:block;
            color:var(--blue);
            font-size:14px;
            margin-bottom:5px;
        }

        .appointment-note span{
            color:var(--muted);
            font-size:13px;
        }

        .form-submit{
            text-align:center;
            margin-top:30px;
        }

        .appointment-submit-btn{
            border:none;
            background:var(--blue);
            color:white;
            padding:14px 32px;
            border-radius:8px;
            font-size:15px;
            font-weight:700;
            cursor:pointer;
            transition:.25s;
            box-shadow:0 8px 20px rgba(8,126,164,.18);
        }

        .appointment-submit-btn:hover{
            background:var(--blue-dark);
            transform:translateY(-2px);
        }

        .appointment-warning{
            margin-top:20px;
            padding:13px 16px;
            background:#fff8e8;
            border-left:4px solid #d6a33a;
            border-radius:5px;
            color:#6b5a32;
            font-size:13px;
        }


        /* =========================================================
           HEALTH TIPS
        ========================================================= */

        .health-tips{
            background:white;
        }

        .tips-grid{
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:25px;
        }

        .tip-card{
            border:1px solid var(--border);
            border-radius:14px;
            padding:28px;
            background:#fff;
            box-shadow:0 5px 18px rgba(18,59,82,.05);
            transition:.25s;
        }

        .tip-card:hover{
            transform:translateY(-4px);
            box-shadow:var(--shadow);
        }

        .tip-card h3{
            color:var(--navy);
            margin-bottom:10px;
            font-size:21px;
        }

        .tip-card p{
            color:var(--muted);
            font-size:16px;
        }


        /* =========================================================
           CONTACT
        ========================================================= */

        .contact{
            background:var(--blue-light);
        }

        .contact-grid{
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:30px;
        }

        .contact-card{
            background:white;
            padding:35px;
            border-radius:15px;
            border:1px solid var(--border);
            box-shadow:0 5px 18px rgba(18,59,82,.05);
        }

        .contact-card h3{
            color:var(--navy);
            margin-bottom:18px;
            font-size:22px;
        }

        .contact-row{
            margin-bottom:18px;
        }

        .contact-row strong{
            display:block;
            color:var(--navy);
            font-size:16px;
        }

        .contact-row span{
            color:var(--muted);
            font-size:16px;
        }


        /* =========================================================
           FOOTER
        ========================================================= */

        footer{
            background:#123b52;
            color:white;
            padding:50px 25px 20px;
        }

        .footer-grid{
            max-width:1150px;
            margin:auto;
            display:grid;
            grid-template-columns:2fr 1fr 1fr;
            gap:45px;
            padding-bottom:35px;
        }

        .footer-brand h2{
            color:#7dd3ea;
            margin-bottom:10px;
            font-size:27px;
        }

        .footer-brand p{
            color:#d0e0e6;
            max-width:450px;
            font-size:16px;
        }

        .footer-column h3{
            margin-bottom:15px;
            color:#7dd3ea;
            font-size:20px;
        }

        .footer-column a{
            display:block;
            color:#cbdbe1;
            margin-bottom:8px;
            font-size:15px;
            transition:.2s;
        }

        .footer-column a:hover{
            color:#ffffff;
        }

        .footer-bottom{
            max-width:1150px;
            margin:auto;
            padding-top:20px;
            border-top:1px solid rgba(255,255,255,.14);
            text-align:center;
            color:#b7c7cd;
            font-size:14px;
        }


        /* =========================================================
           RESPONSIVE
        ========================================================= */

        @media(max-width:900px){

            .nav-container{
                flex-direction:column;
                gap:12px;
            }

            .nav-links{
                gap:10px;
                flex-wrap:wrap;
                justify-content:center;
            }

            .nav-links a{
                font-size:15px;
            }

            .hero h1{
                font-size:50px;
            }

            .about-grid,
            .doctor-card,
            .contact-grid{
                grid-template-columns:1fr;
            }

            .service-grid,
            .tips-grid{
                grid-template-columns:repeat(2,1fr);
            }

            .why-grid{
                grid-template-columns:repeat(2,1fr);
            }

            .doctor-photo{
                max-width:350px;
                margin:auto;
            }

            .footer-grid{
                grid-template-columns:1fr 1fr;
            }
        }


        @media(max-width:650px){

            .nav-container{
                padding:14px 15px;
            }

            .logo{
                font-size:23px;
            }

            .nav-links{
                gap:6px;
            }

            .nav-links a{
                font-size:14px;
                padding:8px 10px;
            }

            .nav-button{
                font-size:14px!important;
            }

            .hero{
                min-height:600px;
            }

            .hero-container{
                padding:60px 20px;
            }

            .hero h1{
                font-size:44px;
            }

            .hero-doctor{
                font-size:22px;
            }

            .hero-qualification{
                font-size:17px;
            }

            .tagline{
                font-size:19px;
            }

            .hero-buttons{
                gap:10px;
            }

            .btn-primary,
            .btn-secondary{
                padding:13px 20px;
                font-size:15px;
            }

            .info-container{
                grid-template-columns:1fr;
            }

            .service-grid,
            .tips-grid,
            .why-grid{
                grid-template-columns:1fr;
            }

            .form-grid{
                grid-template-columns:1fr;
            }

            .form-group.full-width{
                grid-column:auto;
            }

            .appointment-note{
                grid-template-columns:1fr;
            }

            .appointment-form-box{
                padding:25px 18px;
            }

            .section{
                padding:65px 18px;
            }

            .section-heading h2,
            .about-content h2{
                font-size:32px;
            }

            .section-heading p{
                font-size:16px;
            }

            .doctor-card{
                padding:25px;
            }

            .doctor-info h2{
                font-size:30px;
            }

            .footer-grid{
                grid-template-columns:1fr;
            }
        }

    </style>

</head>


<body>


<!-- ========================================================= -->
<!-- NAVBAR -->
<!-- ========================================================= -->

<nav class="navbar">

    <div class="nav-container">

        <a href="#home" class="logo">

            PATIL CLINIC

            <span>
                GENERAL PRACTICE
            </span>

        </a>


        <ul class="nav-links">

            <li>
                <a href="#home">Home</a>
            </li>

            <li>
                <a href="#about">About</a>
            </li>

            <li>
                <a href="#doctor">Doctor</a>
            </li>

            <li>
                <a href="#services">Services</a>
            </li>

            <li>
                <a href="#appointment">Appointment</a>
            </li>

            <li>
                <a href="#contact">Contact</a>
            </li>

            <li>

                <a href="<%= request.getContextPath() %>/admin/dashboard.jsp"
                   class="nav-button">

                    Admin

                </a>

            </li>

        </ul>

    </div>

</nav>



<!-- ========================================================= -->
<!-- HERO -->
<!-- ========================================================= -->

<section class="hero" id="home">

    <div class="hero-container">

        <div class="hero-content">

            <div class="hero-small">
                PROFESSIONAL HEALTHCARE & GENERAL PRACTICE
            </div>


            <h1>

                PATIL
                <span>CLINIC</span>

            </h1>


            <div class="hero-doctor">

                Dr. Girish R. Patil

            </div>


            <div class="hero-qualification">

                B.A.M.S.
                &nbsp; | &nbsp;
                General Practice

            </div>


            <div class="tagline">

                “Ayurvedha for a Healthier Life”

            </div>


            <div class="hero-buttons">

                <a href="#appointment"
                   class="btn-primary">

                    Book Appointment

                </a>


                <a href="#contact"
                   class="btn-secondary">

                    Clinic Information

                </a>

            </div>

        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- INFORMATION BAR -->
<!-- ========================================================= -->

<section class="info-bar">

    <div class="info-container">


        <div class="info-item">

            <strong>
                Clinic Hours
            </strong>

            <span>
                9:00 AM – 9:00 PM
            </span>

        </div>


        <div class="info-item">

            <strong>
                Practice
            </strong>

            <span>
                General Practice
            </span>

        </div>


        <div class="info-item">

            <strong>
                Location
            </strong>

            <span>
                Umarani, Tal-Jath, Dist-Sangli
            </span>

        </div>


    </div>

</section>



<!-- ========================================================= -->
<!-- ABOUT -->
<!-- ========================================================= -->

<section class="section about"
         id="about">

    <div class="container">


        <div class="section-heading">

            <div class="small-title">
                About Our Clinic
            </div>

            <h2>
                Caring For Your Health
            </h2>

            <p>
                Professional and patient-focused healthcare
                in a comfortable clinic environment.
            </p>

        </div>


        <div class="about-grid">


            <div class="about-image">

                <img src="images/clinic-building.jpg"
                     alt="Patil Clinic">

            </div>


            <div class="about-content">

                <h2>
                    Welcome to Patil Clinic
                </h2>


                <p>
                    Patil Clinic provides general healthcare
                    services with a focus on responsible
                    consultation, patient care and a
                    comfortable clinical environment.
                </p>


                <p>
                    The clinic is located at Umarani,
                    Tal-Jath, Dist-Sangli and provides
                    consultation during regular clinic hours.
                </p>


                <ul class="check-list">

                    <li>
                        General Practice
                    </li>

                    <li>
                        Patient-focused consultation
                    </li>

                    <li>
                        Health guidance and follow-up
                    </li>

                    <li>
                        Comfortable clinic environment
                    </li>

                </ul>

            </div>

        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- DOCTOR -->
<!-- ========================================================= -->

<section class="section doctor-section"
         id="doctor">

    <div class="container">


        <div class="section-heading">

            <div class="small-title">
                Meet Our Doctor
            </div>

            <h2>
                Dr. Girish R. Patil
            </h2>

            <p>
                B.A.M.S. | General Practice
            </p>

        </div>


        <div class="doctor-card">


            <div class="doctor-photo">

                <img src="images/doctor.jpg"
                     alt="Dr. Girish R. Patil">

            </div>


            <div class="doctor-info">

                <h2>
                    Dr. Girish R. Patil
                </h2>


                <div class="qualification">
                    B.A.M.S.
                </div>


                <div class="practice">
                    General Practice
                </div>


                <p>
                    Dedicated to providing thoughtful general
                    healthcare consultation and patient care.
                </p>


                <p>
                    Patients can visit Patil Clinic for
                    consultation and general health-related
                    concerns during clinic hours.
                </p>


                <p>

                    <strong>
                        Clinic Timing:
                    </strong>

                    9:00 AM – 9:00 PM

                </p>

            </div>

        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- SERVICES -->
<!-- ========================================================= -->

<section class="section services"
         id="services">

    <div class="container">


        <div class="section-heading">

            <div class="small-title">
                Our Services
            </div>

            <h2>
                General Healthcare Services
            </h2>

            <p>
                Consultation and care for common health
                concerns and general medical needs.
            </p>

        </div>


        <div class="service-grid">


            <div class="service-card">

                <div class="service-icon">
                    ✚
                </div>

                <h3>
                    General Consultation
                </h3>

                <p>
                    Consultation for common health concerns
                    and general medical needs.
                </p>

            </div>


            <div class="service-card">

                <div class="service-icon">
                    ♥
                </div>

                <h3>
                    Diabetes Care
                </h3>

                <p>
                    Consultation and health guidance related
                    to diabetes management.
                </p>

            </div>


            <div class="service-card">

                <div class="service-icon">
                    ❤
                </div>

                <h3>
                    Blood Pressure
                </h3>

                <p>
                    General consultation and monitoring
                    related to blood pressure concerns.
                </p>

            </div>


            <div class="service-card">

                <div class="service-icon">
                    +
                </div>

                <h3>
                    Fever Care
                </h3>

                <p>
                    Consultation for fever and commonly
                    associated health concerns.
                </p>

            </div>


            <div class="service-card">

                <div class="service-icon">
                    ✦
                </div>

                <h3>
                    Cold & Cough
                </h3>

                <p>
                    General consultation for common cold,
                    cough and related symptoms.
                </p>

            </div>


            <div class="service-card">

                <div class="service-icon">
                    ✓
                </div>

                <h3>
                    Health Guidance
                </h3>

                <p>
                    General health guidance and appropriate
                    follow-up based on consultation.
                </p>

            </div>


        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- WHY PATIL CLINIC -->
<!-- ========================================================= -->

<section class="section why-us">

    <div class="container">


        <div class="section-heading">

            <div class="small-title">

                Why Choose Us

            </div>


            <h2>
                A Clinic You Can Feel Comfortable With
            </h2>


            <p>
                Professional care, a welcoming environment
                and patient-focused consultation.
            </p>

        </div>


        <div class="why-grid">


            <div class="why-card">

                <div class="number">
                    01
                </div>

                <h3>
                    Patient Focus
                </h3>

                <p>
                    Every consultation begins with
                    understanding the patient's concern.
                </p>

            </div>


            <div class="why-card">

                <div class="number">
                    02
                </div>

                <h3>
                    General Practice
                </h3>

                <p>
                    Convenient consultation for common
                    healthcare needs.
                </p>

            </div>


            <div class="why-card">

                <div class="number">
                    03
                </div>

                <h3>
                    Convenient Timing
                </h3>

                <p>
                    Clinic available from 9 AM to 9 PM.
                </p>

            </div>


            <div class="why-card">

                <div class="number">
                    04
                </div>

                <h3>
                    Local Care
                </h3>

                <p>
                    Healthcare service for the local
                    community at Umarani.
                </p>

            </div>


        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- APPOINTMENT -->
<!-- ========================================================= -->

<section class="section appointment"
         id="appointment">

    <div class="container">


        <div class="section-heading">

            <div class="small-title">
                Appointment
            </div>

            <h2>
                Book Your Appointment
            </h2>

            <p>
                Schedule your visit at Patil Clinic.
                Please fill in the details below to request
                an appointment.
            </p>

        </div>


        <div class="appointment-form-box">


            <form action="<%= request.getContextPath() %>/appointments"
                  method="post"
                  target="_blank">

                <div class="form-grid">


                    <div class="form-group">

                        <label for="patientId">
                            Patient ID
                        </label>

                        <input type="number"
                               id="patientId"
                               name="patientId"
                               placeholder="Enter Patient ID"
                               min="1"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="doctorId">
                            Doctor ID
                        </label>

                        <input type="number"
                               id="doctorId"
                               name="doctorId"
                               placeholder="Enter Doctor ID"
                               min="1"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="appointmentDate">
                            Appointment Date
                        </label>

                        <input type="date"
                               id="appointmentDate"
                               name="appointmentDate"
                               required>

                    </div>


                    <div class="form-group">

                        <label for="appointmentTime">
                            Appointment Time
                        </label>

                        <input type="time"
                               id="appointmentTime"
                               name="appointmentTime"
                               min="09:00"
                               max="21:00"
                               required>

                    </div>


                    <div class="form-group full-width">

                        <label for="reason">
                            Reason for Visit
                        </label>

                        <textarea id="reason"
                                  name="reason"
                                  rows="5"
                                  placeholder="Please describe the reason for your visit..."
                                  required></textarea>

                    </div>


                </div>


                <div class="appointment-note">


                    <div>

                        <strong>
                            Clinic Hours
                        </strong>

                        <span>
                            9:00 AM – 9:00 PM
                        </span>

                    </div>


                    <div>

                        <strong>
                            Doctor
                        </strong>

                        <span>
                            Dr. Girish R. Patil, B.A.M.S.
                        </span>

                    </div>


                    <div>

                        <strong>
                            Practice
                        </strong>

                        <span>
                            General Practice
                        </span>

                    </div>


                </div>


                <div class="appointment-warning">

                    <strong>
                        Note:
                    </strong>

                    Please enter a valid Patient ID and Doctor ID
                    already registered in the clinic system.

                </div>


                <div class="form-submit">

                    <button type="submit"
                            class="appointment-submit-btn">

                        Book Appointment

                    </button>

                </div>


            </form>

        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- HEALTH TIPS -->
<!-- ========================================================= -->

<section class="section health-tips">

    <div class="container">


        <div class="section-heading">

            <div class="small-title">
                Health Tips
            </div>

            <h2>
                Simple Everyday Health Habits
            </h2>

            <p>
                General wellness reminders for maintaining
                healthy daily routines.
            </p>

        </div>


        <div class="tips-grid">


            <div class="tip-card">

                <h3>
                    Stay Hydrated
                </h3>

                <p>
                    Drink adequate water throughout the day
                    according to your individual needs.
                </p>

            </div>


            <div class="tip-card">

                <h3>
                    Eat Balanced Meals
                </h3>

                <p>
                    Include a variety of nutritious foods
                    as part of a balanced diet.
                </p>

            </div>


            <div class="tip-card">

                <h3>
                    Regular Checkups
                </h3>

                <p>
                    Regular healthcare consultations can help
                    you discuss ongoing health concerns.
                </p>

            </div>


        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- CONTACT -->
<!-- ========================================================= -->

<section class="section contact"
         id="contact">

    <div class="container">


        <div class="section-heading">

            <div class="small-title">
                Contact & Location
            </div>

            <h2>
                Visit Patil Clinic
            </h2>

            <p>
                We welcome you to visit the clinic during
                regular consultation hours.
            </p>

        </div>


        <div class="contact-grid">


            <div class="contact-card">

                <h3>
                    Clinic Information
                </h3>


                <div class="contact-row">

                    <strong>
                        Clinic Name
                    </strong>

                    <span>
                        PATIL CLINIC
                    </span>

                </div>


                <div class="contact-row">

                    <strong>
                        Doctor
                    </strong>

                    <span>
                        Dr. Girish R. Patil
                    </span>

                </div>


                <div class="contact-row">

                    <strong>
                        Qualification
                    </strong>

                    <span>
                        B.A.M.S.
                    </span>

                </div>


                <div class="contact-row">

                    <strong>
                        Practice
                    </strong>

                    <span>
                        General Practice
                    </span>

                </div>


            </div>


            <div class="contact-card">

                <h3>
                    Location & Timing
                </h3>


                <div class="contact-row">

                    <strong>
                        Address
                    </strong>

                    <span>
                        Umarani, Tal-Jath,
                        Dist-Sangli
                    </span>

                </div>


                <div class="contact-row">

                    <strong>
                        Clinic Hours
                    </strong>

                    <span>
                        9:00 AM – 9:00 PM
                    </span>

                </div>


                <div class="contact-row">

                    <strong>
                        Tagline
                    </strong>

                    <span>
                        Ayurvedha for a Healthier Life
                    </span>

                </div>


            </div>


        </div>

    </div>

</section>



<!-- ========================================================= -->
<!-- FOOTER -->
<!-- ========================================================= -->

<footer>

    <div class="footer-grid">


        <div class="footer-brand">

            <h2>
                PATIL CLINIC
            </h2>


            <p>
                Dr. Girish R. Patil
                <br>
                B.A.M.S. | General Practice
            </p>


            <p style="margin-top:12px;">

                Ayurvedha for a Healthier Life

            </p>

        </div>


        <div class="footer-column">

            <h3>
                Quick Links
            </h3>

            <a href="#home">
                Home
            </a>

            <a href="#about">
                About
            </a>

            <a href="#doctor">
                Doctor
            </a>

            <a href="#services">
                Services
            </a>

            <a href="#appointment">
                Appointment
            </a>

            <a href="#contact">
                Contact
            </a>

        </div>


        <div class="footer-column">

            <h3>
                Clinic
            </h3>

            <a href="#contact">
                Umarani, Tal-Jath
            </a>

            <a href="#contact">
                Dist-Sangli
            </a>

            <a href="#contact">
                9 AM – 9 PM
            </a>

            <a href="<%= request.getContextPath() %>/admin/dashboard.jsp">
                Admin Login
            </a>

        </div>


    </div>


    <div class="footer-bottom">

        © 2026 PATIL CLINIC. All Rights Reserved.

    </div>

</footer>



<!-- ========================================================= -->
<!-- DATE VALIDATION -->
<!-- ========================================================= -->

<script>

    const dateInput =
        document.getElementById("appointmentDate");

    const today =
        new Date().toISOString().split("T")[0];

    dateInput.setAttribute("min", today);


    const appointmentForm =
        document.querySelector("form");


    appointmentForm.addEventListener("submit", function(event) {

        const selectedDate =
            document.getElementById("appointmentDate").value;

        const selectedTime =
            document.getElementById("appointmentTime").value;


        if (selectedDate < today) {

            alert("Please select today or a future date.");

            event.preventDefault();

            return;

        }


        if (selectedTime < "09:00" ||
            selectedTime > "21:00") {

            alert(
                "Appointment time must be between 9:00 AM and 9:00 PM."
            );

            event.preventDefault();

        }

    });

</script>


</body>

</html>