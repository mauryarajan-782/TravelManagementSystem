<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Mumbai - Travel Management</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f7fa;
        }

        .hero {
            text-align: center;
            padding: 70px 20px;
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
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
            color: #2563eb;
            margin: 20px 0;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 5px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

    </style>

</head>


<body>

    <!-- Common Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Mumbai Hero -->

    <div class="hero">

        <h1>Mumbai Travel Package</h1>

        <p>Experience the city of dreams, beaches, food and entertainment.</p>

    </div>


    <!-- Mumbai Details -->

    <div class="container">

        <div class="card">

            <div class="icon">
                🌆
            </div>

            <h2>Explore Mumbai</h2>

            <p>
                Explore the famous Gateway of India,
                Marine Drive, beautiful beaches,
                delicious food and the exciting city life.
            </p>


            <div class="features">

                <div class="feature">
                    🌊 Beaches
                </div>

                <div class="feature">
                    🏛️ Gateway of India
                </div>

                <div class="feature">
                    🍴 Food
                </div>

                <div class="feature">
                    🌃 City Life
                </div>

            </div>


            <p>
                <strong>6 Days / 5 Nights</strong>
            </p>

            <div class="price">
                ₹20,000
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
