<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Bookings - India Holiday Travels</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f3f6fb;
    margin: 0;
    padding: 25px;
}
.container {
    max-width: 1000px;
    margin: 30px auto;
}
h1 {
    color: #12345a;
    text-align: center;
}
.booking-card {
    background: white;
    padding: 22px;
    margin: 20px 0;
    border-radius: 12px;
    box-shadow: 0 3px 12px #00000012;
}
.booking-card p {
    margin: 10px 0;
}
.btn {
    display: inline-block;
    background: #12345a;
    color: white;
    padding: 10px 18px;
    text-decoration: none;
    border-radius: 6px;
}
.message {
    text-align: center;
    background: white;
    padding: 25px;
    border-radius: 10px;
}
</style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

    <h1>My Bookings</h1>

    <c:choose>
        <c:when test="${empty bookings}">
            <div class="message">
                <h3>No bookings found.</h3>
                <p>You have not booked any trips with this email yet.</p>
                <a class="btn"
                   href="${pageContext.request.contextPath}/packages">
                   Explore Packages
                </a>
            </div>
        </c:when>

        <c:otherwise>
            <c:forEach var="b" items="${bookings}">
                <div class="booking-card">
                    <h2>${b.destination}</h2>
                    <p><strong>Name:</strong> <c:out value="${b.name}"/></p>
                    <p><strong>Email:</strong> <c:out value="${b.email}"/></p>
                    <p><strong>Phone:</strong> <c:out value="${b.phone}"/></p>
                    <p><strong>Travel Date:</strong> <c:out value="${b.travelDate}"/></p>
                    <p><strong>Number of People:</strong> ${b.people}</p>
                    <p><strong>Total Price:</strong> Rs. <c:out value="${b.totalPrice}"/></p>
                    
                    
					<a href="${pageContext.request.contextPath}/editbooking?id=${b.id}"
   						class="btn">
    					Edit Booking
					</a>
                    
                    
                    <form action="${pageContext.request.contextPath}/cancelbooking"
                    		method="post"
                    		onsubmit="return confirm('Are you sure you want to cancel this booking?');">
                    		
                    		<input type="hidden" name="bookingId" value="${b.id}">
                    		
                    		<button type="submit" class="btn">
                    			Cancel Booking
                    		</button>
                   </form>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>

    <p style="text-align:center;">
        <a class="btn" href="${pageContext.request.contextPath}/">
            Back to Home
        </a>
    </p>

</div>

</body>
</html>