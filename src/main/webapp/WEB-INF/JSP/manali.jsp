<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

    <title>Manali Travel Package</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        /* Navbar */

        .navbar {
            background-color: #222;
            padding: 18px 40px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-right: 25px;
            font-size: 16px;
        }

        .navbar a:hover {
            color: #00bcd4;
        }

        /* Main Container */

        .container {
            width: 80%;
            margin: 40px auto;
        }

        /* Package Card */

        .package {
            background-color: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 3px 12px #ccc;
        }

        .package h1 {
            text-align: center;
            font-size: 35px;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            font-size: 18px;
        }

        /* Details */

        .details {
            display: flex;
            justify-content: space-around;
            margin: 30px 0;
            padding: 20px;
            background-color: #f1f1f1;
            border-radius: 8px;
        }

        .detail {
            text-align: center;
        }

        .detail h3 {
            margin-bottom: 5px;
        }

        /* Description */

        .description {
            margin-top: 30px;
        }

        .description h2 {
            color: #333;
        }

        /* Price */

        .price {
            text-align: center;
            margin-top: 30px;
        }

        .price h2 {
            font-size: 28px;
        }

        /* Button */

        .btn {
            display: inline-block;
            padding: 13px 30px;
            background-color: #00bcd4;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 17px;
        }

        .btn:hover {
            background-color: #0097a7;
        }

    </style>

</head>

<body>


    <!-- Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Main Content -->

    <div class="container">

        <div class="package">

            <h1>🏔️ Manali Travel Package</h1>

            <p class="subtitle">
                5 Days / 4 Nights
            </p>


            <!-- Package Details -->

            <div class="details">

                <div class="detail">

                    <h3>Duration</h3>

                    <p>5 Days / 4 Nights</p>

                </div>


                <div class="detail">

                    <h3>Hotel</h3>

                    <p>Included</p>

                </div>


                <div class="detail">

                    <h3>Travel</h3>

                    <p>Included</p>

                </div>


                <div class="detail">

                    <h3>Sightseeing</h3>

                    <p>Included</p>

                </div>

            </div>


            <!-- Description -->

            <div class="description">

                <h2>About Manali Trip</h2>

                <p>
                    Explore the beautiful mountains and natural
                    beauty of Manali with our travel package.
                </p>

                <p>
                    Enjoy sightseeing, comfortable accommodation
                    and an exciting mountain experience.
                </p>

            </div>


            <!-- Price -->

            <div class="price">

                <h2>₹15,000</h2>

                <a href="booking" class="btn">
                    Book Now
                </a>

            </div>

        </div>

    </div>

</body>

</html>