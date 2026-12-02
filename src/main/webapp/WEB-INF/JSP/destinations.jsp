<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Destinations - Travel Management</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f7fa;
        }

        .container {
            padding: 50px 60px;
            text-align: center;
        }

        .container h1 {
            font-size: 40px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #666;
            font-size: 18px;
            margin-bottom: 40px;
        }

        .destinations {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
        }

        .destination-card {
            width: 270px;
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
            transition: 0.3s;
        }

        .destination-card:hover {
            transform: translateY(-8px);
        }

        .destination-icon {
            font-size: 55px;
            margin-bottom: 15px;
        }

        .destination-card h2 {
            margin: 10px 0;
        }

        .destination-card p {
            color: #666;
            line-height: 1.5;
        }

        .btn {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 22px;
            background: #00bcd4;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #0097a7;
        }
    </style>
</head>
<body>

    <!-- Common Navbar -->
    <jsp:include page="navbar.jsp" />

    <!-- Destinations -->
    <div class="container">
        <h1>Popular Destinations</h1>
        <p class="subtitle">Explore amazing places and plan your next adventure.</p>

        <div class="destinations">

            <!-- Manali -->
            <div class="destination-card">
                <div class="destination-icon">&#9968;</div>
                <h2>Manali</h2>
                <p>Explore beautiful mountains, valleys, snow and peaceful nature.</p>
                <a href="manali" class="btn">Explore</a>
            </div>

            <!-- Goa -->
            <div class="destination-card">
                <div class="destination-icon">&#127958;</div>
                <h2>Goa</h2>
                <p>Enjoy beautiful beaches, amazing food and exciting nightlife.</p>
                <a href="${pageContext.request.contextPath}/goa"
   					class="btn">
    					Explore
				</a>
            </div>

            <!-- Jaipur -->
            <div class="destination-card">
                <div class="destination-icon">&#127984;</div>
                <h2>Jaipur</h2>
                <p>Discover royal palaces, forts and beautiful historical places.</p>
                <a href="${pageContext.request.contextPath}/jaipur"
   					class="btn">
    					Explore
				</a>
            </div>

            <!-- Mumbai -->
            <div class="destination-card">
                <div class="destination-icon">&#127961;</div>
                <h2>Mumbai</h2>
                <p>Experience city life, beaches, food and the famous sights of Mumbai.</p>
                <a href="${pageContext.request.contextPath}/mumbai"
   					class="btn">
    					Explore
				</a>
            </div>

            <!-- Dubai -->
            <div class="destination-card">
                <div class="destination-icon">&#127963;</div>
                <h2>Dubai</h2>
                <p>Experience luxury, shopping, adventure and modern attractions.</p>
                <a href="dubai" class="btn">Explore</a>
            </div>
            
            <div class="destination-card">
            		<div class="destination-icon">&#127963;</div>
            		<h2>Agra</h2>
            		<p>Explore the Taj Mahal, Agra Fort and Mughal heritage.</p>
            		<a href="${pageContext.request.contextPath }/agra" class="btn">
            			Explore
            		</a>
            	</div>
            	
            	<div class="destination-card">
            		<div class="destination-icon">&#128332;</div>
            		<h2>Mathura</h2>
            		<p>Visit Shree Krishna Jnambhumi, Prem Mandir and the scared ghats of Matuhra.</p>
            		<a href="${pageContext.request.contextPath}/mathura" class="btn">
            			Explore
            		</a>
            	</div>
            	
            	<div class="destination-card">
            		<div class="destination-icon">&#127754;</div>
            		<h2>Rishikesh</h2>
            		<p>Enjoy the Ganga River, Ram jhula, mountaun views exciting river rafting adventures.</p>
            		<a href="${pageContext.request.contextPath}/rishikesh" class="btn">
            			Explore
            		</a>
            	</div>

        </div>
    </div>

</body>
</html>