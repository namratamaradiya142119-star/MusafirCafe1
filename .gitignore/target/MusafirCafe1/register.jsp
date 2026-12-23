
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Join Musafir Café</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        :root {
            --espresso: #241914;
            --deep-coffee: #35251E;
            --coffee-light: #49362C;
            --champagne: #C5A16B;
            --ivory: #F5F0E8;
            --mocha: #80634F;
            --taupe: #D8CBB9;
            --white: #FFFFFF;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 35px 18px;
            font-family: 'DM Sans', sans-serif;
            background:
                radial-gradient(circle at 15% 15%, #49362C 0%, transparent 35%),
                radial-gradient(circle at 85% 85%, #49362C 0%, transparent 35%),
                var(--espresso);
        }

        .register-card {
            width: 100%;
            max-width: 475px;
            background: var(--ivory);
            padding: 42px;
            border-radius: 18px;
            border: 1px solid rgba(197,161,107,0.45);
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }

        .brand {
            text-align: center;
            color: var(--espresso);
            font-family: 'Playfair Display', serif;
            font-size: 36px;
            font-weight: 700;
            letter-spacing: -1px;
        }

        .brand span {
            color: #A47D48;
        }

        .eyebrow {
            text-align: center;
            color: #9A713E;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 4px;
            text-transform: uppercase;
            margin-top: 12px;
        }

        .subtitle {
            text-align: center;
            color: var(--mocha);
            font-size: 13px;
            line-height: 1.7;
            margin: 12px 0 27px;
        }

        .divider {
            width: 55px;
            height: 3px;
            background: var(--champagne);
            border-radius: 5px;
            margin: 17px auto 0;
        }

        .error {
            background: #F9E5E2;
            color: #922E25;
            border-left: 3px solid #B94C40;
            padding: 12px 14px;
            border-radius: 7px;
            font-size: 13px;
            line-height: 1.6;
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin: 17px 0 8px;
            color: var(--deep-coffee);
            font-size: 13px;
            font-weight: 700;
        }

        input {
            width: 100%;
            padding: 14px 15px;
            border: 1px solid var(--taupe);
            border-radius: 9px;
            font-family: inherit;
            font-size: 13px;
            color: var(--espresso);
            background: var(--white);
            outline: none;
            transition: 0.25s;
        }

        input::placeholder {
            color: #A69A8C;
        }

        input:focus {
            border-color: var(--champagne);
            box-shadow: 0 0 0 3px rgba(197,161,107,0.16);
        }

        .password-hint {
            color: var(--mocha);
            font-size: 11px;
            margin-top: 7px;
        }

        button {
            width: 100%;
            padding: 15px;
            margin-top: 27px;
            border: none;
            border-radius: 30px;
            background: var(--deep-coffee);
            color: var(--ivory);
            font-family: inherit;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: var(--champagne);
            color: var(--espresso);
            transform: translateY(-2px);
        }

        .login-link {
            text-align: center;
            margin-top: 24px;
            font-size: 13px;
            color: var(--mocha);
        }

        a {
            color: #956B37;
            font-weight: 700;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 19px;
            font-size: 12px;
            color: var(--mocha);
        }

        @media(max-width: 500px) {
            .register-card {
                padding: 30px 23px;
            }

            .brand {
                font-size: 31px;
            }
        }
    </style>
</head>

<body>

<div class="register-card">

    <h1 class="brand">
        Musafir <span>Café.</span>
    </h1>

    <div class="eyebrow">Your Journey Begins Here</div>

    <div class="divider"></div>

    <p class="subtitle">
        Create your account and become part of the Musafir Café experience.
    </p>

    <c:if test="${not empty error}">
        <div class="error">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register"
          method="post">

        <label for="fullName">Full Name</label>

        <input type="text"
               id="fullName"
               name="fullName"
               placeholder="Enter your full name"
               maxlength="100"
               autocomplete="name"
               required>

        <label for="email">Email Address</label>

        <input type="email"
               id="email"
               name="email"
               placeholder="Enter your email address"
               maxlength="150"
               autocomplete="email"
               required>

        <label for="phone">Phone Number</label>

        <input type="tel"
               id="phone"
               name="phone"
               placeholder="Enter your phone number"
               maxlength="15"
               autocomplete="tel">

        <label for="password">Password</label>

        <input type="password"
               id="password"
               name="password"
               placeholder="At least 8 characters"
               minlength="8"
               autocomplete="new-password"
               required>

        <p class="password-hint">
            Your password must contain at least 8 characters.
        </p>

        <button type="submit">
            Create Account →
        </button>

    </form>

    <div class="login-link">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login.jsp">
            Login
        </a>
    </div>

    <a class="back"
       href="${pageContext.request.contextPath}/">
        ← Back to Home
    </a>

</div>

</body>
</html>
