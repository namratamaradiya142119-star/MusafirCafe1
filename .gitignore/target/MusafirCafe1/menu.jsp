
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Locale"%>
<%@page import="com.musafir.cafe.model.MenuItem"%>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    String context = request.getContextPath();

    String role = (String) session.getAttribute("role");
    boolean loggedIn = session.getAttribute("userId") != null;
    boolean admin = loggedIn && "ADMIN".equalsIgnoreCase(role);

    List<MenuItem> menuItems =
            (List<MenuItem>) request.getAttribute("menuItems");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Our Menu | Musafir Café</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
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
    font-family: 'DM Sans', sans-serif;
    background: var(--ivory);
    color: var(--espresso);
}

a {
    text-decoration: none;
    transition: .3s;
}

/* NAVIGATION */

header {
    background: var(--espresso);
    padding: 18px 6%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 25px;
    position: sticky;
    top: 0;
    z-index: 1000;
    box-shadow: 0 4px 18px rgba(0,0,0,.18);
}

.logo {
    color: var(--ivory);
    font-family: 'Playfair Display', serif;
    font-size: 28px;
    font-weight: bold;
    white-space: nowrap;
}

.logo span {
    color: var(--champagne);
}

nav {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    flex-wrap: wrap;
    gap: 20px;
}

nav a {
    color: var(--white);
    font-size: 12px;
    font-weight: 600;
    white-space: nowrap;
}

nav a:hover {
    color: var(--champagne);
}

nav .cart-link {
    background: var(--champagne);
    color: var(--espresso);
    padding: 11px 19px;
    border-radius: 25px;
}

nav .cart-link:hover {
    background: var(--ivory);
    color: var(--espresso);
}

/* PAGE HEADING */

.page-heading {
    text-align: center;
    padding: 95px 20px 80px;
    background:
        linear-gradient(rgba(36,25,20,.83), rgba(36,25,20,.88)),
        url('https://images.unsplash.com/photo-1442512595331-e89e73853f31?auto=format&fit=crop&w=1800&q=85');
    background-size: cover;
    background-position: center;
    color: var(--ivory);
}

.eyebrow {
    color: var(--champagne);
    text-transform: uppercase;
    letter-spacing: 4px;
    font-size: 12px;
    font-weight: bold;
}

.page-heading h1 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(38px, 5vw, 58px);
    margin: 17px 0;
}

.page-heading p {
    color: #E5D8C8;
    line-height: 1.8;
    font-size: 15px;
}

.heading-line {
    width: 65px;
    height: 3px;
    background: var(--champagne);
    margin: 22px auto 0;
    border-radius: 5px;
}

/* MENU */

.menu-section {
    max-width: 1300px;
    margin: auto;
    padding: 75px 30px 95px;
}

.section-intro {
    text-align: center;
    margin-bottom: 42px;
}

.section-intro h2 {
    font-family: 'Playfair Display', serif;
    font-size: 32px;
    color: var(--espresso);
    margin-bottom: 10px;
}

.section-intro p {
    color: var(--mocha);
    font-size: 14px;
}

.menu-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 30px;
}

.menu-card {
    background: var(--white);
    border: 1px solid #E8DFD3;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 6px 22px rgba(36,25,20,.07);
    transition: .3s;
}

.menu-card:hover {
    transform: translateY(-7px);
    box-shadow: 0 15px 32px rgba(36,25,20,.14);
}

.image-container {
    width: 100%;
    height: 220px;
    position: relative;
    background: #E9E1D5;
    overflow: hidden;
}

.food-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
    transition: transform .5s;
}

.menu-card:hover .food-image {
    transform: scale(1.05);
}

.image-placeholder {
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    flex-direction: column;
    gap: 10px;
    background: #E9E1D5;
    color: var(--mocha);
    text-align: center;
    padding: 15px;
}

.placeholder-icon {
    font-size: 38px;
}

.image-placeholder p {
    font-size: 13px;
}

.food-details {
    padding: 23px;
}

.food-details h3 {
    font-family: 'Playfair Display', serif;
    font-size: 22px;
    color: var(--espresso);
    margin-bottom: 10px;
}

.description {
    color: var(--mocha);
    font-size: 13px;
    line-height: 1.7;
    min-height: 44px;
}

.price {
    color: #9A713E;
    font-size: 21px;
    font-weight: bold;
    margin: 17px 0;
}

.quantity-label {
    font-size: 12px;
    color: var(--mocha);
    margin-bottom: 9px;
    font-weight: 600;
}

.card-actions {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
}

.quantity-control {
    display: flex;
    align-items: center;
    border: 1px solid var(--taupe);
    border-radius: 25px;
    overflow: hidden;
    flex-shrink: 0;
}

.quantity-control button {
    width: 34px;
    height: 38px;
    border: none;
    background: #F0E9DE;
    color: var(--espresso);
    font-size: 20px;
    cursor: pointer;
}

.quantity-control button:hover {
    background: var(--champagne);
}

.quantity-control input {
    width: 38px;
    height: 38px;
    border: none;
    outline: none;
    text-align: center;
    font-size: 14px;
    font-weight: bold;
    color: var(--espresso);
    background: var(--white);
}

.add-button {
    flex: 1;
    border: none;
    border-radius: 25px;
    padding: 12px 10px;
    background: var(--deep-coffee);
    color: var(--ivory);
    font-family: 'DM Sans', sans-serif;
    font-size: 12px;
    font-weight: bold;
    cursor: pointer;
    transition: .3s;
}

.add-button:hover {
    background: var(--champagne);
    color: var(--espresso);
}

.empty-menu {
    text-align: center;
    padding: 65px 25px;
    background: var(--white);
    border: 1px solid var(--taupe);
    border-radius: 15px;
    color: var(--mocha);
}

.empty-menu .empty-icon {
    font-size: 42px;
    margin-bottom: 15px;
}

.empty-menu h2 {
    font-family: 'Playfair Display', serif;
    color: var(--espresso);
    margin-bottom: 12px;
    font-size: 27px;
}

.empty-menu p {
    font-size: 14px;
    line-height: 1.7;
}

/* FOOTER */

footer {
    background: var(--espresso);
    color: var(--ivory);
    padding: 40px 7% 25px;
}

.footer-content {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
    gap: 30px;
    margin-bottom: 30px;
}

footer h3 {
    font-family: 'Playfair Display', serif;
    color: var(--champagne);
    margin-bottom: 12px;
    font-size: 20px;
}

footer p,
footer a {
    color: #D6C9BC;
    font-size: 13px;
    line-height: 2;
}

footer a:hover {
    color: var(--champagne);
}

.footer-bottom {
    border-top: 1px solid rgba(255,255,255,.15);
    text-align: center;
    padding-top: 20px;
    font-size: 12px;
    color: #B9A99A;
    line-height: 2;
}

/* RESPONSIVE */

@media(max-width: 1050px) {
    header {
        flex-direction: column;
        gap: 15px;
    }

    nav {
        justify-content: center;
    }
}

@media(max-width: 650px) {
    .page-heading {
        padding: 65px 18px;
    }

    .menu-section {
        padding: 50px 18px 65px;
    }

    .menu-grid {
        grid-template-columns: 1fr;
    }
}

@media(max-width: 450px) {
    nav {
        gap: 12px;
    }

    nav a {
        font-size: 11px;
    }

    .logo {
        font-size: 26px;
    }
}
</style>
</head>

<body>

<header>

    <div class="logo">Musafir <span>Café.</span></div>

    <nav>
        <a href="<%=context%>/">Home</a>
        <a href="<%=context%>/menu">Menu</a>
        <a href="<%=context%>/about.jsp">About</a>
        <a href="<%=context%>/index.jsp#gallery">Gallery</a>
        <a href="<%=context%>/contact.jsp">Contact</a>

        <% if (!loggedIn) { %>

            <a href="<%=context%>/login.jsp">Login</a>
            <a href="<%=context%>/register.jsp">Register</a>

        <% } else if (admin) { %>

            <a href="<%=context%>/admin/dashboard">Admin Dashboard</a>
            <a href="<%=context%>/logout">Logout</a>

        <% } else { %>

            <a href="<%=context%>/my-orders">My Orders</a>
            <a href="<%=context%>/cart" class="cart-link">My Cart</a>
            <a href="<%=context%>/logout">Logout</a>

        <% } %>
    </nav>

</header>

<section class="page-heading">

    <div class="eyebrow">Freshly Prepared For You</div>
    <h1>Explore Our Menu</h1>
    <p>Discover your favourites and make every meal memorable.</p>
    <div class="heading-line"></div>

</section>

<main class="menu-section">

    <div class="section-intro">
        <h2>Something Special Awaits</h2>
        <p>From comforting coffee to delicious meals, find your favourite.</p>
    </div>

    <% if (menuItems == null || menuItems.isEmpty()) { %>

        <div class="empty-menu">
            <div class="empty-icon">☕</div>
            <h2>Our Menu Is Being Updated</h2>
            <p>No available food items were found. Please check again later.</p>
        </div>

    <% } else { %>

        <div class="menu-grid">

            <% for (MenuItem item : menuItems) {
                if (item == null) continue;

                int itemId = item.getItemId();
                String itemName = escapeHtml(item.getItemName());
                String description = escapeHtml(item.getDescription());
                String imageUrl = item.getImageUrl();

                boolean hasImage = imageUrl != null &&
                                   !imageUrl.trim().isEmpty();
            %>

                <div class="menu-card">

                    <div class="image-container">

                        <% if (hasImage) { %>

                            <img
                                class="food-image"
                                src="<%=escapeHtml(imageUrl)%>"
                                alt="<%=itemName%>"
                                loading="lazy"
                                onerror="showImagePlaceholder(this)">

                            <div class="image-placeholder" style="display:none;">
                                <span class="placeholder-icon">☕</span>
                                <p>Photo coming soon</p>
                            </div>

                        <% } else { %>

                            <div class="image-placeholder">
                                <span class="placeholder-icon">☕</span>
                                <p>Photo coming soon</p>
                            </div>

                        <% } %>

                    </div>

                    <div class="food-details">

                        <h3><%=itemName%></h3>

                        <p class="description"><%=description%></p>

                        <div class="price">
                            ₹<%=String.format(Locale.US, "%.2f", item.getPrice())%>
                        </div>

                        <form action="<%=context%>/cart" method="post">

                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="itemId" value="<%=itemId%>">

                            <div class="quantity-label">Select quantity</div>

                            <div class="card-actions">

                                <div class="quantity-control">

                                    <button type="button"
                                            aria-label="Decrease quantity"
                                            onclick="changeQuantity(<%=itemId%>, -1)">
                                        −
                                    </button>

                                    <input
                                        type="number"
                                        id="quantity-<%=itemId%>"
                                        name="quantity"
                                        value="1"
                                        min="1"
                                        max="99"
                                        required>

                                    <button type="button"
                                            aria-label="Increase quantity"
                                            onclick="changeQuantity(<%=itemId%>, 1)">
                                        +
                                    </button>

                                </div>

                                <button type="submit" class="add-button">
                                    Add to Cart
                                </button>

                            </div>

                        </form>

                    </div>

                </div>

            <% } %>

        </div>

    <% } %>

</main>

<footer>

    <div class="footer-content">

        <div>
            <h3>Musafir Café.</h3>
            <p>A place for coffee, conversations and great food.</p>
        </div>

        <div>
            <h3>Explore</h3>
            <p>
                <a href="<%=context%>/">Home</a><br>
                <a href="<%=context%>/menu">Our Menu</a><br>
                <a href="<%=context%>/about.jsp">Our Story</a><br>
                <a href="<%=context%>/index.jsp#gallery">Gallery</a><br>
                <a href="<%=context%>/contact.jsp">Contact Us</a>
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
                    <a href="<%=context%>/logout">Logout</a>
                <% } else { %>
                    <a href="<%=context%>/my-orders">My Orders</a><br>
                    <a href="<%=context%>/cart">My Cart</a><br>
                    <a href="<%=context%>/logout">Logout</a>
                <% } %>
            </p>
        </div>

        <div>
            <h3>Opening Hours</h3>
            <p>Every Day<br>9:00 AM – 10:00 PM</p>
        </div>

    </div>

    <div class="footer-bottom">
        © 2026 Musafir Café. All Rights Reserved.
        <br>
        A place for coffee, conversations and great food.
    </div>

</footer>

<script>
function changeQuantity(itemId, change) {

    const quantityInput =
        document.getElementById("quantity-" + itemId);

    let quantity = parseInt(quantityInput.value, 10);

    if (isNaN(quantity)) {
        quantity = 1;
    }

    quantity += change;

    if (quantity < 1) quantity = 1;
    if (quantity > 99) quantity = 99;

    quantityInput.value = quantity;
}

function showImagePlaceholder(image) {

    image.style.display = "none";

    const placeholder = image.nextElementSibling;

    if (placeholder) {
        placeholder.style.display = "flex";
    }
}
</script>

</body>
</html>
