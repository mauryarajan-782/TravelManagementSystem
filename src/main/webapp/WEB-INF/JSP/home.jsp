<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>India Holiday Travels | Explore The World</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            color: #123454;
            background: #f5f9fd;
        }

        /* Login Success Message */

        .login-message {
            background: #dff5e5;
            color: #176337;
            padding: 15px;
            text-align: center;
            font-weight: bold;
        }

        /* Hero Banner */

        .hero-banner {
            position: relative;
            min-height: 510px;
            display: flex;
            align-items: center;
            padding: 70px 6%;
            overflow: hidden;

            background-image:
                linear-gradient(
                    90deg,
                    rgba(239, 248, 255, 0.96) 0%,
                    rgba(239, 248, 255, 0.82) 43%,
                    rgba(239, 248, 255, 0.05) 100%
                ),
                url('https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=2000&q=85');

            background-size: cover;
            background-position: center;
        }

        .hero-content {
            max-width: 760px;
            position: relative;
            z-index: 1;
        }

        .hero-label {
            color: #087eb8;
            font-size: 14px;
            font-weight: bold;
            letter-spacing: 5px;
            margin-bottom: 18px;
        }

        .hero-banner h1 {
            color: #0b2e50;
            font-size: clamp(38px, 5vw, 68px);
            line-height: 1.12;
            margin: 0 0 15px;
            font-weight: 800;
        }

        .hero-banner h1 span {
            color: #079bd1;
        }

        .hero-subtitle {
            font-size: clamp(22px, 3vw, 31px);
            color: #173e65;
            margin: 0 0 22px;
        }

        .hero-description {
            max-width: 610px;
            font-size: 17px;
            line-height: 1.8;
            color: #36536f;
            margin-bottom: 26px;
        }

        /* Hero Buttons */

        .hero-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        .hero-btn {
            display: inline-block;
            padding: 15px 25px;
            border-radius: 30px;
            font-size: 15px;
            font-weight: bold;
            text-decoration: none;
            transition: all 0.25s ease;
        }

        .primary-btn {
            background: #0878bd;
            color: #ffffff;
            border: 2px solid #0878bd;
        }

        .primary-btn:hover {
            background: #0b2e50;
            border-color: #0b2e50;
            transform: translateY(-2px);
        }

        .secondary-btn {
            background: rgba(255, 255, 255, 0.8);
            color: #0b2e50;
            border: 2px solid #0878bd;
        }

        .secondary-btn:hover {
            background: #e2f4ff;
            transform: translateY(-2px);
        }

        /* Benefits Strip */

        .benefits {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            padding: 28px 5%;
            background: #ffffff;
            border-bottom: 1px solid #e4edf5;
        }

        .benefit-item {
            padding: 10px;
            text-align: center;
        }

        .benefit-item h3 {
            color: #0b4773;
            font-size: 16px;
            margin: 0 0 8px;
        }

        .benefit-item p {
            color: #64778a;
            font-size: 13px;
            line-height: 1.5;
            margin: 0;
        }

        /* Popular Destinations */

        .section {
            padding: 65px 5%;
            text-align: center;
        }

        .section-heading {
            font-size: 35px;
            color: #103b60;
            margin: 0 0 12px;
        }

        .section-description {
            color: #64778a;
            font-size: 16px;
            margin: 0 0 35px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 22px;
            max-width: 1250px;
            margin: 0 auto;
        }

        .card {
            background: #ffffff;
            border-radius: 14px;
            overflow: hidden;
            text-align: left;
            box-shadow: 0 5px 22px rgba(18, 52, 84, 0.08);
            border: 1px solid #edf1f5;
            transition: transform 0.25s ease,
                        box-shadow 0.25s ease;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 28px rgba(18, 52, 84, 0.14);
        }

        .destination-image {
            height: 180px;
            background-size: cover;
            background-position: center;
        }

        .manali-image {
            background-image:
                url('https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?auto=format&fit=crop&w=700&q=80');
        }

        .goa-image {
            background-image:
                url('https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&fit=crop&w=700&q=80');
        }

        .jaipur-image {
            background-image:
                url('https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?auto=format&fit=crop&w=700&q=80');
        }

        .dubai-image {
            background-image:
                url('https://images.unsplash.com/photo-1512453979798-5ea266f8880c?auto=format&fit=crop&w=700&q=80');
        }

        .card-content {
            padding: 20px;
        }

        .card h3 {
            color: #123d63;
            font-size: 21px;
            margin: 0 0 10px;
        }

        .card p {
            color: #66798a;
            font-size: 14px;
            line-height: 1.6;
            min-height: 44px;
            margin: 0 0 18px;
        }

        .card-link {
            display: inline-block;
            color: #0878bd;
            font-weight: bold;
            text-decoration: none;
            font-size: 14px;
        }

        .card-link:hover {
            color: #0b2e50;
        }

        /* Company Call To Action */

        .contact-cta {
            background: #0b2e50;
            color: #ffffff;
            text-align: center;
            padding: 45px 20px;
        }

        .contact-cta h2 {
            margin: 0 0 12px;
            font-size: 29px;
        }

        .contact-cta p {
            color: #d5e5f2;
            line-height: 1.7;
        }

        .contact-cta a {
            color: #ffffff;
            text-decoration: none;
            font-weight: bold;
        }

        .contact-cta a:hover {
            color: #7edcff;
        }

        /* Responsive Layout */

        @media screen and (max-width: 950px) {

            .cards {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .benefits {
                grid-template-columns: repeat(2, 1fr);
            }

            .hero-banner {
                min-height: 460px;
                background-position: center;
            }

        }

        @media screen and (max-width: 600px) {

            .hero-banner {
                min-height: 470px;
                padding: 55px 22px;
                background-position: center;
            }

            .hero-description {
                font-size: 15px;
            }

            .hero-btn {
                padding: 13px 18px;
                font-size: 14px;
            }

            .section {
                padding: 45px 20px;
            }

            .section-heading {
                font-size: 28px;
            }

            .cards {
                grid-template-columns: 1fr;
            }

            .benefits {
                grid-template-columns: 1fr 1fr;
                padding: 20px 12px;
                gap: 8px;
            }

            .destination-image {
                height: 200px;
            }

        }

    </style>

</head>

<body>

    <!-- Login Success Message -->

    <%
        String loginSuccess =
            (String) request.getAttribute("loginSuccess");

        if (loginSuccess != null) {
    %>

        <div class="login-message">
            <%= loginSuccess %>
        </div>

    <%
        }
    %>


    <!-- Common Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Hero Banner -->

    <section class="hero-banner">

        <div class="hero-content">

            <div class="hero-label">
                WELCOME TO
            </div>

            <h1>
                India Holiday <span>Travels</span>
            </h1>

            <p class="hero-subtitle">
                Your Trusted Travel Partner
            </p>

            <p class="hero-description">
                Explore beautiful destinations in India and around
                the world. Discover amazing places and plan your
                next memorable holiday with India Holiday Travels.
            </p>

            <div class="hero-buttons">

                <a class="hero-btn primary-btn"
                   href="${pageContext.request.contextPath}/packages">
                    Explore Packages
                </a>

                <a class="hero-btn secondary-btn"
                   href="${pageContext.request.contextPath}/destinations">
                    View Destinations
                </a>

            </div>

        </div>

    </section>


    <!-- Benefits -->

    <section class="benefits">

        <div class="benefit-item">
            <h3>Trusted Service</h3>
            <p>Support for planning your trip.</p>
        </div>

        <div class="benefit-item">
            <h3>Great Destinations</h3>
            <p>Explore exciting holiday places.</p>
        </div>

        <div class="benefit-item">
            <h3>Travel Assistance</h3>
            <p>Help with your travel enquiries.</p>
        </div>

        <div class="benefit-item">
            <h3>Memorable Holidays</h3>
            <p>Create wonderful travel memories.</p>
        </div>

    </section>


    <!-- Popular Destinations -->

    <section class="section">

        <h2 class="section-heading">
            Popular Destinations
        </h2>

        <p class="section-description">
            Discover amazing places and plan your next adventure.
        </p>

        <div class="cards">

            <!-- Manali -->

            <div class="card">

                <div class="destination-image manali-image"></div>

                <div class="card-content">

                    <h3>Manali</h3>

                    <p>
                        Beautiful mountains, fresh air and scenic nature.
                    </p>

                    <a class="card-link"
                       href="${pageContext.request.contextPath}/manali">
                        Explore Manali
                    </a>

                </div>

            </div>


            <!-- Goa -->

            <div class="card">

                <div class="destination-image goa-image"></div>

                <div class="card-content">

                    <h3>Goa</h3>

                    <p>
                        Enjoy tropical beaches and relaxing holidays.
                    </p>

                    <a class="card-link"
                       href="${pageContext.request.contextPath}/goa">
                        Explore Goa
                    </a>

                </div>

            </div>


            <!-- Jaipur -->

            <div class="card">

                <div class="destination-image jaipur-image"></div>

                <div class="card-content">

                    <h3>Jaipur</h3>

                    <p>
                        Discover royal palaces and colourful heritage.
                    </p>

                    <a class="card-link"
                       href="${pageContext.request.contextPath}/jaipur">
                        Explore Jaipur
                    </a>

                </div>

            </div>


            <!-- Dubai -->

            <div class="card">

                <div class="destination-image dubai-image"></div>

                <div class="card-content">

                    <h3>Dubai</h3>

                    <p>
                        Experience impressive skylines and city adventures.
                    </p>

                    <a class="card-link"
                       href="${pageContext.request.contextPath}/dubai">
                        Explore Dubai
                    </a>

                </div>

            </div>

        </div>

    </section>


    <!-- Contact Section -->

    <section class="contact-cta">

        <h2>Ready for Your Next Holiday?</h2>

        <p>
            Contact India Holiday Travels to plan your next trip.
        </p>

        <p>
            Mobile:
            <a href="tel:6307259352">6307259352</a>
            &nbsp; | &nbsp;
            Email:
            <a href="mailto:mauryarajan782@gmail.com">
                mauryarajan782@gmail.com
            </a>
        </p>

    </section>

</body>
</html>