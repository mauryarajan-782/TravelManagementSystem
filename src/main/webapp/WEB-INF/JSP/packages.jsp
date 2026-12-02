<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Travel Packages</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        .navbar {
            background-color: #222;
            padding: 15px;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-right: 25px;
        }

        .container {
            text-align: center;
            padding: 40px;
        }

        .packages {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .card {
            width: 250px;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 8px gray;
        }

        .card h2 {
            margin-bottom: 10px;
        }

        .price {
            font-size: 20px;
            font-weight: bold;
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #00bcd4;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-top: 10px;
        }
    </style>
</head>

<body>

    <!-- Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Packages -->

    <div class="container">

        <h1>Travel Packages</h1>

        <p>Choose your perfect travel package.</p>


        <div class="packages">

            <!-- Manali -->
            <div class="card">
                <h2>Manali</h2>
                <p>5 Days / 4 Nights</p>
                <p>Mountain adventure and beautiful nature.</p>
                <p class="price">₹15,000</p>
                <a href="manali" class="btn">View Details</a>
            </div>


            <!-- Goa -->
            <div class="card">
                <h2>Goa</h2>
                <p>4 Days / 3 Nights</p>
                <p>Enjoy beaches, food and beautiful views.</p>
                <p class="price">₹12,000</p>
               	<a href="${pageContext.request.contextPath}/goa"
   				class="btn">View Details</a>
            </div>


            <!-- Jaipur -->
            <div class="card">
                <h2>Jaipur</h2>
                <p>3 Days / 2 Nights</p>
                <p>Explore forts, palaces and royal heritage.</p>
                <p class="price">₹8,000</p>
                <a href="${pageContext.request.contextPath}/jaipur"
   				class="btn">View Details</a>
            </div>


            <!-- Mumbai -->
			<div class="card">
   				<h2>Mumbai</h2>
    				<p>6 Days / 5 Nights</p>
    				<p>Experience Mumbai, beaches, food and city life.</p>
    				<p class="price">₹20,000</p>
    				<a href="${pageContext.request.contextPath}/mumbai"
   				class="btn">View Details</a>
            </div>
            
            <!-- Dubai -->
            <div class="card">
                <h2>Dubai</h2>
                <p>5 Days / 4 Nights</p>
                <p>Experience luxury, shopping, desert safari and modern attractions.</p>
                <p class="price">₹35,000</p>
                <a href="${pageContext.request.contextPath}/dubai"
                   class="btn">View Details</a>
            </div>

            
            
            <!-- Agra -->
            <div class="card">
                <h2>Agra</h2>
                <p>2 Days / 1 Night</p>
                <p>Explore the Taj Mahal and Agra Fort.</p>
                <p class="price">₹6,000</p>
                <a href="${pageContext.request.contextPath}/agra"
                   class="btn">View Details</a>
            </div>

            <!-- Mathura -->
            <div class="card">
                <h2>Mathura</h2>
                <p>2 Days / 1 Night</p>
                <p>Visit Shri Krishna Janmabhoomi and Prem Mandir.</p>
                <p class="price">₹5,000</p>
                <a href="${pageContext.request.contextPath}/mathura"
                   class="btn">View Details</a>
            </div>

            <!-- Rishikesh -->
            <div class="card">
                <h2>Rishikesh</h2>
                <p>2 Days / 1 Night</p>
                <p>Enjoy the Ganga River, rafting and mountain views.</p>
                <p class="price">₹5,000</p>
                <a href="${pageContext.request.contextPath}/rishikesh"
                   class="btn">View Details</a>
            </div>
            

        </div>

    </div>

</body>
</html>