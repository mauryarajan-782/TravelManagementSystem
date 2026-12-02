<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Register - Travel Management</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #00bcd4, #006064);
            min-height: 100vh;
        }

        .navbar {
            background-color: rgba(0, 0, 0, 0.85);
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

        .register-container {
            width: 450px;
            margin: 50px auto;
            background-color: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        }

        .register-container h1 {
            text-align: center;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            margin-bottom: 7px;
            font-weight: bold;
        }

        .form-group input[type="text"],
        .form-group input[type="email"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 15px;
        }

        .form-group input:focus {
            outline: none;
            border-color: #00bcd4;
        }

        .show-password {
            margin-top: 8px;
            font-size: 14px;
            color: #555;
        }

        .show-password input {
            margin-right: 6px;
        }

        .register-btn {
            width: 100%;
            padding: 13px;
            border: none;
            background-color: #00bcd4;
            color: white;
            border-radius: 5px;
            font-size: 17px;
            cursor: pointer;
        }

        .register-btn:hover {
            background-color: #0097a7;
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #555;
        }

        .login-link a {
            color: #00a0b0;
            text-decoration: none;
            font-weight: bold;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

    </style>

</head>

<body>

    <!-- Navbar -->

    <%@ include file="navbar.jsp" %>


    <!-- Register -->

    <div class="register-container">

        <h1>Create Account</h1>

        <p class="subtitle">
            Register to book your dream trip
        </p>


        <form action="${pageContext.request.contextPath}/register"
              method="post">


            <!-- Full Name -->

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

                <input type="text"
                       name="phone"
                       placeholder="Enter your phone number"
                       required>

            </div>


            <!-- Password -->

            <div class="form-group">

                <label>Password</label>

                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Create a password"
                       required>

                <div class="show-password">

                    <label>
                        <input type="checkbox"
                               onclick="showPassword()">
                        Show Password
                    </label>

                </div>

            </div>


            <!-- Confirm Password -->

            <div class="form-group">

                <label>Confirm Password</label>

                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       placeholder="Confirm your password"
                       required>

                <div class="show-password">

                    <label>
                        <input type="checkbox"
                               onclick="showConfirmPassword()">
                        Show Password
                    </label>

                </div>

            </div>


            <!-- Register Button -->

            <button type="submit" class="register-btn">
                Register
            </button>

        </form>


        <!-- Login Link -->

        <div class="login-link">

            Already have an account?

            <a href="${pageContext.request.contextPath}/login">
                Login
            </a>

        </div>

    </div>


    <!-- JavaScript -->

    <script>

        function showPassword() {

            var password =
                document.getElementById("password");

            if (password.type === "password") {

                password.type = "text";

            } else {

                password.type = "password";

            }

        }


        function showConfirmPassword() {

            var password =
                document.getElementById("confirmPassword");

            if (password.type === "password") {

                password.type = "text";

            } else {

                password.type = "password";

            }

        }

    </script>

</body>

</html>

