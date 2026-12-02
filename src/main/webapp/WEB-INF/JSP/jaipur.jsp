<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Jaipur - Travel Management</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f7fa;
        }

        .hero {
            text-align: center;
            padding: 70px 20px;
            background: linear-gradient(135deg, #d97706, #7c2d12);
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
            color: #c2410c;
            margin: 20px 0;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: #d97706;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 5px;
        }

        .btn:hover {
            background: #b45309;
        }

    </style>

</head>


<body>

    <!-- Common Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Jaipur Hero -->

    <div class="hero">

        <h1>Jaipur Travel Package</h1>

        <p>Explore the royal heritage and colorful culture of Jaipur.</p>

    </div>


    <!-- Jaipur Details -->

    <div class="container">

        <div class="card">

            <div class="icon">
                🏰
            </div>

            <h2>Explore Jaipur</h2>

            <p>
                Discover beautiful forts, royal palaces,
                traditional food and the rich culture
                of the Pink City.
            </p>


            <div class="features">

                <div class="feature">
                    🏰 Forts
                </div>

                <div class="feature">
                    👑 Palaces
                </div>

                <div class="feature">
                    🍛 Food
                </div>

                <div class="feature">
                    📸 Sightseeing
                </div>

            </div>


            <p>
                <strong>3 Days / 2 Nights</strong>
            </p>

            <div class="price">
                ₹8,000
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
```
