<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Booking Successful</title>

    <style>

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        .container {
            width: 550px;
            margin: 60px auto;
            background-color: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 3px 12px #ccc;
        }

        h1 {
            text-align: center;
            color: green;
        }

        .success {
            text-align: center;
            color: #555;
            margin-bottom: 30px;
        }

        .details {
            background-color: #f1f1f1;
            padding: 20px;
            border-radius: 8px;
        }

        .details p {
            font-size: 16px;
            margin: 12px 0;
        }

        .details strong {
            display: inline-block;
            width: 150px;
        }

        .btn {
            display: block;
            width: 200px;
            margin: 30px auto 0;
            padding: 12px;
            text-align: center;
            background-color: #00bcd4;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

    </style>

</head>

<body>

	<!-- Navbar -->

    <%@ include file="navbar.jsp" %>

    <div class="container">

        <h1>Booking Successful! 🎉</h1>

        <p class="success">
            Your trip has been successfully booked.
        </p>

        <div class="details">

            <p>
                <strong>Name:</strong>
                ${name}
            </p>

            <p>
                <strong>Email:</strong>
                ${email}
            </p>

            <p>
                <strong>Phone:</strong>
                ${phone}
            </p>

            <p>
                <strong>Destination:</strong>
                ${destination}
            </p>

            <p>
                <strong>Travel Date:</strong>
                ${travelDate}
            </p>

            <p>
                <strong>People:</strong>
                ${people}
            </p>

			<p>
				<strong>Total Price:</strong>
			 	Rs. ${totalPrice}
			</p>
			

        </div>

        <a href="${pageContext.request.contextPath}/" class="btn">
            Back to Home
        </a>

    </div>

</body>

</html>