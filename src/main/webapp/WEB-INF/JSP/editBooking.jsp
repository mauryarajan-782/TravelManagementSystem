<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Booking - India Holiday Travels</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f7f6;
    margin: 0;
    padding: 30px;
}

.container {
    max-width: 500px;
    margin: 30px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 2px 10px #cccccc;
}

h2 {
    text-align: center;
    color: #176b45;
}

label {
    display: block;
    margin-top: 15px;
    font-weight: bold;
}

input, select {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    box-sizing: border-box;
}

.price-box {
    margin-top: 20px;
    padding: 15px;
    background: #f0f8f3;
    border-radius: 8px;
    color: #176b45;
}

.price-box p {
    font-weight: bold;
    margin: 10px 0;
}

button {
    width: 100%;
    margin-top: 20px;
    padding: 12px;
    background: #176b45;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.back {
    display: block;
    text-align: center;
    margin-top: 15px;
    color: #176b45;
}
</style>
</head>

<body>

<div class="container">

    <h2>Edit Your Booking</h2>

    <form action="${pageContext.request.contextPath}/updatebooking"
          method="post">

        <input type="hidden" name="id" value="${booking.id}">

        <label>Full Name</label>
        <input type="text" name="name"
               value="${booking.name}" required maxlength="100">

        <label>Email ID</label>
        <input type="email" name="email"
               value="${booking.email}" required maxlength="100">

        <label>Mobile Number</label>
        <input type="tel" name="phone"
               value="${booking.phone}"
               pattern="[0-9]{10}" maxlength="10"
               minlength="10" required>

        <label>Destination</label>
        <select name="destination" id="destination" required>
            <option value="Manali" ${booking.destination == 'Manali' ? 'selected' : ''}>Manali</option>
            <option value="Goa" ${booking.destination == 'Goa' ? 'selected' : ''}>Goa</option>
            <option value="Dubai" ${booking.destination == 'Dubai' ? 'selected' : ''}>Dubai</option>
            <option value="Mathura" ${booking.destination == 'Mathura' ? 'selected' : ''}>Mathura</option>
            <option value="Rishikesh" ${booking.destination == 'Rishikesh' ? 'selected' : ''}>Rishikesh</option>
            <option value="Jaipur" ${booking.destination == 'Jaipur' ? 'selected' : ''}>Jaipur</option>
            <option value="Mumbai" ${booking.destination == 'Mumbai' ? 'selected' : ''}>Mumbai</option>
            <option value="Agra" ${booking.destination == 'Agra' ? 'selected' : ''}>Agra</option>
        </select>

        <label>Travel Date</label>
        <input type="date" name="travelDate" id="travelDate"
               value="${booking.travelDate}" required>

        <label>Number of People</label>
        <select name="people" id="people" required>
            <option value="1" ${booking.people == 1 ? 'selected' : ''}>1 Person</option>
            <option value="2" ${booking.people == 2 ? 'selected' : ''}>2 People</option>
            <option value="3" ${booking.people == 3 ? 'selected' : ''}>3 People</option>
            <option value="4" ${booking.people == 4 ? 'selected' : ''}>4 People</option>
            <option value="5" ${booking.people == 5 ? 'selected' : ''}>5 People</option>
        </select>

        <div class="price-box">
            <p>Package: <span id="packageName"></span></p>
            <p>Price Per Person: Rs. <span id="pricePerPerson"></span></p>
            <p>Total Price: Rs. <span id="totalPrice"></span></p>
        </div>

        <button type="submit">Update Booking</button>

    </form>

    <a class="back"
       href="${pageContext.request.contextPath}/mybookings">
       Back to My Bookings
    </a>

</div>

<script>
const prices = {
    Manali: 15000,
    Goa: 12000,
    Dubai: 45000,
    Mathura: 5000,
    Rishikesh: 8000,
    Jaipur: 10000,
    Mumbai: 12000,
    Agra: 6000
};

const destination = document.getElementById("destination");
const people = document.getElementById("people");

function calculatePrice() {

    const selectedDestination = destination.value;
    const numberOfPeople = Number(people.value);

    const price = prices[selectedDestination];
    const total = price * numberOfPeople;

    document.getElementById("packageName").textContent =
        selectedDestination;

    document.getElementById("pricePerPerson").textContent =
        price.toLocaleString("en-IN");

    document.getElementById("totalPrice").textContent =
        total.toLocaleString("en-IN");
}

destination.addEventListener("change", calculatePrice);
people.addEventListener("change", calculatePrice);

calculatePrice();

const dateInput = document.getElementById("travelDate");
const today = new Date();

const year = today.getFullYear();
const month = String(today.getMonth() + 1).padStart(2, "0");
const day = String(today.getDate()).padStart(2, "0");

dateInput.min = year + "-" + month + "-" + day;
</script>

</body>
</html>