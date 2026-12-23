
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String context = request.getContextPath();

    boolean loggedIn = session.getAttribute("userId") != null;
    String role = (String) session.getAttribute("role");

    boolean isAdmin = loggedIn && "ADMIN".equalsIgnoreCase(role);
    boolean isCustomer = loggedIn && "CUSTOMER".equalsIgnoreCase(role);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Our Story | Musafir Café</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --espresso: #241914;
            --coffee: #35251E;
            --coffee-light: #49362C;
            --champagne: #C5A16B;
            --ivory: #F5F0E8;
            --mocha: #80634F;
            --taupe: #D8CBB9;
            --white: #FFFFFF;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            background: var(--ivory);
            color: var(--espresso);
            font-family: 'Poppins', sans-serif;
        }

        .navbar {
            background: var(--espresso);
            padding: 19px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 18px rgba(0,0,0,.15);
        }

        .logo {
            color: var(--white);
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: 700;
            white-space: nowrap;
        }

        .logo span {
            color: var(--champagne);
        }

        .navbar-links {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 18px;
        }

        .navbar a {
            color: var(--white);
            text-decoration: none;
            font-size: 12px;
            font-weight: 500;
            transition: 0.3s;
            white-space: nowrap;
        }

        .navbar a:hover {
            color: var(--champagne);
        }

        .navbar .nav-highlight {
            background: var(--champagne);
            color: var(--espresso);
            padding: 10px 17px;
            border-radius: 5px;
            font-weight: 700;
        }

        .navbar .nav-highlight:hover {
            background: var(--white);
            color: var(--espresso);
        }

        .hero {
            min-height: 390px;
            background:
                linear-gradient(rgba(36,25,20,.76), rgba(36,25,20,.80)),
                url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=1600&auto=format&fit=crop&q=85')
                center/cover;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 55px 20px;
            color: var(--white);
        }

        .hero-content {
            max-width: 800px;
        }

        .eyebrow {
            color: var(--champagne);
            font-size: 12px;
            letter-spacing: 4px;
            font-weight: 600;
            margin-bottom: 17px;
        }

        .hero h1 {
            font-family: 'Playfair Display', serif;
            font-size: 54px;
            line-height: 1.2;
            margin-bottom: 17px;
        }

        .hero p {
            color: #E8DED1;
            font-size: 15px;
            line-height: 1.9;
        }

        .gold-line {
            width: 65px;
            height: 3px;
            background: var(--champagne);
            margin: 23px auto 0;
        }

        .container {
            max-width: 1150px;
            margin: auto;
            padding: 75px 25px;
        }

        .section-heading {
            text-align: center;
            margin-bottom: 43px;
        }

        .section-heading span {
            color: var(--mocha);
            font-size: 11px;
            letter-spacing: 3px;
            font-weight: 700;
        }

        .section-heading h2 {
            font-family: 'Playfair Display', serif;
            font-size: 38px;
            color: var(--coffee);
            margin-top: 10px;
        }

        .section-heading p {
            color: var(--mocha);
            max-width: 650px;
            margin: 12px auto 0;
            font-size: 13px;
            line-height: 1.9;
        }

        .story-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            align-items: center;
            gap: 55px;
        }

        .story-image {
            position: relative;
        }

        .story-image img {
            display: block;
            width: 100%;
            height: 440px;
            object-fit: cover;
            border-radius: 12px;
            box-shadow: 15px 15px 0 var(--taupe);
        }

        .story-content .eyebrow {
            color: var(--mocha);
            margin-bottom: 12px;
        }

        .story-content h2 {
            font-family: 'Playfair Display', serif;
            font-size: 37px;
            line-height: 1.3;
            color: var(--coffee);
            margin-bottom: 20px;
        }

        .story-content p {
            color: #6E5B4D;
            font-size: 13px;
            line-height: 2;
            margin-bottom: 16px;
        }

        .story-highlight {
            border-left: 3px solid var(--champagne);
            padding: 13px 17px;
            background: #EEE6D9;
            color: var(--coffee);
            font-family: 'Playfair Display', serif;
            font-size: 18px;
            line-height: 1.6;
            margin-top: 22px;
        }

        .dark-section {
            background: var(--espresso);
            color: var(--white);
            padding: 75px 25px;
        }

        .dark-section .section-heading h2 {
            color: var(--white);
        }

        .dark-section .section-heading span {
            color: var(--champagne);
        }

        .dark-section .section-heading p {
            color: var(--taupe);
        }

        .mission-grid {
            max-width: 1100px;
            margin: auto;
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .mission-card {
            padding: 35px;
            border: 1px solid rgba(197,161,107,.35);
            border-radius: 12px;
            background: rgba(255,255,255,.035);
            transition: 0.3s;
        }

        .mission-card:hover {
            transform: translateY(-5px);
            border-color: var(--champagne);
            background: rgba(255,255,255,.07);
        }

        .mission-card .number {
            color: var(--champagne);
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            margin-bottom: 13px;
        }

        .mission-card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            margin-bottom: 13px;
        }

        .mission-card p {
            color: var(--taupe);
            font-size: 13px;
            line-height: 1.9;
        }

        .values-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 23px;
        }

        .value-card {
            background: var(--white);
            padding: 32px 25px;
            border-radius: 12px;
            text-align: center;
            border: 1px solid #E7DDCF;
            transition: 0.3s;
        }

        .value-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 30px rgba(36,25,20,.08);
        }

        .value-icon {
            font-size: 34px;
            margin-bottom: 17px;
        }

        .value-card h3 {
            font-family: 'Playfair Display', serif;
            color: var(--coffee);
            font-size: 22px;
            margin-bottom: 12px;
        }

        .value-card p {
            color: var(--mocha);
            font-size: 12px;
            line-height: 1.9;
        }

        .quote-section {
            background:
                linear-gradient(rgba(53,37,30,.88), rgba(53,37,30,.88)),
                url('https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=1500&auto=format&fit=crop&q=85')
                center/cover;
            text-align: center;
            padding: 85px 25px;
            color: var(--white);
        }

        .quote-section .quote-mark {
            color: var(--champagne);
            font-family: 'Playfair Display', serif;
            font-size: 65px;
            line-height: 1;
        }

        .quote-section h2 {
            font-family: 'Playfair Display', serif;
            font-size: 35px;
            max-width: 800px;
            margin: 15px auto;
            line-height: 1.5;
        }

        .quote-section p {
            color: var(--taupe);
            font-size: 13px;
            margin-top: 15px;
        }

        .cta {
            text-align: center;
            padding: 65px 20px;
        }

        .cta h2 {
            font-family: 'Playfair Display', serif;
            color: var(--coffee);
            font-size: 34px;
            margin-bottom: 13px;
        }

        .cta p {
            color: var(--mocha);
            font-size: 13px;
            margin-bottom: 25px;
        }

        .cta a {
            display: inline-block;
            background: var(--coffee);
            color: var(--white);
            padding: 14px 30px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: 0.3s;
        }

        .cta a:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .footer {
            background: var(--espresso);
            color: var(--taupe);
            text-align: center;
            padding: 28px 15px;
            font-size: 12px;
            line-height: 2;
        }

        .footer strong {
            color: var(--champagne);
            font-family: 'Playfair Display', serif;
            font-size: 19px;
        }

        .footer a {
            color: var(--taupe);
            text-decoration: none;
            margin: 0 8px;
            transition: .3s;
        }

        .footer a:hover {
            color: var(--champagne);
        }

        @media(max-width: 1000px) {
            .navbar {
                justify-content: center;
            }

            .navbar-links {
                justify-content: center;
            }
        }

        @media(max-width: 800px) {
            .story-grid {
                grid-template-columns: 1fr;
                gap: 35px;
            }

            .story-image img {
                height: 350px;
            }

            .values-grid {
                grid-template-columns: 1fr 1fr;
            }

            .hero h1 {
                font-size: 43px;
            }
        }

        @media(max-width: 600px) {
            .navbar {
                justify-content: center;
                text-align: center;
                padding: 16px 4%;
            }

            .navbar-links {
                justify-content: center;
                gap: 13px;
            }

            .navbar a {
                font-size: 11px;
            }

            .hero h1 {
                font-size: 36px;
            }

            .section-heading h2,
            .story-content h2 {
                font-size: 30px;
            }

            .mission-grid,
            .values-grid {
                grid-template-columns: 1fr;
            }

            .quote-section h2 {
                font-size: 27px;
            }

            .container {
                padding: 55px 20px;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">

    <div class="logo">Musafir <span>Café.</span></div>

    <div class="navbar-links">

        <a href="<%= context %>/">Home</a>
        <a href="<%= context %>/menu">Menu</a>
        <a href="<%= context %>/about.jsp">About</a>
        <a href="<%= context %>/#gallery">Gallery</a>
        <a href="<%= context %>/contact.jsp">Contact</a>

        <% if (isAdmin) { %>

            <a href="<%= context %>/admin/dashboard">Dashboard</a>
            <a href="<%= context %>/admin/menu">Manage Menu</a>
            <a href="<%= context %>/admin/orders">Manage Orders</a>
            <a href="<%= context %>/logout">Logout</a>

        <% } else if (isCustomer) { %>

            <a href="<%= context %>/my-orders">My Orders</a>
            <a href="<%= context %>/cart">My Cart</a>
            <a href="<%= context %>/logout">Logout</a>

        <% } else if (!loggedIn) { %>

            <a href="<%= context %>/login.jsp">Login</a>
            <a href="<%= context %>/register.jsp">Register</a>
            <a class="nav-highlight" href="<%= context %>/menu">Order Online</a>

        <% } else { %>

            <a href="<%= context %>/logout">Logout</a>

        <% } %>

    </div>

</nav>

<section class="hero">
    <div class="hero-content">
        <div class="eyebrow">A LITTLE ABOUT OUR WORLD</div>
        <h1>Every Journey Has a Story.</h1>
        <p>
            And every beautiful story deserves a place to pause,
            enjoy a cup of coffee, and create memories worth keeping.
            Welcome to Musafir Café.
        </p>
        <div class="gold-line"></div>
    </div>
</section>

<section class="container">

    <div class="story-grid">

        <div class="story-image">
            <img src="https://images.unsplash.com/photo-1442512595331-e89e73853f31?w=1000&auto=format&fit=crop&q=85"
                 alt="Freshly prepared coffee at a welcoming café">
        </div>

        <div class="story-content">
            <div class="eyebrow">OUR STORY</div>

            <h2>More Than Coffee. A Place to Belong.</h2>

            <p>
                Every traveller needs a moment to slow down. A quiet corner,
                a comforting cup of coffee, a delicious meal, or simply
                a conversation that makes an ordinary day feel special.
            </p>

            <p>
                Inspired by this simple idea, Musafir Café brings together
                the warmth of a welcoming café and the joy of discovering
                good food. The word "Musafir" reminds us that life itself
                is a journey, and every journey deserves memorable moments
                along the way.
            </p>

            <p>
                From rich coffee and refreshing beverages to satisfying
                meals and delightful desserts, our café experience is
                designed around comfort, flavour, and the pleasure of
                sharing something good.
            </p>

            <div class="story-highlight">
                "We believe the best memories are often made over a
                beautiful meal and a cup of coffee."
            </div>
        </div>

    </div>

</section>

<section class="dark-section">

    <div class="section-heading">
        <span>WHAT GUIDES US</span>
        <h2>Our Mission & Vision</h2>
        <p>
            The ideas behind every experience we aim to create at Musafir Café.
        </p>
    </div>

    <div class="mission-grid">

        <div class="mission-card">
            <div class="number">01</div>
            <h3>Our Mission</h3>
            <p>
                To create a welcoming café experience where quality food,
                comforting beverages, thoughtful service, and a friendly
                atmosphere come together. We aim to make every visit
                enjoyable, simple, and memorable.
            </p>
        </div>

        <div class="mission-card">
            <div class="number">02</div>
            <h3>Our Vision</h3>
            <p>
                To build a café experience that people remember not only
                for its flavours, but also for the warmth and happiness
                they feel. We aspire to make Musafir Café a favourite
                pause in everyone's everyday journey.
            </p>
        </div>

    </div>

</section>

<section class="container">

    <div class="section-heading">
        <span>THE MUSAFIR EXPERIENCE</span>
        <h2>What Makes Us Special?</h2>
        <p>
            A good café is not just about what is served.
            It is about how every little detail makes you feel.
        </p>
    </div>

    <div class="values-grid">

        <div class="value-card">
            <div class="value-icon">☕</div>
            <h3>Made with Care</h3>
            <p>
                We believe every cup and every plate should reflect
                attention, care, and a love for good food.
            </p>
        </div>

        <div class="value-card">
            <div class="value-icon">✦</div>
            <h3>Quality & Taste</h3>
            <p>
                We celebrate satisfying flavours, enjoyable choices,
                and a menu created for different cravings.
            </p>
        </div>

        <div class="value-card">
            <div class="value-icon">♡</div>
            <h3>Warm Hospitality</h3>
            <p>
                Every guest deserves to feel welcome, comfortable,
                and appreciated throughout their visit.
            </p>
        </div>

    </div>

</section>

<section class="quote-section">
    <div class="quote-mark">“</div>
    <h2>Life is a journey. Make every stop delicious.</h2>
    <p>Musafir Café — A Taste Worth Travelling For.</p>
</section>

<section class="cta">
    <h2>Your Next Favourite Moment Awaits.</h2>
    <p>Explore our menu and make Musafir Café part of your journey.</p>
    <a href="<%= context %>/menu">Explore Our Menu →</a>
</section>

<footer class="footer">
    <strong>Musafir Café</strong>
    <p>Good Food. Warm Moments. Beautiful Journeys.</p>

    <p>
        <a href="<%= context %>/">Home</a>
        <a href="<%= context %>/menu">Menu</a>
        <a href="<%= context %>/about.jsp">About</a>
        <a href="<%= context %>/contact.jsp">Contact</a>
    </p>

    <p>© 2026 Musafir Café. All Rights Reserved.</p>
</footer>

</body>
</html>
