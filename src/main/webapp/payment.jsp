
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.math.RoundingMode" %>

<%!
    private String escapeHtml(Object value) {
        if (value == null) return "";

        return value.toString()
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }

    private String formatAmount(Object value) {
        if (value == null) return "0.00";

        return new BigDecimal(value.toString())
            .setScale(2, RoundingMode.HALF_UP)
            .toString();
    }
%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Map<String, Object>> cartItems =
        (List<Map<String, Object>>) request.getAttribute("cartItems");

    if (cartItems == null || cartItems.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/cart");
        return;
    }

    BigDecimal total = BigDecimal.ZERO;

    for (Map<String, Object> item : cartItems) {
        Object subtotal = item.get("subtotal");

        if (subtotal != null) {
            total = total.add(new BigDecimal(subtotal.toString()));
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Payment | Musafir Café</title>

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
            background: var(--ivory);
            color: var(--espresso);
            font-family: 'DM Sans', sans-serif;
        }

        header {
            background: var(--espresso);
            padding: 18px 7%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.12);
        }

        .logo {
            color: var(--ivory);
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: 700;
            text-decoration: none;
        }

        .logo span {
            color: var(--champagne);
        }

        nav {
            display: flex;
            gap: 25px;
        }

        nav a {
            color: var(--white);
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
        }

        nav a:hover {
            color: var(--champagne);
        }

        .container {
            max-width: 900px;
            margin: 50px auto;
            padding: 0 22px;
        }

        .heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .eyebrow {
            color: #9A713E;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 4px;
            text-transform: uppercase;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(34px, 5vw, 44px);
            margin: 12px 0;
        }

        .subtitle {
            color: var(--mocha);
            font-size: 14px;
            line-height: 1.7;
        }

        .heading-line {
            width: 58px;
            height: 3px;
            background: var(--champagne);
            margin: 18px auto 0;
            border-radius: 5px;
        }

        .card {
            background: var(--white);
            padding: 30px;
            border: 1px solid #E8DFD3;
            border-radius: 15px;
            margin-bottom: 24px;
            box-shadow: 0 6px 22px rgba(36,25,20,0.05);
        }

        .card h2 {
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            color: var(--espresso);
            margin-bottom: 22px;
        }

        .item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #EEE7DD;
            font-size: 14px;
        }

        .item:last-of-type {
            border-bottom: none;
        }

        .item-name {
            color: var(--deep-coffee);
            font-weight: 600;
            overflow-wrap: anywhere;
        }

        .item-price {
            color: #9A713E;
            font-weight: 700;
            white-space: nowrap;
        }

        .total {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            border-top: 2px solid var(--taupe);
            padding-top: 22px;
            margin-top: 15px;
            font-size: 21px;
            font-weight: 700;
        }

        .total span:last-child {
            color: #9A713E;
            font-family: 'Playfair Display', serif;
        }

        .address {
            width: 100%;
            min-height: 115px;
            padding: 15px;
            border: 1px solid var(--taupe);
            border-radius: 10px;
            font-family: inherit;
            font-size: 14px;
            color: var(--espresso);
            background: #FCFAF6;
            resize: vertical;
            outline: none;
            transition: 0.3s;
        }

        .address:focus {
            border-color: var(--champagne);
            box-shadow: 0 0 0 3px rgba(197,161,107,0.15);
        }

        .address::placeholder {
            color: #A69A8C;
        }

        .section-subtitle {
            color: var(--mocha);
            font-size: 13px;
            margin: -12px 0 18px;
        }

        .method {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 17px;
            margin: 12px 0;
            border: 1px solid #E8DFD3;
            border-radius: 11px;
            cursor: pointer;
            transition: 0.25s;
        }

        .method:hover {
            border-color: var(--champagne);
            background: #FCFAF6;
        }

        .method:has(input:checked) {
            border: 2px solid var(--champagne);
            background: #F8F3EA;
        }

        .method input {
            accent-color: var(--deep-coffee);
            width: 18px;
            height: 18px;
            flex-shrink: 0;
        }

        .method strong {
            display: block;
            color: var(--deep-coffee);
            font-size: 14px;
            margin-bottom: 4px;
        }

        .method small {
            color: var(--mocha);
            font-size: 12px;
        }

        .payment-icon {
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            border-radius: 10px;
            background: var(--ivory);
            color: #9A713E;
            font-size: 19px;
        }

        .note {
            background: #F8F3EA;
            border-left: 3px solid var(--champagne);
            color: var(--mocha);
            padding: 13px 15px;
            border-radius: 5px;
            font-size: 12px;
            line-height: 1.7;
            margin: 20px 0;
        }

        .place-order {
            width: 100%;
            padding: 16px;
            border: none;
            border-radius: 30px;
            background: var(--deep-coffee);
            color: var(--ivory);
            font-family: inherit;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        .place-order:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .place-order:disabled {
            opacity: 0.65;
            cursor: not-allowed;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: var(--deep-coffee);
            text-decoration: none;
            font-weight: 600;
            font-size: 13px;
        }

        .back:hover {
            color: #9A713E;
        }

        footer {
            background: var(--espresso);
            color: var(--ivory);
            text-align: center;
            padding: 25px 15px;
            margin-top: 65px;
            font-size: 12px;
            line-height: 1.8;
        }

        footer span {
            color: var(--champagne);
        }

        @media(max-width: 600px) {
            header {
                flex-direction: column;
                padding: 18px 15px;
            }

            nav {
                justify-content: center;
                flex-wrap: wrap;
                gap: 18px;
            }

            .container {
                margin: 35px auto;
                padding: 0 13px;
            }

            .card {
                padding: 21px;
            }

            .total {
                font-size: 18px;
            }
        }
    </style>
</head>

<body>

<header>
    <a class="logo" href="<%= request.getContextPath() %>/">
        Musafir <span>Café.</span>
    </a>

    <nav>
        <a href="<%= request.getContextPath() %>/">Home</a>
        <a href="<%= request.getContextPath() %>/menu">Menu</a>
        <a href="<%= request.getContextPath() %>/cart">My Cart</a>
    </nav>
</header>

<div class="container">

    <div class="heading">
        <div class="eyebrow">Almost There</div>
        <h1>Secure Checkout</h1>
        <p class="subtitle">
            Review your order and complete your payment details.
        </p>
        <div class="heading-line"></div>
    </div>

    <div class="card">

        <h2>Order Summary</h2>

        <% for (Map<String, Object> item : cartItems) { %>

            <div class="item">

                <span class="item-name">
                    <%= escapeHtml(item.get("itemName")) %>
                    × <%= escapeHtml(item.get("quantity")) %>
                </span>

                <strong class="item-price">
                    ₹<%= formatAmount(item.get("subtotal")) %>
                </strong>

            </div>

        <% } %>

        <div class="total">
            <span>Total Amount</span>
            <span>₹<%= formatAmount(total) %></span>
        </div>

    </div>

    <div class="card">

        <h2>Delivery Address</h2>

        <p class="section-subtitle">
            Enter the address where you would like to receive your order.
        </p>

        <form action="<%= request.getContextPath() %>/place-order"
              method="post"
              onsubmit="return validatePaymentForm();">

            <textarea
                class="address"
                id="deliveryAddress"
                name="deliveryAddress"
                placeholder="Enter your complete delivery address"
                maxlength="255"
                required></textarea>

            <h2 style="margin-top:30px;">
                Choose Payment Method
            </h2>

            <p class="section-subtitle">
                Select your preferred payment option.
            </p>

            <label class="method">

                <span class="payment-icon">₹</span>

                <input type="radio"
                       name="paymentMethod"
                       value="COD"
                       required
                       checked>

                <span>
                    <strong>Cash on Delivery</strong>
                    <small>Pay when your order arrives.</small>
                </span>

            </label>

            <label class="method">

                <span class="payment-icon">↗</span>

                <input type="radio"
                       name="paymentMethod"
                       value="UPI">

                <span>
                    <strong>UPI Payment</strong>
                    <small>Demonstration payment option.</small>
                </span>

            </label>

            <label class="method">

                <span class="payment-icon">▣</span>

                <input type="radio"
                       name="paymentMethod"
                       value="ONLINE">

                <span>
                    <strong>Online Payment</strong>
                    <small>Demonstration payment option.</small>
                </span>

            </label>

            <div class="note">
                UPI and online payment are demonstration options.
                No real payment will be processed through this project.
            </div>

            <button type="submit" class="place-order" id="placeOrderButton">
                Place Order →
            </button>

        </form>

    </div>

    <a class="back"
       href="<%= request.getContextPath() %>/cart">
        ← Back to Cart
    </a>

</div>

<footer>
    © 2026 <span>Musafir Café.</span> All Rights Reserved.
    <br>
    A place for coffee, conversations and great food.
</footer>

<script>
    function validatePaymentForm() {

        const address = document.getElementById("deliveryAddress");
        const selectedPayment =
            document.querySelector('input[name="paymentMethod"]:checked');

        const button = document.getElementById("placeOrderButton");

        if (!address.value.trim()) {
            alert("Please enter your delivery address.");
            address.focus();
            return false;
        }

        if (!selectedPayment) {
            alert("Please select a payment method.");
            return false;
        }

        const confirmed = confirm(
            "Are you sure you want to place this order?"
        );

        if (!confirmed) {
            return false;
        }

        button.disabled = true;
        button.textContent = "Placing Your Order...";

        return true;
    }
</script>

</body>
</html>
