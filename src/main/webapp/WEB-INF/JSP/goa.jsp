<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Goa - Travel Management</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f7fa;
        }

        .hero {
            text-align: center;
            padding: 70px 20px;
            background: linear-gradient(135deg, #00bcd4, #006064);
            color: white;
        }

        .hero h1 {
            font-size: 45px;
            margin-bottom: 10px;
        }

        .hero p {
            font-size: 20px;
        }

        .container {
            max-width: 900px;
            margin: 40px auto;
            padding: 20px;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
            text-align: center;
        }

        .icon {
            font-size: 70px;
        }

        .card h2 {
            font-size: 30px;
            margin: 15px 0;
        }

        .card p {
            color: #555;
            line-height: 1.6;
        }

        .features {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 15px;
            margin: 25px 0;
        }

        .feature {
            background: #f1f1f1;
            padding: 15px 20px;
            border-radius: 8px;
        }

        .price {
            font-size: 25px;
            font-weight: bold;
            color: #00a0b0;
            margin: 20px 0;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: #00bcd4;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 5px;
        }

        .btn:hover {
            background: #0097a7;
        }

    </style>

</head>


<body>

    <!-- Common Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Goa Hero -->

    <div class="hero">

        <h1>Goa Travel Package</h1>

        <p>Enjoy beaches, food and unforgettable moments.</p>

    </div>


    <!-- Goa Details -->

    <div class="container">

        <div class="card">

            <div class="icon">
                🏖️
            </div>

            <h2>Explore Goa</h2>

            <p>
                Enjoy the beautiful beaches of Goa,
                delicious food, exciting nightlife
                and peaceful views.
            </p>


            <div class="features">

                <div class="feature">
                    🌊 Beach
                </div>

                <div class="feature">
                    🍴 Food
                </div>

                <div class="feature">
                    🌴 Nature
                </div>

                <div class="feature">
                    🎉 Nightlife
                </div>

            </div>


            <p>
                <strong>4 Days / 3 Nights</strong>
            </p>

            <div class="price">
                ₹12,000
            </div>


            <a href="${pageContext.request.contextPath}/booking"
               class="btn">
                Book Now
            </a>

            <a href="${pageContext.request.contextPath}/destinations"
               class="btn">
                Back to Destinations
            </a>

        </div>

    </div>


</body>

</html>
