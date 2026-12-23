<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.math.BigDecimal" %>

<%!
    private String esc(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String context = request.getContextPath();
    String role = (String) session.getAttribute("role");
    boolean isAdmin = "ADMIN".equalsIgnoreCase(role);
    boolean isCustomer = "CUSTOMER".equalsIgnoreCase(role);

    List<Map<String, Object>> cartItems =
        (List<Map<String, Object>>) request.getAttribute("cartItems");

    if (cartItems == null) {
        response.sendRedirect(request.getContextPath() + "/cart");
        return;
    }

    BigDecimal total = BigDecimal.ZERO;
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Your Cart | Musafir Café</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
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
            --danger: #A63E36;
        }

        body {
            background: var(--ivory);
            color: var(--espresso);
            font-family: 'Poppins', sans-serif;
        }

        /* NAVIGATION */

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
            font-family: 'Playfair Display', serif;
            font-size: 26px;
            font-weight: 700;
            color: var(--champagne);
        }

        .navbar a {
            color: var(--ivory);
            text-decoration: none;
            margin-left: 22px;
            font-size: 12px;
            transition: .3s;
        }

        .navbar a:hover {
            color: var(--champagne);
        }

        /* MAIN CONTAINER */

        .container {
            max-width: 1050px;
            width: 92%;
            margin: 55px auto 70px;
        }

        .heading {
            text-align: center;
            margin-bottom: 40px;
        }

        .section-label {
            color: var(--mocha);
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 42px;
            color: var(--espresso);
            margin-bottom: 12px;
        }

        .subtitle {
            color: var(--mocha);
            font-size: 13px;
            line-height: 1.8;
        }

        /* CART ITEMS */

        .cart-list {
            display: flex;
            flex-direction: column;
            gap: 17px;
        }

        .cart-item {
            display: flex;
            align-items: center;
            gap: 23px;
            padding: 22px;
            background: var(--white);
            border: 1px solid var(--taupe);
            border-radius: 11px;
            box-shadow: 0 4px 18px rgba(36,25,20,.035);
            transition: .3s;
        }

        .cart-item:hover {
            box-shadow: 0 8px 23px rgba(36,25,20,.08);
            transform: translateY(-2px);
        }

        .cart-item img {
            width: 125px;
            height: 115px;
            object-fit: cover;
            border-radius: 8px;
            background: var(--ivory);
        }

        .image-placeholder {
            width: 125px;
            height: 115px;
            border-radius: 8px;
            background: var(--ivory);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 34px;
        }

        .details {
            flex: 1;
            min-width: 0;
        }

        .details h3 {
            font-family: 'Playfair Display', serif;
            font-size: 21px;
            margin-bottom: 8px;
            color: var(--espresso);
            overflow-wrap: anywhere;
        }

        .price {
            color: var(--mocha);
            font-size: 14px;
            font-weight: 600;
        }

        .quantity-form {
            display: flex;
            align-items: center;
            gap: 9px;
            margin-top: 15px;
            flex-wrap: wrap;
        }

        .quantity-form label {
            font-size: 11px;
            color: var(--mocha);
        }

        input[type=number] {
            width: 70px;
            padding: 10px;
            border: 1px solid var(--taupe);
            border-radius: 6px;
            font-family: inherit;
            color: var(--espresso);
            outline: none;
        }

        input[type=number]:focus {
            border-color: var(--champagne);
        }

        button {
            border: none;
            padding: 10px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-family: inherit;
            font-size: 12px;
            font-weight: 600;
            transition: .3s;
        }

        .update {
            background: var(--espresso);
            color: white;
        }

        .update:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .remove {
            background: #F6E9E5;
            color: var(--danger);
            margin-top: 9px;
        }

        .remove:hover {
            background: #EED5CD;
        }

        .item-total {
            font-size: 18px;
            font-weight: 600;
            color: var(--espresso);
            white-space: nowrap;
            text-align: right;
        }

        /* SUMMARY */

        .summary {
            margin-top: 30px;
            padding: 30px;
            background: var(--white);
            border: 1px solid var(--taupe);
            border-radius: 11px;
            box-shadow: 0 4px 18px rgba(36,25,20,.04);
        }

        .summary-heading {
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            margin-bottom: 20px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            color: var(--mocha);
            font-size: 13px;
            padding: 12px 0;
        }

        .summary-divider {
            border: 0;
            border-top: 1px solid var(--taupe);
            margin: 8px 0;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            font-size: 23px;
            font-weight: 700;
            color: var(--espresso);
            padding: 13px 0;
        }

        .summary-note {
            color: var(--mocha);
            font-size: 11px;
            margin-top: 10px;
            line-height: 1.8;
        }

        .checkout {
            display: block;
            width: 100%;
            margin-top: 22px;
            padding: 15px 20px;
            background: var(--espresso);
            color: white;
            border: none;
            border-radius: 7px;
            font-family: inherit;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: .3s;
        }

        .checkout:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        /* EMPTY CART */

        .empty {
            text-align: center;
            padding: 65px 25px;
            background: var(--white);
            border: 1px solid var(--taupe);
            border-radius: 12px;
        }

        .empty-icon {
            font-size: 55px;
            margin-bottom: 18px;
        }

        .empty h2 {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            margin-bottom: 12px;
        }

        .empty p {
            color: var(--mocha);
            font-size: 13px;
            margin-bottom: 22px;
            line-height: 1.8;
        }

        .explore {
            display: inline-block;
            padding: 13px 24px;
            background: var(--espresso);
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            transition: .3s;
        }

        .explore:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        /* BACK LINK */

        .back {
            display: inline-block;
            margin-top: 28px;
            color: var(--mocha);
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: .3s;
        }

        .back:hover {
            color: var(--espresso);
        }

        /* FOOTER */

        footer {
            background: var(--espresso);
            color: var(--taupe);
            text-align: center;
            padding: 27px 15px;
            font-size: 11px;
            line-height: 2;
        }

        footer strong {
            color: var(--champagne);
            font-family: 'Playfair Display', serif;
            font-size: 17px;
        }

        /* RESPONSIVE */

        @media(max-width: 650px) {

            .navbar {
                justify-content: center;
                text-align: center;
            }

            .navbar a {
                margin: 5px 9px;
                display: inline-block;
            }

            .container {
                width: 94%;
                margin: 35px auto 50px;
            }

            h1 {
                font-size: 32px;
            }

            .cart-item {
                align-items: flex-start;
                flex-wrap: wrap;
                gap: 15px;
                padding: 16px;
            }

            .cart-item img,
            .image-placeholder {
                width: 90px;
                height: 90px;
            }

            .details {
                flex: 1;
                min-width: 170px;
            }

            .details h3 {
                font-size: 18px;
            }

            .item-total {
                width: 100%;
                text-align: right;
                border-top: 1px solid var(--taupe);
                padding-top: 12px;
            }

            .summary {
                padding: 21px;
            }

            .total-row {
                font-size: 19px;
            }

        }

    </style>

</head>

<body>

<nav class="navbar">

    <div class="logo">Musafir Café</div>

    <div>
        <a href="<%=context%>/">
            Home
        </a>

        <a href="<%=context%>/menu">
            Menu
        </a>

        <a href="<%=context%>/about.jsp">
            About
        </a>

        <a href="<%=context%>/#gallery">
            Gallery
        </a>

        <a href="<%=context%>/contact.jsp">
            Contact
        </a>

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

        <% } %>
    </div>

</nav>

<div class="container">

    <div class="heading">

        <div class="section-label">Your Selection</div>

        <h1>Your Shopping Cart</h1>

        <p class="subtitle">
            Your favourites, all in one place.
        </p>

    </div>

    <% if (cartItems.isEmpty()) { %>

        <div class="empty">

            <div class="empty-icon">☕</div>

            <h2>Your Cart is Empty!</h2>

            <p>
                Your next favourite café experience is waiting.
                Explore our menu and add something delicious.
            </p>

            <a class="explore"
               href="<%=request.getContextPath()%>/menu">
                Explore Our Menu →
            </a>

        </div>

    <% } else { %>

        <div class="cart-list">

            <% for (Map<String, Object> item : cartItems) {

                Object subtotalObject = item.get("subtotal");

                BigDecimal price = subtotalObject == null
                    ? BigDecimal.ZERO
                    : new BigDecimal(subtotalObject.toString());

                total = total.add(price);

                String imageUrl = (String) item.get("imageUrl");
                String itemName = (String) item.get("itemName");

            %>

            <div class="cart-item">

                <% if (imageUrl != null &&
                       !imageUrl.trim().isEmpty()) { %>

                    <img src="<%=esc(imageUrl)%>"
                         alt="<%=esc(itemName)%>"
                         onerror="this.style.display='none'">

                <% } else { %>

                    <div class="image-placeholder">
                        ☕
                    </div>

                <% } %>

                <div class="details">

                    <h3><%=esc(itemName)%></h3>

                    <div class="price">
                        ₹<%=esc(String.valueOf(item.get("price")))%>
                    </div>

                    <form class="quantity-form"
                          action="<%=request.getContextPath()%>/cart"
                          method="post">

                        <input type="hidden"
                               name="action"
                               value="update">

                        <input type="hidden"
                               name="itemId"
                               value="<%=esc(String.valueOf(item.get("itemId")))%>">

                        <label>Quantity</label>

                        <input type="number"
                               name="quantity"
                               value="<%=esc(String.valueOf(item.get("quantity")))%>"
                               min="1"
                               max="99"
                               required>

                        <button class="update" type="submit">
                            Update
                        </button>

                    </form>

                    <form action="<%=request.getContextPath()%>/cart"
                          method="post"
                          onsubmit="return confirm('Remove this item from your cart?');">

                        <input type="hidden"
                               name="action"
                               value="remove">

                        <input type="hidden"
                               name="itemId"
                               value="<%=esc(String.valueOf(item.get("itemId")))%>">

                        <button class="remove" type="submit">
                            Remove Item
                        </button>

                    </form>

                </div>

                <div class="item-total">
                    ₹<%=price%>
                </div>

            </div>

            <% } %>

        </div>

        <!-- CART SUMMARY -->

        <div class="summary">

            <h2 class="summary-heading">
                Order Summary
            </h2>

            <div class="summary-row">
                <span>Items Subtotal</span>
                <span>₹<%=total%></span>
            </div>

            <hr class="summary-divider">

            <div class="total-row">
                <span>Total Amount</span>
                <span>₹<%=total%></span>
            </div>

            <p class="summary-note">
                Taxes and delivery charges, if applicable,
                will be calculated at checkout.
            </p>

            <form action="<%=request.getContextPath()%>/checkout"
                  method="get">

                <button type="submit" class="checkout">
                    Proceed to Checkout →
                </button>

            </form>

        </div>

    <% } %>

    <a class="back"
       href="<%=request.getContextPath()%>/menu">
        ← Continue Shopping
    </a>

</div>

<footer>

    <strong>Musafir Café</strong>

    <p>Good Food. Warm Moments. Beautiful Journeys.</p>

    <p>© 2026 Musafir Café. All Rights Reserved.</p>

</footer>

</body>
</html>