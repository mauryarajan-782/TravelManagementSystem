<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Agra Travel Package</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f7fa;
        }

        .hero {
            background: linear-gradient(135deg, #b45309, #78350f);
            color: white;
            text-align: center;
            padding: 55px 20px;
        }

        .hero h1 {
            font-size: 40px;
            margin: 0 0 12px;
        }

        .container {
            max-width: 850px;
            margin: 40px auto;
            padding: 20px;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 5px 18px rgba(0,0,0,0.12);
        }

        .icon {
            font-size: 65px;
        }

        .card p {
            color: #555;
            line-height: 1.7;
        }

        .features {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 12px;
            margin: 25px 0;
        }

        .feature {
            background: #fff7ed;
            padding: 12px 16px;
            border-radius: 8px;
        }

        .price {
            color: #b45309;
            font-size: 28px;
            font-weight: bold;
            margin: 20px;
        }

        .btn {
            display: inline-block;
            background: #b45309;
            color: white;
            padding: 12px 22px;
            margin: 6px;
            border-radius: 6px;
            text-decoration: none;
        }

        .btn:hover {
            background: #92400e;
        }
    </style>
</head>

<body>

    <%@ include file="navbar.jsp" %>

    <div class="hero">
        <h1>Agra Travel Package</h1>
        <p>Discover the Taj Mahal and the beauty of Mughal history.</p>
    </div>

    <div class="container">
        <div class="card">

            <div class="icon">&#127963;</div>

            <h2>Explore Agra</h2>

            <p>
                Visit the world-famous Taj Mahal, explore Agra Fort
                and enjoy the city's rich history and local cuisine.
            </p>

            <div class="features">
                <div class="feature">Taj Mahal</div>
                <div class="feature">Agra Fort</div>
                <div class="feature">Hotel Stay</div>
                <div class="feature">Sightseeing</div>
            </div>

            <p><strong>2 Days / 1 Night</strong></p>

            <p>Hotel, local travel and sightseeing included.</p>

            <div class="price">₹6,000</div>

            <a href="${pageContext.request.contextPath}/booking?destination=Agra"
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