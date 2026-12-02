<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Dubai - Travel Management</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f7fa;
        }

        .hero {
            text-align: center;
            padding: 70px 20px;
            background: linear-gradient(135deg, #7c3aed, #4c1d95);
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
            color: #7c3aed;
            margin: 20px 0;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: #7c3aed;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 5px;
        }

        .btn:hover {
            background: #6d28d9;
        }

    </style>

</head>


<body>

    <!-- Common Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Dubai Hero -->

    <div class="hero">

        <h1>Dubai Travel Package</h1>

        <p>Experience luxury, shopping, adventure and amazing attractions.</p>

    </div>


    <!-- Dubai Details -->

    <div class="container">

        <div class="card">

            <div class="icon">
                🌇
            </div>

            <h2>Explore Dubai</h2>

            <p>
                Experience the modern city of Dubai,
                amazing skyscrapers, luxury shopping,
                desert adventures and beautiful attractions.
            </p>


            <div class="features">

                <div class="feature">
                    🏙️ Burj Khalifa
                </div>

                <div class="feature">
                    🏜️ Desert Safari
                </div>

                <div class="feature">
                    🛍️ Shopping
                </div>

                <div class="feature">
                    🏖️ Beaches
                </div>

            </div>


            <p>
                <strong>5 Days / 4 Nights</strong>
            </p>

            <div class="price">
                ₹35,000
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