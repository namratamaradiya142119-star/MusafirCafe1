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
    <title>Contact Us | Musafir Café</title>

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

        body {
            background: var(--ivory);
            color: var(--espresso);
            font-family: 'Poppins', sans-serif;
        }

        .navbar {
            background: var(--espresso);
            padding: 19px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            color: var(--white);
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: 700;
        }

        .logo span {
            color: var(--champagne);
        }

        .navbar-links {
            display: flex;
            flex-wrap: wrap;
            gap: 23px;
        }

        .navbar a {
            color: var(--white);
            text-decoration: none;
            font-size: 13px;
            transition: 0.3s;
        }

        .navbar a:hover {
            color: var(--champagne);
        }

        .hero {
            background:
                linear-gradient(rgba(36,25,20,.78), rgba(36,25,20,.82)),
                url('https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=1500')
                center/cover;
            min-height: 320px;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: var(--white);
            padding: 45px 20px;
        }

        .hero-content {
            max-width: 750px;
        }

        .eyebrow {
            color: var(--champagne);
            font-size: 11px;
            letter-spacing: 4px;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .hero h1 {
            font-family: 'Playfair Display', serif;
            font-size: 49px;
            margin-bottom: 13px;
        }

        .hero p {
            color: var(--taupe);
            line-height: 1.9;
            font-size: 14px;
        }

        .gold-line {
            width: 60px;
            height: 3px;
            background: var(--champagne);
            margin: 20px auto 0;
        }

        .container {
            max-width: 1120px;
            margin: auto;
            padding: 70px 25px;
        }

        .heading {
            text-align: center;
            margin-bottom: 42px;
        }

        .heading span {
            color: var(--mocha);
            font-size: 11px;
            letter-spacing: 3px;
            font-weight: 700;
        }

        .heading h2 {
            font-family: 'Playfair Display', serif;
            font-size: 37px;
            color: var(--coffee);
            margin-top: 10px;
        }

        .heading p {
            max-width: 650px;
            margin: 12px auto 0;
            color: var(--mocha);
            font-size: 13px;
            line-height: 1.9;
        }

        .contact-grid {
            display: grid;
            grid-template-columns: 0.9fr 1.1fr;
            gap: 28px;
            align-items: stretch;
        }

        .info-card {
            background: var(--espresso);
            color: var(--white);
            padding: 35px;
            border-radius: 13px;
            box-shadow: 0 10px 28px rgba(36,25,20,.12);
        }

        .info-card h3,
        .form-card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 26px;
            margin-bottom: 25px;
        }

        .info-card h3 {
            color: var(--champagne);
        }

        .info-item {
            margin-bottom: 25px;
            padding-bottom: 19px;
            border-bottom: 1px solid rgba(216,203,185,.18);
        }

        .info-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .info-item strong {
            display: block;
            color: var(--champagne);
            margin-bottom: 7px;
            font-size: 13px;
        }

        .info-item p {
            color: var(--taupe);
            font-size: 12px;
            line-height: 1.9;
            overflow-wrap: anywhere;
        }

        .form-card {
            background: var(--white);
            padding: 35px;
            border-radius: 13px;
            box-shadow: 0 8px 28px rgba(36,25,20,.06);
            border: 1px solid rgba(128,99,79,.12);
        }

        .form-card h3 {
            color: var(--coffee);
        }

        .form-intro {
            color: var(--mocha);
            font-size: 12px;
            margin-top: -15px;
            margin-bottom: 24px;
            line-height: 1.8;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--coffee);
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 13px;
            border: 1px solid var(--taupe);
            border-radius: 7px;
            outline: none;
            font-family: 'Poppins', sans-serif;
            font-size: 12px;
            background: #FFFEFC;
            color: var(--espresso);
            transition: 0.2s;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            border-color: var(--champagne);
            box-shadow: 0 0 0 3px rgba(197,161,107,.15);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 125px;
        }

        .submit-btn {
            background: var(--coffee);
            color: var(--white);
            border: 1px solid var(--coffee);
            padding: 14px 30px;
            border-radius: 7px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            font-size: 13px;
            transition: 0.3s;
        }

        .submit-btn:hover {
            background: var(--champagne);
            color: var(--espresso);
            border-color: var(--champagne);
        }

        .note {
            color: var(--mocha);
            font-size: 11px;
            margin-top: 15px;
            line-height: 1.8;
        }

        .team-section {
            background: #EDE5D9;
            padding: 75px 25px;
        }

        .team-container {
            max-width: 1120px;
            margin: auto;
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 23px;
        }

        .team-card {
            background: var(--white);
            border: 1px solid #E4D8C8;
            border-radius: 12px;
            padding: 32px 22px;
            text-align: center;
            transition: 0.3s;
            box-shadow: 0 5px 20px rgba(36,25,20,.04);
        }

        .team-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 28px rgba(36,25,20,.09);
            border-color: var(--champagne);
        }

        .team-avatar {
            width: 68px;
            height: 68px;
            margin: 0 auto 18px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            background: var(--espresso);
            color: var(--champagne);
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            border: 3px solid var(--champagne);
        }

        .team-card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 21px;
            color: var(--coffee);
            margin-bottom: 8px;
        }

        .team-role {
            color: var(--mocha);
            font-size: 11px;
            margin-bottom: 18px;
        }

        .team-card a {
            display: inline-block;
            color: var(--coffee);
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            padding: 10px 13px;
            border: 1px solid var(--champagne);
            border-radius: 6px;
            transition: 0.3s;
            overflow-wrap: anywhere;
        }

        .team-card a:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .team-caption {
            text-align: center;
            color: var(--mocha);
            font-size: 12px;
            line-height: 1.8;
            margin-top: 28px;
        }

        .closing-section {
            text-align: center;
            padding: 65px 20px;
        }

        .closing-section h2 {
            font-family: 'Playfair Display', serif;
            font-size: 33px;
            color: var(--coffee);
            margin-bottom: 12px;
        }

        .closing-section p {
            color: var(--mocha);
            font-size: 13px;
            line-height: 1.9;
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

        @media(max-width: 800px) {
            .contact-grid {
                grid-template-columns: 1fr;
            }

            .team-grid {
                grid-template-columns: 1fr 1fr;
            }

            .hero h1 {
                font-size: 41px;
            }
        }

        @media(max-width: 600px) {
            .navbar {
                justify-content: center;
                text-align: center;
            }

            .navbar-links {
                justify-content: center;
                gap: 13px;
            }

            .hero h1 {
                font-size: 35px;
            }

            .heading h2 {
                font-size: 30px;
            }

            .team-grid {
                grid-template-columns: 1fr;
            }

            .info-card,
            .form-card {
                padding: 25px;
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

        <a href="<%=context%>/">Home</a>

        <a href="<%=context%>/menu">Menu</a>

        <a href="<%=context%>/about.jsp">About</a>

        <a href="<%=context%>/#gallery">Gallery</a>

        <a href="<%=context%>/contact.jsp">Contact</a>

        <% if (isAdmin) { %>

            <a href="<%=context%>/admin/dashboard">
                Admin Dashboard
            </a>

            <a href="<%=context%>/admin/menu">
                Manage Menu
            </a>

            <a href="<%=context%>/admin/orders">
                Manage Orders
            </a>

            <a href="<%=context%>/logout">
                Logout
            </a>

        <% } else if (isCustomer) { %>

            <a href="<%=context%>/my-orders">
                My Orders
            </a>

            <a href="<%=context%>/cart">
                My Cart
            </a>

            <a href="<%=context%>/logout">
                Logout
            </a>

        <% } else { %>

            <a href="<%=context%>/login.jsp">
                Login
            </a>

            <a href="<%=context%>/register.jsp">
                Register
            </a>

            <a href="<%=context%>/menu">
                Order Online
            </a>

        <% } %>

    </div>

</nav>

<section class="hero">
    <div class="hero-content">
        <div class="eyebrow">WE WOULD LOVE TO HEAR FROM YOU</div>
        <h1>Let's Connect.</h1>
        <p>
            Questions, feedback, or simply want to say hello?
            We would be delighted to connect with you.
        </p>
        <div class="gold-line"></div>
    </div>
</section>

<section class="container">

    <div class="heading">
        <span>CONTACT MUSAFIR CAFÉ</span>
        <h2>We Are Here for You</h2>
        <p>
            Your thoughts matter to us. Explore our contact information
            and get in touch with the team behind Musafir Café.
        </p>
    </div>

    <div class="contact-grid">

        <div class="info-card">

            <h3>Contact Information</h3>

            <div class="info-item">
                <strong>Our Café</strong>
                <p>Musafir Café</p>
                <p>A Taste Worth Travelling For.</p>
            </div>

            <div class="info-item">
                <strong>Location</strong>
                <p>Visit our café and enjoy a warm experience.</p>
            </div>

            <div class="info-item">
                <strong>Email</strong>
                <p>Contact details can be added here.</p>
            </div>

            <div class="info-item">
                <strong>Opening Hours</strong>
                <p>Monday – Sunday</p>
                <p>Please check with the café for current timings.</p>
            </div>

        </div>

        <div class="form-card">

            <h3>Send Us a Message</h3>

            <p class="form-intro">
                Have a question or suggestion? Write a message below.
            </p>

            <form onsubmit="alert('Thank you for your message! This is a demo form and your message has not been sent.'); return false;">

                <div class="form-group">
                    <label for="name">Your Name</label>
                    <input type="text" id="name" name="name"
                           placeholder="Enter your name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email"
                           placeholder="Enter your email" required>
                </div>

                <div class="form-group">
                    <label for="subject">Subject</label>
                    <input type="text" id="subject" name="subject"
                           placeholder="Enter subject" required>
                </div>

                <div class="form-group">
                    <label for="message">Your Message</label>
                    <textarea id="message" name="message"
                              placeholder="Write your message..."
                              required></textarea>
                </div>

                <button type="submit" class="submit-btn">
                    Send Message →
                </button>

                <p class="note">
                    Demonstration form only. Messages are not stored
                    or sent to an email address.
                </p>

            </form>

        </div>

    </div>

</section>

<section class="team-section">

    <div class="team-container">

        <div class="heading">
            <span>THE PEOPLE BEHIND THE PROJECT</span>
            <h2>Meet Our Project Team</h2>
            <p>
                Musafir Café is brought to life through the ideas,
                creativity, and teamwork of our student development team.
            </p>
        </div>

        <div class="team-grid">

            <div class="team-card">
                <div class="team-avatar">N</div>
                <h3>Namrata Maradiya</h3>
                <p class="team-role">Student Project Team</p>
                <a href="tel:92500103036"> 92500103036</a>
            </div>

            <div class="team-card">
                <div class="team-avatar">N</div>
                <h3>Nandani Mandaliya</h3>
                <p class="team-role">Student Project Team</p>
                <a href="tel:92500103009"> 92500103009</a>
            </div>

            <div class="team-card">
                <div class="team-avatar">S</div>
                <h3>Shilva Thaker</h3>
                <p class="team-role">Student Project Team</p>
                <a href="tel:92500103011"> 92500103011</a>
            </div>

        </div>

        <p class="team-caption">
            Student development team — Musafir Café Project.
        </p>

    </div>

</section>

<section class="closing-section">
    <h2>Thank You for Visiting Musafir Café.</h2>
    <p>
        Every connection begins with a hello.<br>
        We hope to be a part of your next beautiful journey.
    </p>
</section>

<footer class="footer">

    <strong>Musafir Café</strong>
    <p>Good Food. Warm Moments. Beautiful Journeys.</p>
    <p>© 2026 Musafir Café. All Rights Reserved.</p>

</footer>

</body>
</html>