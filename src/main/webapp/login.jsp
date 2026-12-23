
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Musafir Café</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
            font-family: 'Poppins', sans-serif;
            background:
                linear-gradient(rgba(36, 25, 20, 0.88), rgba(36, 25, 20, 0.92)),
                url('https://images.unsplash.com/photo-1442512595331-e89e73853f31?auto=format&fit=crop&w=1600&q=85');
            background-size: cover;
            background-position: center;
        }

        .login-container {
            width: 100%;
            max-width: 440px;
            padding: 45px 40px;
            background: #F5F0E8;
            border: 1px solid #C5A16B;
            border-radius: 18px;
            box-shadow: 0 20px 55px rgba(0, 0, 0, 0.35);
        }

        .brand {
            text-align: center;
            margin-bottom: 30px;
        }

        .brand h1 {
            font-family: 'Playfair Display', serif;
            color: #241914;
            font-size: 34px;
            margin-bottom: 8px;
        }

        .brand p {
            color: #80634F;
            font-size: 12px;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .login-title {
            text-align: center;
            color: #35251E;
            font-family: 'Playfair Display', serif;
            font-size: 25px;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #80634F;
            font-size: 13px;
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            color: #35251E;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #D8CBB9;
            border-radius: 8px;
            background: #FFFFFF;
            color: #241914;
            font-family: 'Poppins', sans-serif;
            font-size: 13px;
            outline: none;
            transition: 0.3s;
        }

        input:focus {
            border-color: #C5A16B;
            box-shadow: 0 0 0 3px rgba(197, 161, 107, 0.15);
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            margin-top: 8px;
            border: none;
            border-radius: 8px;
            background: #35251E;
            color: #F5F0E8;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-btn:hover {
            background: #C5A16B;
            color: #241914;
            transform: translateY(-2px);
        }

        .error {
            padding: 12px 14px;
            margin-bottom: 20px;
            border-radius: 7px;
            background: #FCE8E6;
            border: 1px solid #E5A5A0;
            color: #9B2929;
            font-size: 12px;
            text-align: center;
        }

        .register-link {
            margin-top: 24px;
            text-align: center;
            color: #80634F;
            font-size: 13px;
        }

        .register-link a {
            color: #8A6539;
            font-weight: 600;
            text-decoration: none;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        .home-link {
            display: block;
            margin-top: 20px;
            text-align: center;
            color: #80634F;
            font-size: 12px;
            text-decoration: none;
        }

        .home-link:hover {
            color: #241914;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 35px 25px;
            }

            .brand h1 {
                font-size: 29px;
            }
        }
    </style>
</head>

<body>

    <div class="login-container">

        <div class="brand">
            <h1>Musafir Café</h1>
            <p>A Taste Worth Travelling For</p>
        </div>

        <h2 class="login-title">Welcome Back</h2>
        <p class="subtitle">Login to continue your journey with us.</p>

        <c:if test="${not empty requestScope.error}">
            <div class="error">
                <c:out value="${requestScope.error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">

            <div class="form-group">
                <label for="email">Email Address</label>
                <input
                    type="email"
                    id="email"
                    name="email"
                    placeholder="Enter your email address"
                    required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Enter your password"
                    required>
            </div>

            <button type="submit" class="login-btn">
                Login to Your Account
            </button>

        </form>

        <div class="register-link">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/register.jsp">Create Account</a>
        </div>

        <a class="home-link" href="${pageContext.request.contextPath}/">
            ← Back to Home
        </a>

    </div>

</body>
</html>
