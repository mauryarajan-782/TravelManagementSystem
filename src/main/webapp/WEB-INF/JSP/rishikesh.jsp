<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Rishikesh Travel Package</title>

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f7fb;
}
.container {
    max-width: 800px;
    margin: 50px auto;
    padding: 20px;
}
.package-card {
    background: white;
    padding: 35px;
    border-radius: 15px;
    text-align: center;
    box-shadow: 0 5px 20px #ddd;
}
h1 {
    color: #176b87;
}
p {
    color: #555;
    line-height: 1.8;
}
.price {
    color: #16803c;
    font-size: 28px;
    font-weight: bold;
}
.btn {
    display: inline-block;
    padding: 12px 22px;
    margin: 10px;
    background: #176b87;
    color: white;
    text-decoration: none;
    border-radius: 7px;
}
.btn:hover {
    background: #104b60;
}
</style>
</head>

<body>
<%@ include file="navbar.jsp" %>

<div class="container">
    <div class="package-card">

        <h1>Rishikesh Travel Package</h1>
        <h2>Explore the Beauty of Rishikesh</h2>

        <p>Enjoy the beautiful Ganga River, visit Ram Jhula
        and Lakshman Jhula, and experience exciting river rafting
        and peaceful mountain views.</p>

        <p><strong>Duration:</strong> 2 Days / 1 Night</p>
        <p><strong>Includes:</strong> Hotel, Travel and Sightseeing</p>

        <div class="price">₹5,000</div>
        <p>Per Person</p>

        <a href="${pageContext.request.contextPath}/booking?destination=Rishikesh"
           class="btn">Book Now</a>

        <a href="${pageContext.request.contextPath}/destinations"
           class="btn">Back to Destinations</a>

    </div>
</div>

</body>
</html>