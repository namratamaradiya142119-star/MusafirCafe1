
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.math.RoundingMode" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="java.text.SimpleDateFormat" %>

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

    Map<String, Object> order =
        (Map<String, Object>) request.getAttribute("order");

    if (order == null) {
        response.sendRedirect(request.getContextPath() + "/my-orders");
        return;
    }

    List<Map<String, Object>> items =
        (List<Map<String, Object>>) order.get("items");

    String orderType =
        order.get("orderType") == null
        ? "" : order.get("orderType").toString();

    String paymentMethod =
        order.get("paymentMethod") == null
        ? "" : order.get("paymentMethod").toString();

    String status =
        order.get("status") == null
        ? "PENDING" : order.get("status").toString().toUpperCase();

    String orderTypeLabel = "Not specified";

    if ("DINE_IN".equals(orderType)) {
        orderTypeLabel = "Dine-in at Café";
    } else if ("TAKEAWAY".equals(orderType)) {
        orderTypeLabel = "Takeaway / Pickup";
    } else if ("HOME_DELIVERY".equals(orderType)) {
        orderTypeLabel = "Home Delivery";
    }

    String paymentLabel = paymentMethod;

    if ("COD".equals(paymentMethod)) {
        paymentLabel = "Cash on Delivery";
    } else if ("UPI_DEMO".equals(paymentMethod)) {
        paymentLabel = "UPI Demo";
    } else if ("CARD_DEMO".equals(paymentMethod)) {
        paymentLabel = "Card Demo";
    }

    String statusClass = "status-pending";

    if ("CONFIRMED".equals(status)) {
        statusClass = "status-confirmed";
    } else if ("PREPARING".equals(status)) {
        statusClass = "status-preparing";
    } else if ("DELIVERED".equals(status)) {
        statusClass = "status-delivered";
    } else if ("CANCELLED".equals(status)) {
        statusClass = "status-cancelled";
    }

    Object orderDate = order.get("orderDate");

    String formattedDate = "Not available";

    if (orderDate instanceof Timestamp) {
        formattedDate = new SimpleDateFormat(
            "dd MMM yyyy, hh:mm a"
        ).format((Timestamp) orderDate);
    } else if (orderDate != null) {
        formattedDate = orderDate.toString();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Details | Musafir Café</title>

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
            font-family: 'DM Sans', sans-serif;
            background: var(--ivory);
            color: var(--espresso);
        }

        header {
            background: var(--espresso);
            padding: 18px 7%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.15);
        }

        .logo {
            color: var(--ivory);
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: bold;
            text-decoration: none;
        }

        .logo span {
            color: var(--champagne);
        }

        nav {
            display: flex;
            align-items: center;
            gap: 25px;
        }

        nav a {
            color: var(--white);
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            transition: 0.3s;
        }

        nav a:hover {
            color: var(--champagne);
        }

        .container {
            max-width: 1000px;
            margin: 55px auto;
            padding: 0 25px;
        }

        .heading {
            text-align: center;
            margin-bottom: 38px;
        }

        .eyebrow {
            color: #9A713E;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 4px;
            text-transform: uppercase;
        }

        .heading h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(34px, 5vw, 46px);
            margin: 13px 0;
            color: var(--espresso);
        }

        .heading p {
            color: var(--mocha);
            font-size: 14px;
            line-height: 1.7;
        }

        .heading-line {
            width: 60px;
            height: 3px;
            background: var(--champagne);
            margin: 20px auto 0;
            border-radius: 5px;
        }

        .card {
            background: var(--white);
            padding: 30px;
            border: 1px solid #E8DFD3;
            border-radius: 15px;
            margin-bottom: 25px;
            box-shadow: 0 6px 22px rgba(36,25,20,0.06);
        }

        .card h2 {
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            margin-bottom: 24px;
            color: var(--espresso);
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .detail-label {
            color: var(--mocha);
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .detail-value {
            font-weight: 600;
            font-size: 14px;
            color: var(--deep-coffee);
            overflow-wrap: anywhere;
        }

        .status {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 25px;
            font-size: 11px;
            font-weight: 700;
        }

        .status-pending {
            background: #FFF3D8;
            color: #94651B;
        }

        .status-confirmed {
            background: #E5EFFB;
            color: #285D94;
        }

        .status-preparing {
            background: #FCEBD9;
            color: #A45C20;
        }

        .status-delivered {
            background: #E4F2E7;
            color: #28613A;
        }

        .status-cancelled {
            background: #FBE7E5;
            color: #A12D22;
        }

        .item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 17px 0;
            border-bottom: 1px solid #EEE7DD;
        }

        .item:last-child {
            border-bottom: none;
        }

        .item-name {
            font-weight: 700;
            margin-bottom: 6px;
            color: var(--deep-coffee);
            font-size: 14px;
        }

        .item-quantity {
            font-size: 12px;
            color: var(--mocha);
        }

        .item-price {
            font-weight: 700;
            color: #9A713E;
            white-space: nowrap;
            font-size: 14px;
        }

        .total {
            display: flex;
            justify-content: space-between;
            border-top: 2px solid var(--taupe);
            padding-top: 22px;
            margin-top: 15px;
            font-size: 20px;
            font-weight: 700;
            color: var(--espresso);
        }

        .total span:last-child {
            color: #9A713E;
            font-family: 'Playfair Display', serif;
        }

        .address {
            line-height: 1.8;
            color: var(--mocha);
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        .back-btn {
            display: inline-block;
            background: var(--deep-coffee);
            color: var(--ivory);
            text-decoration: none;
            padding: 13px 25px;
            border-radius: 25px;
            font-weight: 600;
            font-size: 13px;
            margin-top: 8px;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        footer {
            background: var(--espresso);
            color: var(--ivory);
            text-align: center;
            padding: 28px 15px;
            margin-top: 65px;
            font-size: 12px;
            line-height: 1.8;
        }

        footer span {
            color: var(--champagne);
        }

        @media(max-width: 650px) {
            header {
                flex-direction: column;
                padding: 18px 15px;
            }

            nav {
                justify-content: center;
                flex-wrap: wrap;
                gap: 16px;
            }

            .container {
                margin: 40px auto;
                padding: 0 15px;
            }

            .details-grid {
                grid-template-columns: 1fr;
                gap: 19px;
            }

            .card {
                padding: 21px;
            }

            .card h2 {
                font-size: 21px;
            }

            .total {
                font-size: 17px;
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
        <a href="<%= request.getContextPath() %>/my-orders">My Orders</a>
        <a href="<%= request.getContextPath() %>/cart">My Cart</a>
    </nav>
</header>

<div class="container">

    <div class="heading">
        <div class="eyebrow">Your Order Summary</div>
        <h1>Order Details</h1>
        <p>Thank you for choosing Musafir Café.</p>
        <div class="heading-line"></div>
    </div>

    <div class="card">
        <h2>Order Information</h2>

        <div class="details-grid">

            <div>
                <div class="detail-label">Order ID</div>
                <div class="detail-value">
                    #<%= escapeHtml(order.get("orderId")) %>
                </div>
            </div>

            <div>
                <div class="detail-label">Order Date</div>
                <div class="detail-value">
                    <%= escapeHtml(formattedDate) %>
                </div>
            </div>

            <div>
                <div class="detail-label">Order Status</div>
                <div>
                    <span class="status <%= statusClass %>">
                        <%= escapeHtml(status.replace("_", " ")) %>
                    </span>
                </div>
            </div>

            <div>
                <div class="detail-label">Order Type</div>
                <div class="detail-value">
                    <%= escapeHtml(orderTypeLabel) %>
                </div>
            </div>

            <div>
                <div class="detail-label">Payment Method</div>
                <div class="detail-value">
                    <%= escapeHtml(paymentLabel) %>
                </div>
            </div>

        </div>
    </div>

    <div class="card">
        <h2>Items Ordered</h2>

        <% if (items != null && !items.isEmpty()) { %>

            <% for (Map<String, Object> item : items) { %>

                <div class="item">

                    <div>
                        <div class="item-name">
                            <%= escapeHtml(item.get("itemName")) %>
                        </div>

                        <div class="item-quantity">
                            Quantity:
                            <%= escapeHtml(item.get("quantity")) %>
                        </div>
                    </div>

                    <div class="item-price">
                        ₹<%= formatAmount(item.get("subtotal")) %>
                    </div>

                </div>

            <% } %>

        <% } else { %>

            <p>No items found for this order.</p>

        <% } %>

        <div class="total">
            <span>Total Amount</span>
            <span>
                ₹<%= formatAmount(order.get("totalAmount")) %>
            </span>
        </div>
    </div>

    <% if ("HOME_DELIVERY".equals(orderType)) { %>

        <div class="card">
            <h2>Delivery Address</h2>

            <p class="address">
                <%= order.get("deliveryAddress") == null
                    ? "No delivery address available."
                    : escapeHtml(order.get("deliveryAddress")) %>
            </p>
        </div>

    <% } %>

    <a href="<%= request.getContextPath() %>/my-orders"
       class="back-btn">
        ← Back to My Orders
    </a>

</div>

<footer>
    © 2026 <span>Musafir Café.</span> All Rights Reserved.
    <br>
    A place for coffee, conversations and great food.
</footer>

</body>
</html>
