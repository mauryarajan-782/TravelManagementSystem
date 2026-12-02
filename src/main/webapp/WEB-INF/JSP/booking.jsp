<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Book Your Trip</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        .container {
            width: 60%;
            margin: 40px auto;
        }

        .booking-card {
            background-color: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 3px 12px #ccc;
        }

        .booking-card h1 {
            text-align: center;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 7px;
            font-weight: bold;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 15px;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #00bcd4;
            outline: none;
        }

        .price {
            background-color: #f1f1f1;
            padding: 15px;
            text-align: center;
            border-radius: 5px;
            margin: 25px 0;
        }

        .price p {
            margin: 5px;
        }

        .price h2 {
            margin: 10px 5px;
        }

        .btn {
            width: 100%;
            padding: 13px;
            border: none;
            background-color: #00bcd4;
            color: white;
            border-radius: 5px;
            font-size: 17px;
            cursor: pointer;
        }

        .btn:hover {
            background-color: #0097a7;
        }

        @media(max-width: 768px) {
            .container {
                width: 90%;
            }

            .booking-card {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

    <%@ include file="navbar.jsp" %>

    <div class="container">
        <div class="booking-card">

            <h1>Book Your Trip</h1>

            <p class="subtitle">
                Fill in your details to book your trip
            </p>

            <form action="${pageContext.request.contextPath}/confirmbooking"
                  method="post">

                <!-- Name -->
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text"
                           name="name"
                           placeholder="Enter your full name"
                           required>
                </div>

                <!-- Email -->
                <div class="form-group">
                    <label>Email</label>
                    <input type="email"
                           name="email"
                           placeholder="Enter your email"
                           required>
                </div>

                <!-- Phone -->
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="tel"
                           name="phone"
                           placeholder="Enter 10 digit phone number"
                           pattern="[0-9]{10}"
                           maxlength="10"
                           minlength="10"
                           title="Please enter a valid 10 digit phone number"
                           required>
                </div>

                <!-- Destination -->
                <div class="form-group">
                    <label>Destination</label>

                    <select name="destination"
                            id="destination"
                            required>

                        <option value="">Select Destination</option>
                        <option value="Manali">Manali</option>
                        <option value="Goa">Goa</option>
                        <option value="Dubai">Dubai</option>
                        <option value="Mathura">Mathura</option>
                        <option value="Rishikesh">Rishikesh</option>
                        <option value="Jaipur">Jaipur</option>
                        <option value="Mumbai">Mumbai</option>
                        <option value="Agra">Agra</option>

                    </select>
                </div>

                <!-- Travel Date -->
                <div class="form-group">
                    <label>Travel Date</label>

                    <input type="date"
                           name="travelDate"
                           id="travelDate"
                           required>
                </div>

                <!-- Number of People -->
                <div class="form-group">
                    <label>Number of People</label>

                    <select name="people"
                            id="people"
                            required>

                        <option value="">Select number of people</option>
                        <option value="1">1 Person</option>
                        <option value="2">2 People</option>
                        <option value="3">3 People</option>
                        <option value="4">4 People</option>
                        <option value="5">5 People</option>

                    </select>
                </div>

                <!-- Price -->
                <div class="price">

                    <p id="packageName">Select Your Package</p>

                    <p id="personPrice">
                        Price per person: Rs. 0
                    </p>

                    <h2 id="totalPrice">
                        Total Price: Rs. 0
                    </h2>

                </div>

                <!-- Submit -->
                <button type="submit" class="btn">
                    Confirm Booking
                </button>

            </form>
        </div>
    </div>

    <script>

        // Destination-wise prices
        const prices = {
            "Manali": 15000,
            "Goa": 12000,
            "Dubai": 45000,
            "Mathura": 5000,
            "Rishikesh": 8000,
            "Jaipur": 10000,
            "Mumbai": 12000,
            "Agra": 6000
        };

        const destinationSelect =
            document.getElementById("destination");

        const peopleSelect =
            document.getElementById("people");

        const packageName =
            document.getElementById("packageName");

        const personPrice =
            document.getElementById("personPrice");

        const totalPrice =
            document.getElementById("totalPrice");

        // Set minimum travel date to today
        const today = new Date();

        const year = today.getFullYear();

        const month = String(today.getMonth() + 1).padStart(2, '0');

        const day = String(today.getDate()).padStart(2, '0');

        document.getElementById("travelDate").min =
            year + "-" + month + "-" + day;

        // Calculate total price
        function calculatePrice() {

            const destination = destinationSelect.value;

            const people = Number(peopleSelect.value);

            const price = prices[destination] || 0;

            const total = price * people;

            if (destination && price > 0) {

                packageName.textContent =
                    destination + " Package";

                personPrice.textContent =
                    "Price per person: Rs. " +
                    price.toLocaleString("en-IN");

            } else {

                packageName.textContent =
                    "Select Your Package";

                personPrice.textContent =
                    "Price per person: Rs. 0";
            }

            totalPrice.textContent =
                "Total Price: Rs. " +
                total.toLocaleString("en-IN");
        }

        destinationSelect.addEventListener(
            "change", calculatePrice
        );

        peopleSelect.addEventListener(
            "change", calculatePrice
        );

        calculatePrice();

    </script>

</body>
</html>