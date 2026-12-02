<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- Professional Company Header -->

<style>
    * {
        box-sizing: border-box;
    }

    .iht-contact-bar {
        background: #0b2540;
        color: #ffffff;
        padding: 10px 5%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 10px 20px;
        font-size: 13px;
    }

    .iht-contact-group {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 10px 24px;
    }

    .iht-contact-bar a {
        color: #ffffff;
        text-decoration: none;
        transition: color 0.2s ease;
    }

    .iht-contact-bar a:hover {
        color: #f4bd58;
    }

    .iht-contact-label {
        color: #f4bd58;
        font-weight: 700;
        margin-right: 5px;
    }

    .iht-navbar {
        width: 100%;
        padding: 17px 5%;
        background: #ffffff;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 22px;
        flex-wrap: wrap;
        box-shadow: 0 4px 18px rgba(11, 37, 64, 0.09);
        position: relative;
        z-index: 10;
    }

    .iht-brand {
        display: flex;
        align-items: center;
        gap: 12px;
        text-decoration: none;
        flex-shrink: 0;
    }

    .iht-brand-mark {
        width: 48px;
        height: 48px;
        border-radius: 14px;
        background: linear-gradient(135deg, #0878b9, #0b2540);
        color: #ffffff;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 23px;
        font-weight: 800;
        box-shadow: 0 5px 12px rgba(8, 120, 185, 0.2);
    }

    .iht-brand-name {
        display: block;
        color: #0b2540;
        font-size: 21px;
        font-weight: 800;
        line-height: 1.25;
        letter-spacing: -0.5px;
    }

    .iht-brand-name span {
        color: #0786c9;
    }

    .iht-brand-tagline {
        display: block;
        margin-top: 5px;
        color: #68788a;
        font-size: 10px;
        font-weight: 700;
        letter-spacing: 2px;
        text-transform: uppercase;
    }

    .iht-nav-links {
        display: flex;
        align-items: center;
        justify-content: center;
        flex-wrap: wrap;
        gap: 6px;
    }

    .iht-nav-links a {
        color: #263c53;
        text-decoration: none;
        padding: 11px 13px;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 600;
        transition: all 0.25s ease;
    }

    .iht-nav-links a:hover {
        color: #0878b9;
        background: #edf7fc;
    }

    .iht-nav-links .iht-register {
        color: #ffffff;
        background: #0878b9;
        padding: 12px 19px;
        border-radius: 8px;
        box-shadow: 0 4px 10px rgba(8, 120, 185, 0.18);
    }

    .iht-nav-links .iht-register:hover {
        color: #ffffff;
        background: #0b2540;
    }

    .iht-nav-links .iht-login {
        border: 1px solid #d8e2eb;
    }

    .iht-welcome {
        color: #0878b9;
        font-size: 14px;
        font-weight: 700;
        padding: 8px;
    }

    @media screen and (max-width: 900px) {
        .iht-navbar {
            justify-content: center;
            padding: 18px 4%;
        }

        .iht-nav-links {
            width: 100%;
        }
    }

    @media screen and (max-width: 600px) {
        .iht-contact-bar {
            justify-content: center;
            text-align: center;
            padding: 12px;
        }

        .iht-contact-group {
            justify-content: center;
            gap: 9px;
        }

        .iht-brand-name {
            font-size: 19px;
        }

        .iht-brand-mark {
            width: 42px;
            height: 42px;
        }

        .iht-nav-links {
            gap: 4px;
        }

        .iht-nav-links a {
            padding: 9px 10px;
            font-size: 13px;
        }
    }
</style>


<!-- Top Contact Bar -->

<div class="iht-contact-bar">

    <div class="iht-contact-group">
        <span>
            <span class="iht-contact-label">Mobile:</span>
            <a href="tel:6307259352">+91 6307259352</a>
        </span>

        <span>
            <span class="iht-contact-label">Email:</span>
            <a href="mailto:mauryarajan782@gmail.com">
                mauryarajan782@gmail.com
            </a>
        </span>
    </div>

    <div>
        Explore. Discover. Travel.
    </div>

</div>


<!-- Main Navigation -->

<nav class="iht-navbar">

    <a class="iht-brand"
       href="${pageContext.request.contextPath}/">

        <div class="iht-brand-mark">IH</div>

        <div>
            <span class="iht-brand-name">
                India Holiday <span>Travels</span>
            </span>

            <span class="iht-brand-tagline">
                Your Journey, Our Priority
            </span>
        </div>

    </a>


    <div class="iht-nav-links">

        <a href="${pageContext.request.contextPath}/">
            Home
        </a>

        <a href="${pageContext.request.contextPath}/packages">
            Packages
        </a>

        <a href="${pageContext.request.contextPath}/destinations">
            Destinations
        </a>
        
        <%
    		if (session.getAttribute("userEmail") != null) {
		%>

    		<a href="${pageContext.request.contextPath}/mybookings">
       		My Bookings
    		</a>

		<%
    		}
		%>

        <%
            String userName =
                (String) session.getAttribute("userName");

            if (userName != null) {
        %>

            <span class="iht-welcome">
                Welcome, <%= userName %>
            </span>

            <a href="${pageContext.request.contextPath}/logout">
                Logout
            </a>

        <%
            } else {
        %>

            <a class="iht-login"
               href="${pageContext.request.contextPath}/login">
                Login
            </a>

            <a class="iht-register"
               href="${pageContext.request.contextPath}/register">
                Register
            </a>

        <%
            }
        %>

    </div>

</nav>