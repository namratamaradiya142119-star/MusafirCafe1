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
<meta name="theme-color" content="#173b2c">
<title>Our Menu | Musafir Café</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

<style>
:root {
    --green: #183b2c;
    --green-deep: #10291f;
    --green-soft: #e8eee8;
    --gold: #c6a66b;
    --gold-dark: #9b7944;
    --cream: #f7f5ef;
    --paper: #fffefa;
    --ink: #202820;
    --muted: #747b72;
    --line: #e7e3d9;
    --shadow: 0 14px 38px rgba(25, 48, 35, .09);
}

* { margin: 0; padding: 0; box-sizing: border-box; }

html { scroll-behavior: smooth; }

body {
    font-family: 'DM Sans', sans-serif;
    color: var(--ink);
    background: var(--cream);
}

a { color: inherit; text-decoration: none; }

.site-header {
    position: sticky;
    top: 0;
    z-index: 100;
    background: rgba(19, 49, 36, .97);
    backdrop-filter: blur(12px);
    box-shadow: 0 5px 24px rgba(0,0,0,.12);
}

.nav-wrap {
    max-width: 1320px;
    min-height: 78px;
    margin: auto;
    padding: 14px 5%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 24px;
}

.brand {
    color: #fff;
    font-family: 'Playfair Display', serif;
    font-size: 27px;
    font-weight: 700;
    white-space: nowrap;
    letter-spacing: -.5px;
}

.brand span { color: var(--gold); }

.nav-links {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    flex-wrap: wrap;
    gap: 22px;
}

.nav-links a {
    color: #f4f2eb;
    font-size: 12px;
    font-weight: 700;
    transition: color .2s ease;
}

.nav-links a:hover { color: var(--gold); }

.nav-links .nav-cart {
    padding: 11px 18px;
    border-radius: 30px;
    color: var(--green-deep);
    background: var(--gold);
}

.nav-links .nav-cart:hover {
    color: var(--green-deep);
    background: #dfc696;
}

.hero {
    position: relative;
    min-height: 350px;
    padding: 82px 20px 76px;
    display: grid;
    place-items: center;
    text-align: center;
    color: #fff;
    overflow: hidden;
    background:
        linear-gradient(100deg, rgba(13, 39, 27, .88), rgba(13, 39, 27, .58)),
        url('https://images.unsplash.com/photo-1442512595331-e89e73853f31?auto=format&fit=crop&w=1900&q=85') center/cover;
}

.hero-content { max-width: 760px; position: relative; }

.eyebrow {
    color: var(--gold);
    text-transform: uppercase;
    letter-spacing: 4px;
    font-size: 11px;
    font-weight: 800;
}

.hero h1 {
    margin: 17px 0 13px;
    font-family: 'Playfair Display', serif;
    font-size: clamp(42px, 6vw, 68px);
    line-height: 1.08;
    font-weight: 600;
}

.hero p {
    color: rgba(255,255,255,.84);
    font-size: 15px;
    line-height: 1.8;
}

.hero-rule {
    width: 62px;
    height: 3px;
    margin: 24px auto 0;
    border-radius: 5px;
    background: var(--gold);
}

.menu-main {
    width: min(1240px, 92%);
    margin: auto;
    padding: 68px 0 94px;
}

.intro {
    margin-bottom: 32px;
    text-align: center;
}

.intro .eyebrow { color: var(--gold-dark); letter-spacing: 3px; }

.intro h2 {
    margin: 10px 0;
    color: var(--green);
    font: 600 clamp(29px, 4vw, 39px)/1.2 'Playfair Display', serif;
}

.intro p {
    color: var(--muted);
    font-size: 14px;
    line-height: 1.7;
}

.menu-tools {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 18px;
    margin: 0 0 28px;
}

.menu-count {
    color: var(--muted);
    font-size: 13px;
    font-weight: 600;
}

.search-box {
    width: min(330px, 100%);
    position: relative;
}

.search-box input {
    width: 100%;
    padding: 13px 17px 13px 43px;
    border: 1px solid var(--line);
    border-radius: 30px;
    outline: none;
    background: var(--paper);
    color: var(--ink);
    font: 13px 'DM Sans', sans-serif;
    transition: border .2s, box-shadow .2s;
}

.search-box input:focus {
    border-color: var(--gold);
    box-shadow: 0 0 0 4px rgba(198,166,107,.15);
}

.search-icon {
    position: absolute;
    left: 16px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--muted);
    font-size: 17px;
    pointer-events: none;
}

.menu-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 25px;
}

.menu-card {
    min-width: 0;
    overflow: hidden;
    border: 1px solid var(--line);
    border-radius: 17px;
    background: var(--paper);
    box-shadow: 0 5px 20px rgba(25,48,35,.045);
    transition: transform .25s ease, box-shadow .25s ease, border-color .25s ease;
}

.menu-card:hover {
    transform: translateY(-6px);
    border-color: rgba(198,166,107,.65);
    box-shadow: var(--shadow);
}

.image-container {
    height: 218px;
    position: relative;
    overflow: hidden;
    background: #e9e6dc;
}

.food-image {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform .55s ease;
}

.menu-card:hover .food-image { transform: scale(1.06); }

.image-placeholder {
    width: 100%;
    height: 100%;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 9px;
    color: #7a806f;
    background: linear-gradient(135deg, #eeece3, #e0e5dc);
}

.placeholder-icon { font-size: 37px; }
.image-placeholder p { font-size: 12px; }

.food-details { padding: 21px 21px 22px; }

.food-details h3 {
    margin-bottom: 8px;
    color: var(--green);
    font: 600 22px/1.25 'Playfair Display', serif;
}

.description {
    min-height: 43px;
    color: var(--muted);
    font-size: 12px;
    line-height: 1.75;
}

.card-bottom {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    margin: 17px 0 15px;
}

.price {
    color: var(--green);
    font-size: 21px;
    font-weight: 800;
    letter-spacing: -.4px;
}

.price small {
    color: var(--gold-dark);
    font-size: 10px;
    font-weight: 700;
    letter-spacing: .7px;
    text-transform: uppercase;
}

.quantity-label {
    margin-bottom: 8px;
    color: var(--muted);
    font-size: 11px;
    font-weight: 700;
}

.card-actions {
    display: flex;
    align-items: center;
    gap: 10px;
}

.quantity-control {
    display: flex;
    flex: 0 0 auto;
    align-items: center;
    overflow: hidden;
    border: 1px solid var(--line);
    border-radius: 25px;
    background: #fff;
}

.quantity-control button {
    width: 31px;
    height: 38px;
    border: 0;
    color: var(--green);
    background: #f0f2ec;
    font-size: 19px;
    cursor: pointer;
    transition: background .2s;
}

.quantity-control button:hover { background: #e1e8df; }

.quantity-control input {
    width: 31px;
    height: 38px;
    border: 0;
    outline: 0;
    color: var(--ink);
    background: #fff;
    text-align: center;
    font: 700 13px 'DM Sans', sans-serif;
    appearance: textfield;
    -moz-appearance: textfield;
}

.quantity-control input::-webkit-outer-spin-button,
.quantity-control input::-webkit-inner-spin-button {
    margin: 0;
    -webkit-appearance: none;
}

.add-button {
    flex: 1;
    min-height: 40px;
    padding: 10px 12px;
    border: 0;
    border-radius: 25px;
    color: #fff;
    background: var(--green);
    font: 700 11px 'DM Sans', sans-serif;
    cursor: pointer;
    transition: background .2s, transform .2s;
}

.add-button:hover {
    background: var(--green-deep);
    transform: translateY(-1px);
}

.empty-menu, .no-results {
    padding: 58px 24px;
    border: 1px solid var(--line);
    border-radius: 18px;
    background: var(--paper);
    text-align: center;
    color: var(--muted);
}

.empty-menu .empty-icon { margin-bottom: 12px; font-size: 42px; }
.empty-menu h2, .no-results h3 {
    margin-bottom: 10px;
    color: var(--green);
    font: 600 27px 'Playfair Display', serif;
}
.empty-menu p, .no-results p { font-size: 13px; line-height: 1.8; }
.no-results { display: none; }

.site-footer {
    padding: 48px 6% 22px;
    color: #e9e9df;
    background: var(--green-deep);
}

.footer-grid {
    width: min(1180px, 100%);
    margin: auto;
    display: grid;
    grid-template-columns: 1.4fr 1fr 1fr 1fr;
    gap: 32px;
    padding-bottom: 32px;
}

.site-footer h3 {
    margin-bottom: 13px;
    color: var(--gold);
    font: 600 19px 'Playfair Display', serif;
}

.site-footer p, .site-footer a {
    color: rgba(255,255,255,.72);
    font-size: 12px;
    line-height: 2;
}

.site-footer a:hover { color: var(--gold); }

.footer-bottom {
    border-top: 1px solid rgba(255,255,255,.14);
    padding-top: 19px;
    color: rgba(255,255,255,.55);
    text-align: center;
    font-size: 11px;
    line-height: 1.8;
}

@media (max-width: 950px) {
    .menu-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
    .footer-grid { grid-template-columns: repeat(2, 1fr); }
    .nav-wrap { flex-direction: column; gap: 13px; }
    .nav-links { justify-content: center; gap: 16px; }
}

@media (max-width: 620px) {
    .hero { min-height: 300px; padding: 65px 18px; }
    .menu-main { padding: 48px 0 65px; }
    .menu-grid { grid-template-columns: 1fr; gap: 18px; }
    .image-container { height: 225px; }
    .menu-tools { align-items: stretch; flex-direction: column; }
    .search-box { width: 100%; }
    .footer-grid { grid-template-columns: 1fr 1fr; gap: 24px 18px; }
    .nav-links { gap: 12px 15px; }
    .nav-links a { font-size: 11px; }
    .brand { font-size: 25px; }
}

@media (max-width: 380px) {
    .card-actions { gap: 7px; }
    .quantity-control button { width: 28px; }
    .quantity-control input { width: 27px; }
    .add-button { padding-inline: 8px; }
}
</style>
</head>

<body>

<header class="site-header">
    <div class="nav-wrap">
        <a class="brand" href="<%=context%>/">Musafir <span>Café.</span></a>
        <nav class="nav-links" aria-label="Main navigation">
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
                <a class="nav-cart" href="<%=context%>/cart">My Cart</a>
                <a href="<%=context%>/logout">Logout</a>
            <% } %>
        </nav>
    </div>
</header>

<section class="hero">
    <div class="hero-content">
        <div class="eyebrow">Made fresh · Served with warmth</div>
        <h1>A Menu Worth<br>Travelling For.</h1>
        <p>Find your favourites, discover something new, and make every moment a little more delicious.</p>
        <div class="hero-rule"></div>
    </div>
</section>

<main class="menu-main">
    <section class="intro">
        <div class="eyebrow">A little something for everyone</div>
        <h2>Explore Our Menu</h2>
        <p>Thoughtfully prepared favourites, made to bring people together.</p>
    </section>

    <% if (menuItems == null || menuItems.isEmpty()) { %>
        <div class="empty-menu">
            <div class="empty-icon">☕</div>
            <h2>Something delicious is brewing.</h2>
            <p>Our menu is being refreshed. Please check back soon.</p>
        </div>
    <% } else { %>
        <div class="menu-tools">
            <div class="menu-count">Discover your next favourite</div>
            <label class="search-box">
                <span class="search-icon" aria-hidden="true">⌕</span>
                <input type="search" id="menuSearch" placeholder="Search coffee, meals and more..." aria-label="Search menu">
            </label>
        </div>

        <div class="menu-grid" id="menuGrid">
            <% for (MenuItem item : menuItems) {
                if (item == null) continue;

                int itemId = item.getItemId();
                String itemName = escapeHtml(item.getItemName());
                String description = escapeHtml(item.getDescription());
                String imageUrl = item.getImageUrl();
                boolean hasImage = imageUrl != null && !imageUrl.trim().isEmpty();
                String searchText = ((item.getItemName() == null ? "" : item.getItemName()) + " " +
                                     (item.getDescription() == null ? "" : item.getDescription())).toLowerCase(Locale.ROOT);
            %>
                <article class="menu-card" data-search="<%=escapeHtml(searchText)%>">
                    <div class="image-container">
                        <% if (hasImage) { %>
                            <img class="food-image"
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

                        <div class="card-bottom">
                            <div class="price">
                                ₹<%=String.format(Locale.US, "%.2f", item.getPrice())%>
                            </div>
                            <small style="color:var(--muted);font-size:10px;">FRESHLY MADE</small>
                        </div>

                        <form action="<%=context%>/cart" method="post">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="itemId" value="<%=itemId%>">

                            <div class="quantity-label">Choose quantity</div>
                            <div class="card-actions">
                                <div class="quantity-control">
                                    <button type="button" aria-label="Decrease quantity"
                                            onclick="changeQuantity(<%=itemId%>, -1)">−</button>
                                    <input type="number" id="quantity-<%=itemId%>" name="quantity"
                                           value="1" min="1" max="99" required
                                           aria-label="Quantity for <%=itemName%>">
                                    <button type="button" aria-label="Increase quantity"
                                            onclick="changeQuantity(<%=itemId%>, 1)">+</button>
                                </div>
                                <button type="submit" class="add-button">Add to Cart</button>
                            </div>
                        </form>
                    </div>
                </article>
            <% } %>
        </div>

        <div class="no-results" id="noResults">
            <h3>No matches found</h3>
            <p>Try another name or search term.</p>
        </div>
    <% } %>
</main>

<footer class="site-footer">
    <div class="footer-grid">
        <div>
            <h3>Musafir Café.</h3>
            <p>A place for coffee, conversations and great food. Come as you are, leave a little happier.</p>
        </div>
        <div>
            <h3>Explore</h3>
            <p>
                <a href="<%=context%>/">Home</a><br>
                <a href="<%=context%>/menu">Our Menu</a><br>
                <a href="<%=context%>/about.jsp">Our Story</a><br>
                <a href="<%=context%>/contact.jsp">Contact Us</a>
            </p>
        </div>
        <div>
            <h3>Your Account</h3>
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
            <h3>Visit Us</h3>
            <p>Every Day<br>9:00 AM – 10:00 PM</p>
        </div>
    </div>
    <div class="footer-bottom">
        © 2026 Musafir Café. All Rights Reserved.<br>
        A place for coffee, conversations and great food.
    </div>
</footer>

<script>
function changeQuantity(itemId, change) {
    const input = document.getElementById("quantity-" + itemId);
    if (!input) return;

    let quantity = parseInt(input.value, 10);
    if (isNaN(quantity)) quantity = 1;

    quantity = Math.max(1, Math.min(99, quantity + change));
    input.value = quantity;
}

function showImagePlaceholder(image) {
    image.style.display = "none";
    const placeholder = image.nextElementSibling;
    if (placeholder) placeholder.style.display = "flex";
}

const menuSearch = document.getElementById("menuSearch");
if (menuSearch) {
    menuSearch.addEventListener("input", function () {
        const query = this.value.trim().toLowerCase();
        const cards = document.querySelectorAll(".menu-card");
        let visibleCount = 0;

        cards.forEach(function (card) {
            const matches = card.dataset.search.includes(query);
            card.style.display = matches ? "" : "none";
            if (matches) visibleCount++;
        });

        const noResults = document.getElementById("noResults");
        if (noResults) noResults.style.display = visibleCount === 0 ? "block" : "none";
    });
}
</script>

</body>
</html>
