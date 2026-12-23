
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String context = request.getContextPath();
    String role = (String) session.getAttribute("role");
    boolean loggedIn = session.getAttribute("userId") != null;
    boolean admin = loggedIn && "ADMIN".equalsIgnoreCase(role);
    boolean customer = loggedIn && !admin;

    String menuUrl = context + "/menu";
    String aboutUrl = context + "/about.jsp";
    String contactUrl = context + "/contact.jsp";
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Musafir Café | A Taste Worth Travelling For</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
    scroll-padding-top: 90px;
}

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

body {
    font-family: 'DM Sans', sans-serif;
    background: var(--ivory);
    color: var(--espresso);
    overflow-x: hidden;
}

a {
    transition: all .3s ease;
    text-decoration: none;
}

/* NAVIGATION */

header {
    background: var(--espresso);
    padding: 16px 4%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 15px 25px;
    position: sticky;
    top: 0;
    z-index: 1000;
    box-shadow: 0 4px 20px rgba(0,0,0,.15);
}

.logo {
    color: var(--ivory);
    font-family: 'Playfair Display', serif;
    font-size: 28px;
    font-weight: 700;
    white-space: nowrap;
    flex-shrink: 0;
}

.logo span {
    color: var(--champagne);
}

nav {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-wrap: wrap;
    gap: 12px 17px;
    flex: 1 1 650px;
    min-width: 0;
}

nav a {
    color: #EAE0D5;
    font-size: 12px;
    font-weight: 600;
    white-space: nowrap;
    display: inline-block;
}

nav a:hover {
    color: var(--champagne);
}

nav .nav-order {
    background: var(--champagne);
    color: var(--espresso);
    padding: 10px 15px;
    border-radius: 4px;
}

nav .nav-order:hover {
    background: var(--ivory);
    color: var(--espresso);
}

/* HERO WITH ROTATING BACKGROUNDS */

.hero {
    min-height: 690px;
    position: relative;
    isolation: isolate;
    display: flex;
    align-items: center;
    padding: 90px 8%;
    overflow: hidden;
    background: var(--espresso);
}

.hero-slide {
    position: absolute;
    inset: 0;
    z-index: -1;
    background-size: cover;
    background-position: center;
    opacity: 0;
    animation: heroSlideshow 18s infinite;
}

.hero-slide:nth-child(1) {
    background-image:
        linear-gradient(90deg,
        rgba(36,25,20,.97) 0%,
        rgba(36,25,20,.82) 48%,
        rgba(36,25,20,.30) 100%),
        url('https://images.unsplash.com/photo-1445116572660-236099ec97a0?auto=format&fit=crop&w=1800&q=90');
    animation-delay: 0s;
}

.hero-slide:nth-child(2) {
    background-image:
        linear-gradient(90deg,
        rgba(36,25,20,.97) 0%,
        rgba(36,25,20,.82) 48%,
        rgba(36,25,20,.30) 100%),
        url('https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1800&q=90');
    animation-delay: 6s;
}

.hero-slide:nth-child(3) {
    background-image:
        linear-gradient(90deg,
        rgba(36,25,20,.97) 0%,
        rgba(36,25,20,.82) 48%,
        rgba(36,25,20,.30) 100%),
        url('https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?auto=format&fit=crop&w=1800&q=90');
    animation-delay: 12s;
}

@keyframes heroSlideshow {
    0% { opacity: 0; }
    5% { opacity: 1; }
    30% { opacity: 1; }
    38% { opacity: 0; }
    100% { opacity: 0; }
}

.hero-content {
    max-width: 650px;
    color: var(--white);
    position: relative;
    z-index: 1;
}

.hero-tag {
    color: var(--champagne);
    text-transform: uppercase;
    letter-spacing: 5px;
    font-size: 12px;
    font-weight: 700;
}

.hero h1 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(45px, 6vw, 76px);
    line-height: 1.13;
    margin: 27px 0;
}

.hero h1 span {
    color: var(--champagne);
}

.hero p {
    color: #E2D8CD;
    font-size: 15px;
    line-height: 2;
    max-width: 510px;
    margin-bottom: 35px;
}

.hero-buttons {
    display: flex;
    gap: 16px;
    flex-wrap: wrap;
}

.btn {
    display: inline-block;
    padding: 15px 29px;
    font-size: 13px;
    font-weight: 700;
}

.btn-primary {
    background: var(--champagne);
    color: var(--espresso);
}

.btn-primary:hover {
    background: var(--ivory);
    transform: translateY(-3px);
}

.btn-outline {
    border: 1px solid rgba(255,255,255,.7);
    color: var(--white);
}

.btn-outline:hover {
    background: var(--ivory);
    color: var(--espresso);
}

/* COMMON SECTIONS */

.section-label {
    color: var(--mocha);
    font-size: 11px;
    letter-spacing: 4px;
    text-transform: uppercase;
    font-weight: 700;
}

.intro {
    text-align: center;
    padding: 105px 20px;
    max-width: 900px;
    margin: auto;
}

.intro h2,
.section-heading h2 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(32px, 4vw, 46px);
    margin: 20px 0;
    color: var(--espresso);
}

.intro p {
    color: var(--mocha);
    line-height: 2;
    font-size: 14px;
}

.featured,
.gallery {
    padding: 90px 7%;
    background: #EAE2D6;
}

.section-heading {
    text-align: center;
    margin-bottom: 50px;
}

.section-heading p {
    color: var(--mocha);
    font-size: 14px;
}

.food-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: 27px;
    max-width: 1200px;
    margin: auto;
}

.food-card {
    background: var(--ivory);
    overflow: hidden;
    box-shadow: 0 8px 25px rgba(36,25,20,.07);
    transition: .35s;
}

.food-card:hover {
    transform: translateY(-9px);
    box-shadow: 0 16px 35px rgba(36,25,20,.15);
}

.food-card img {
    width: 100%;
    height: 235px;
    object-fit: cover;
    display: block;
    transition: .5s;
}

.food-card:hover img {
    transform: scale(1.04);
}

.food-info {
    padding: 25px 20px;
    text-align: center;
}

.food-info h3 {
    font-family: 'Playfair Display', serif;
    font-size: 21px;
    margin-bottom: 12px;
}

.food-info p {
    color: var(--mocha);
    font-size: 13px;
    line-height: 1.8;
}

.food-info span {
    display: block;
    color: #956F3F;
    margin-top: 17px;
    font-weight: 700;
}

/* EXPERIENCE */

.experience {
    padding: 105px 8%;
    background: var(--coffee);
    color: var(--white);
    text-align: center;
}

.experience .section-label {
    color: var(--champagne);
}

.experience h2 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(33px, 4vw, 46px);
    margin: 23px 0;
}

.experience p {
    max-width: 700px;
    margin: auto;
    line-height: 2;
    font-size: 14px;
    color: #DED1C3;
}

.experience .btn {
    margin-top: 35px;
}

/* WHY US */

.why-us {
    padding: 100px 7%;
    text-align: center;
}

.features {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
    max-width: 1150px;
    margin: 50px auto 0;
}

.feature-card {
    padding: 38px 23px;
    background: var(--white);
    border: 1px solid var(--taupe);
    border-bottom: 3px solid var(--champagne);
    transition: .3s;
}

.feature-card:hover {
    transform: translateY(-7px);
    box-shadow: 0 12px 30px rgba(36,25,20,.08);
}

.feature-icon {
    font-size: 34px;
    margin-bottom: 20px;
}

.feature-card h3 {
    font-family: 'Playfair Display', serif;
    margin-bottom: 13px;
    font-size: 21px;
}

.feature-card p {
    color: var(--mocha);
    font-size: 13px;
    line-height: 1.8;
}

/* GALLERY */

.gallery-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 18px;
    max-width: 1200px;
    margin: auto;
}

.gallery-grid img {
    width: 100%;
    height: 280px;
    object-fit: cover;
    transition: .35s;
}

.gallery-grid img:hover {
    transform: scale(1.025);
    box-shadow: 0 10px 25px rgba(36,25,20,.18);
}

/* FOOTER */

footer {
    background: var(--espresso);
    color: var(--white);
    padding: 65px 7% 25px;
}

.footer-content {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 40px;
    margin-bottom: 45px;
}

footer h3 {
    font-family: 'Playfair Display', serif;
    color: var(--champagne);
    font-size: 22px;
    margin-bottom: 20px;
}

footer p,
footer a {
    color: #D6C9BC;
    font-size: 13px;
    line-height: 2.2;
}

footer a:hover {
    color: var(--champagne);
}

.footer-bottom {
    border-top: 1px solid rgba(255,255,255,.15);
    padding-top: 25px;
    text-align: center;
    color: #B9A99A;
    font-size: 12px;
    line-height: 2;
}

/* RESPONSIVE */

@media(max-width: 1050px) {
    header {
        flex-direction: column;
        justify-content: center;
        gap: 15px;
        padding: 16px 3%;
    }

    nav {
        width: 100%;
        flex: 1 1 auto;
        justify-content: center;
        gap: 12px 18px;
    }
}

@media(max-width: 768px) {
    .hero {
        min-height: 570px;
        padding: 65px 7%;
    }

    .hero h1 {
        font-size: 46px;
    }

    .gallery-grid {
        grid-template-columns: 1fr 1fr;
    }

    .gallery-grid img {
        height: 190px;
    }

    header {
        position: relative;
    }

    nav {
        gap: 12px 15px;
    }
}

@media(max-width: 450px) {
    .logo {
        font-size: 26px;
    }

    nav {
        gap: 12px;
        justify-content: center;
    }

    nav a {
        font-size: 12px;
    }

    .hero h1 {
        font-size: 39px;
    }

    .hero p {
        font-size: 13px;
    }

    .hero-buttons {
        flex-direction: column;
        align-items: flex-start;
    }

    .gallery-grid {
        grid-template-columns: 1fr;
    }

    .gallery-grid img {
        height: 230px;
    }
}

@media(prefers-reduced-motion: reduce) {
    html {
        scroll-behavior: auto;
    }

    .hero-slide {
        animation: none;
    }

    .hero-slide:first-child {
        opacity: 1;
    }

    * {
        transition-duration: .01ms !important;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">Musafir <span>Café.</span></div>

    <nav>
        <a href="<%=context%>/">Home</a>
        <a href="<%=menuUrl%>">Menu</a>
        <a href="<%=aboutUrl%>">About</a>
        <a href="<%=context%>/index.jsp#gallery">Gallery</a>
        <a href="<%=contactUrl%>">Contact</a>

        <% if (!loggedIn) { %>
            <a href="<%=context%>/login.jsp">Login</a>
            <a href="<%=context%>/register.jsp">Register</a>
        <% } else if (admin) { %>
            <a href="<%=context%>/admin/dashboard">Dashboard</a>
            <a href="<%=context%>/admin/menu">Manage Menu</a>
            <a href="<%=context%>/admin/orders">Manage Orders</a>
            <a href="<%=context%>/logout">Logout</a>
        <% } else { %>
            <a href="<%=context%>/my-orders">My Orders</a>
            <a href="<%=context%>/cart">My Cart</a>
            <a href="<%=context%>/logout">Logout</a>
        <% } %>

        <a href="<%=menuUrl%>" class="nav-order">Order Online</a>
    </nav>
</header>

<section class="hero">

    <div class="hero-slide" aria-hidden="true"></div>
    <div class="hero-slide" aria-hidden="true"></div>
    <div class="hero-slide" aria-hidden="true"></div>

    <div class="hero-content">

        <div class="hero-tag">Welcome to Musafir Café</div>

        <h1>
            Every Journey<br>
            Deserves a <span>Good Coffee.</span>
        </h1>

        <p>
            Discover a place where delicious food, freshly brewed coffee
            and beautiful moments come together.
            Your favourite café experience starts here.
        </p>

        <div class="hero-buttons">
            <a href="<%=menuUrl%>" class="btn btn-primary">
                Explore Our Menu →
            </a>

            <a href="<%=aboutUrl%>" class="btn btn-outline">
                Discover Our Story
            </a>
        </div>

    </div>
</section>

<section class="intro" id="about">

    <div class="section-label">The Musafir Experience</div>

    <h2>A Little Escape From The Everyday</h2>

    <p>
        At Musafir Café, every cup tells a story and every dish
        brings people together. From comforting coffee to delicious
        meals and delightful desserts, we create moments worth
        remembering.
    </p>

</section>

<section class="featured">

    <div class="section-heading">
        <div class="section-label">Our Selection</div>
        <h2>Made To Be Loved</h2>
        <p>Discover some of our café favourites.</p>
    </div>

    <div class="food-grid">

        <div class="food-card">
            <img src="https://images.unsplash.com/photo-1570968915860-54d5c301fa9f?auto=format&fit=crop&w=900&q=85"
                 alt="Cappuccino coffee" loading="lazy">
            <div class="food-info">
                <h3>Classic Cappuccino</h3>
                <p>Rich espresso topped with smooth, creamy milk foam.</p>
                <span>From ₹149</span>
            </div>
        </div>

        <div class="food-card">
            <img src="https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=85"
                 alt="Italian pasta" loading="lazy">
            <div class="food-info">
                <h3>Italian Pasta</h3>
                <p>A delicious pasta experience with rich flavours.</p>
                <span>From ₹249</span>
            </div>
        </div>

        <div class="food-card">
            <img src="https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=900&q=85"
                 alt="Gourmet pizza" loading="lazy">
            <div class="food-info">
                <h3>Signature Pizza</h3>
                <p>A delightful combination of cheese and fresh toppings.</p>
                <span>From ₹299</span>
            </div>
        </div>

        <div class="food-card">
            <img src="https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=85"
                 alt="Chocolate brownie" loading="lazy">
            <div class="food-info">
                <h3>Chocolate Brownie</h3>
                <p>A rich chocolate treat for your sweet cravings.</p>
                <span>From ₹129</span>
            </div>
        </div>

    </div>
</section>

<section class="experience">

    <div class="section-label">Your Table Is Waiting</div>

    <h2>Good Food. Great Company.</h2>

    <p>
        Whether you're catching up with friends, enjoying some
        peaceful time or simply craving your favourite coffee,
        Musafir Café is the place to be.
    </p>

    <a href="<%=menuUrl%>" class="btn btn-primary">
        Order Your Favourites →
    </a>

</section>

<section class="why-us">

    <div class="section-heading">
        <div class="section-label">Why Musafir Café</div>
        <h2>More Than Just A Café</h2>
        <p>A thoughtful experience in every little detail.</p>
    </div>

    <div class="features">

        <div class="feature-card">
            <div class="feature-icon">☕</div>
            <h3>Freshly Brewed</h3>
            <p>Enjoy comforting beverages prepared fresh for you.</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">🥗</div>
            <h3>Quality Ingredients</h3>
            <p>Delicious food made with care and attention.</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">🛎️</div>
            <h3>Easy Ordering</h3>
            <p>Explore our menu and place your order conveniently.</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">❤️</div>
            <h3>Made With Love</h3>
            <p>Every visit is an opportunity to create a special moment.</p>
        </div>

    </div>
</section>

<section class="gallery" id="gallery">

    <div class="section-heading">
        <div class="section-label">A Glimpse Inside</div>
        <h2>Moments At Musafir Café</h2>
    </div>

    <div class="gallery-grid">

        <img src="https://images.unsplash.com/photo-1442512595331-e89e73853f31?auto=format&fit=crop&w=900&q=85"
             alt="Freshly brewed coffee" loading="lazy">

        <img src="https://images.unsplash.com/photo-1493857671505-72967e2e2760?auto=format&fit=crop&w=900&q=85"
             alt="Cafe dining experience" loading="lazy">

        <img src="https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=900&q=85"
             alt="Coffee cup" loading="lazy">

    </div>
</section>

<footer>

    <div class="footer-content">

        <div>
            <h3>Musafir Café.</h3>
            <p>A place for coffee, conversations and unforgettable food experiences.</p>
        </div>

        <div>
            <h3>Explore</h3>
            <p>
                <a href="<%=context%>/">Home</a><br>
                <a href="<%=menuUrl%>">Our Menu</a><br>
                <a href="<%=aboutUrl%>">Our Story</a><br>
                <a href="<%=context%>/index.jsp#gallery">Gallery</a><br>
                <a href="<%=contactUrl%>">Contact Us</a>
            </p>
        </div>

        <div>
            <h3>Customer</h3>
            <p>
                <% if (!loggedIn) { %>
                    <a href="<%=context%>/login.jsp">Login</a><br>
                    <a href="<%=context%>/register.jsp">Register</a>
                <% } else if (admin) { %>
                    <a href="<%=context%>/admin/dashboard">Admin Dashboard</a><br>
                    <a href="<%=context%>/admin/menu">Manage Menu</a><br>
                    <a href="<%=context%>/admin/orders">Manage Orders</a><br>
                    <a href="<%=context%>/logout">Logout</a>
                <% } else { %>
                    <a href="<%=context%>/my-orders">My Orders</a><br>
                    <a href="<%=context%>/cart">My Cart</a><br>
                    <a href="<%=context%>/logout">Logout</a>
                <% } %>
            </p>
        </div>

        <div>
            <h3>Visit Us</h3>
            <p>
                Musafir Café<br>
                Opening Hours: 9:00 AM – 10:00 PM<br>
                <a href="<%=contactUrl%>">Contact Us</a>
            </p>
        </div>

    </div>

    <div class="footer-bottom">
        © 2026 Musafir Café. All Rights Reserved.
        <br>
        Designed with care for every coffee lover.
    </div>

</footer>

</body>
</html>
