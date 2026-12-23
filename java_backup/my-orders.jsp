
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="java.text.SimpleDateFormat" %>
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

    String context = request.getContextPath();
    String role = (String) session.getAttribute("role");

    boolean isAdmin = "ADMIN".equalsIgnoreCase(role);
    boolean isCustomer = "CUSTOMER".equalsIgnoreCase(role);

    List<Map<String, Object>> orders =
        (List<Map<String, Object>>) request.getAttribute("orders");

    if (orders == null) {
        response.sendRedirect(context + "/my-orders");
        return;
    }

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Orders | Musafir Café</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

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
            padding: 0 0 45px;
        }

        header {
            background: var(--espresso);
            padding: 18px 7%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 4px 18px rgba(0,0,0,0.15);
        }

        .logo {
            color: var(--ivory);
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: bold;
            text-decoration: none;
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
            gap: 22px;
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
            max-width: 1080px;
            margin: auto;
            padding: 65px 25px 0;
        }

        .page-heading {
            text-align: center;
            margin-bottom: 42px;
        }

        .eyebrow {
            color: #9A713E;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 4px;
            text-transform: uppercase;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(35px, 5vw, 48px);
            color: var(--espresso);
            margin: 13px 0;
        }

        .subtitle {
            color: var(--mocha);
            font-size: 14px;
            line-height: 1.7;
        }

        .heading-line {
            width: 60px;
            height: 3px;
            background: var(--champagne);
            margin: 22px auto 0;
            border-radius: 5px;
        }

        .order-card {
            background: var(--white);
            border: 1px solid #E8DFD3;
            border-radius: 16px;
            padding: 28px;
            margin-bottom: 27px;
            box-shadow: 0 6px 22px rgba(36,25,20,0.06);
            transition: box-shadow 0.3s;
        }

        .order-card:hover {
            box-shadow: 0 12px 30px rgba(36,25,20,0.11);
        }

        .order-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            border-bottom: 1px solid #EAE2D7;
            padding-bottom: 19px;
        }

        .order-id {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            font-weight: 700;
            color: var(--espresso);
        }

        .status {
            padding: 8px 16px;
            border-radius: 25px;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.5px;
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

        .details {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 24px;
            padding: 25px 0;
        }

        .detail-label {
            display: block;
            color: var(--mocha);
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 7px;
        }

        .detail-value {
            color: var(--deep-coffee);
            font-weight: 600;
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        .amount {
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            font-weight: 700;
            color: #9A713E;
        }

        .items-section {
            background: #F8F5EF;
            border: 1px solid #EEE5D9;
            border-radius: 12px;
            padding: 22px;
            margin: 5px 0 27px;
        }

        .items-section h2,
        .tracking-title {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            color: var(--espresso);
            margin: 0 0 18px;
        }

        .item-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 14px 0;
            border-bottom: 1px solid #E6DDD1;
            font-size: 13px;
        }

        .item-row:last-child {
            border-bottom: none;
        }

        .item-name {
            font-weight: 600;
            color: var(--deep-coffee);
        }

        .item-quantity {
            color: var(--mocha);
            font-size: 12px;
            margin-top: 5px;
        }

        .item-price {
            font-weight: 700;
            color: #9A713E;
            white-space: nowrap;
        }

        .tracking {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            position: relative;
            margin: 22px 5px 15px;
        }

        .tracking::before {
            content: "";
            position: absolute;
            height: 4px;
            background: #E8E0D5;
            top: 14px;
            left: 12%;
            right: 12%;
            border-radius: 5px;
        }

        .tracking-step {
            position: relative;
            z-index: 1;
            width: 25%;
            text-align: center;
            font-size: 11px;
            color: #A69B8C;
        }

        .circle {
            width: 31px;
            height: 31px;
            border-radius: 50%;
            background: #E8E0D5;
            color: var(--mocha);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 10px;
            font-size: 13px;
            font-weight: 700;
            border: 3px solid var(--white);
        }

        .tracking-step.completed {
            color: var(--deep-coffee);
            font-weight: 700;
        }

        .tracking-step.completed .circle {
            background: var(--champagne);
            color: var(--espresso);
        }

        .cancelled-message {
            background: #FFF0EE;
            color: #A12D22;
            padding: 15px;
            border-radius: 9px;
            font-size: 13px;
            margin-top: 15px;
            border: 1px solid #F2D2CE;
        }

        .tracking-note {
            color: var(--mocha);
            font-size: 12px;
            text-align: center;
            margin-top: 20px;
            line-height: 1.6;
        }

        .empty {
            background: var(--white);
            border: 1px solid #E8DFD3;
            padding: 55px 25px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 6px 22px rgba(36,25,20,0.05);
        }

        .empty-icon {
            font-size: 45px;
            margin-bottom: 18px;
        }

        .empty h2 {
            font-family: 'Playfair Display', serif;
            color: var(--espresso);
            font-size: 28px;
            margin-bottom: 12px;
        }

        .empty p {
            color: var(--mocha);
            font-size: 14px;
            line-height: 1.7;
        }

        .btn {
            display: inline-block;
            background: var(--deep-coffee);
            color: var(--ivory);
            padding: 13px 27px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 600;
            font-size: 13px;
            margin-top: 22px;
            transition: 0.3s;
        }

        .btn:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .view-details-btn,
        .reorder-btn {
            display: inline-block;
            margin-top: 21px;
            padding: 12px 22px;
            text-decoration: none;
            border-radius: 25px;
            font-family: 'DM Sans', sans-serif;
            font-size: 12px;
            font-weight: 700;
            transition: 0.3s;
            cursor: pointer;
        }

        .view-details-btn {
            background: var(--champagne);
            color: var(--espresso);
        }

        .view-details-btn:hover {
            background: var(--deep-coffee);
            color: var(--ivory);
        }

        .reorder-btn {
            background: var(--deep-coffee);
            color: var(--ivory);
            border: none;
            margin-left: 10px;
        }

        .reorder-btn:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 35px;
            color: var(--mocha);
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            transition: 0.3s;
        }

        .back:hover {
            color: var(--espresso);
        }

        footer {
            background: var(--espresso);
            color: var(--ivory);
            text-align: center;
            padding: 27px 15px;
            margin-top: 65px;
            font-size: 12px;
            line-height: 1.8;
        }

        footer span {
            color: var(--champagne);
        }

        @media(max-width: 900px) {
            header {
                flex-wrap: wrap;
            }

            nav {
                gap: 16px;
            }
        }

        @media(max-width: 650px) {
            header {
                flex-direction: column;
                padding: 18px 15px;
            }

            nav {
                justify-content: center;
                flex-wrap: wrap;
                gap: 15px;
            }

            .container {
                padding: 45px 15px 0;
            }

            .order-card {
                padding: 19px;
            }

            .details {
                grid-template-columns: 1fr;
                gap: 18px;
            }

            .tracking-step {
                font-size: 9px;
            }

            .circle {
                width: 27px;
                height: 27px;
            }

            .reorder-btn {
                margin-left: 0;
            }

            .view-details-btn,
            .reorder-btn {
                margin-right: 5px;
            }

            .items-section {
                padding: 16px;
            }
        }
    </style>
</head>

<body>

<header>
    <a class="logo" href="<%= context %>/">
        Musafir <span>Café.</span>
    </a>

    <nav>
        <a href="<%= context %>/">Home</a>
        <a href="<%= context %>/menu">Menu</a>
        <a href="<%= context %>/about.jsp">About</a>
        <a href="<%= context %>/#gallery">Gallery</a>
        <a href="<%= context %>/contact.jsp">Contact</a>

        <% if (isCustomer) { %>
            <a href="<%= context %>/my-orders">My Orders</a>
            <a href="<%= context %>/cart">My Cart</a>
            <a href="<%= context %>/logout">Logout</a>

        <% } else if (isAdmin) { %>
            <a href="<%= context %>/admin/dashboard">Dashboard</a>
            <a href="<%= context %>/admin/menu">Manage Menu</a>
            <a href="<%= context %>/admin/orders">Manage Orders</a>
            <a href="<%= context %>/logout">Logout</a>
        <% } %>
    </nav>
</header>

<div class="container">

    <div class="page-heading">
        <div class="eyebrow">Your Café Journey</div>
        <h1>My Orders</h1>
        <p class="subtitle">
            Your complete order history at Musafir Café.
        </p>
        <div class="heading-line"></div>
    </div>

    <% if (orders.isEmpty()) { %>

        <div class="empty">
            <div class="empty-icon">☕</div>
            <h2>No Orders Yet!</h2>
            <p>Your delicious journey starts with your first order.</p>

            <a class="btn"
               href="<%= context %>/menu">
                Explore Menu
            </a>
        </div>

    <% } else { %>

        <% for (Map<String, Object> order : orders) {

            String status = order.get("status") == null
                ? "PENDING"
                : order.get("status").toString().toUpperCase();

            String statusClass = "status-pending";
            int currentStep = 0;

            if ("CONFIRMED".equals(status)) {
                statusClass = "status-confirmed";
                currentStep = 1;
            } else if ("PREPARING".equals(status)) {
                statusClass = "status-preparing";
                currentStep = 2;
            } else if ("DELIVERED".equals(status)) {
                statusClass = "status-delivered";
                currentStep = 3;
            } else if ("CANCELLED".equals(status)) {
                statusClass = "status-cancelled";
            }

            String orderType = order.get("orderType") == null
                ? "" : order.get("orderType").toString();

            String orderTypeText = "Not specified";

            if ("DINE_IN".equals(orderType)) {
                orderTypeText = "Dine-in at Café";
            } else if ("TAKEAWAY".equals(orderType)) {
                orderTypeText = "Takeaway / Pickup";
            } else if ("HOME_DELIVERY".equals(orderType)) {
                orderTypeText = "Home Delivery";
            }

            String payment = order.get("paymentMethod") == null
                ? "Not specified"
                : order.get("paymentMethod").toString();

            if ("COD".equals(payment)) {
                payment = "Cash Payment";
            } else if ("UPI_DEMO".equals(payment)) {
                payment = "UPI Demo";
            } else if ("CARD_DEMO".equals(payment)) {
                payment = "Card Demo";
            }

            Timestamp orderDate =
                (Timestamp) order.get("orderDate");

            List<Map<String, Object>> items =
                (List<Map<String, Object>>) order.get("items");

            Object orderId = order.get("orderId");

        %>

        <div class="order-card">

            <div class="order-top">
                <div class="order-id">
                    Order #<%= escapeHtml(orderId) %>
                </div>

                <div class="status <%= statusClass %>">
                    <%= escapeHtml(status) %>
                </div>
            </div>

            <div class="details">

                <div>
                    <span class="detail-label">Order Date</span>
                    <div class="detail-value">
                        <%= orderDate == null
                            ? "Not available"
                            : dateFormat.format(orderDate) %>
                    </div>
                </div>

                <div>
                    <span class="detail-label">Total Amount</span>
                    <div class="amount">
                        ₹<%= formatAmount(order.get("totalAmount")) %>
                    </div>
                </div>

                <div>
                    <span class="detail-label">Order Type</span>
                    <div class="detail-value">
                        <%= escapeHtml(orderTypeText) %>
                    </div>
                </div>

                <div>
                    <span class="detail-label">Payment Method</span>
                    <div class="detail-value">
                        <%= escapeHtml(payment) %>
                    </div>
                </div>

                <% if ("HOME_DELIVERY".equals(orderType)) { %>
                    <div>
                        <span class="detail-label">Delivery Address</span>
                        <div class="detail-value">
                            <%= order.get("deliveryAddress") == null
                                ? "Not specified"
                                : escapeHtml(order.get("deliveryAddress")) %>
                        </div>
                    </div>
                <% } %>

            </div>

            <div class="items-section">

                <h2>Items Ordered</h2>

                <% if (items == null || items.isEmpty()) { %>

                    <p>No item details available for this order.</p>

                <% } else { %>

                    <% for (Map<String, Object> item : items) { %>

                        <div class="item-row">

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

                <% } %>

            </div>

            <h2 class="tracking-title">Order Tracking</h2>

            <% if ("CANCELLED".equals(status)) { %>

                <div class="cancelled-message">
                    This order has been cancelled.
                </div>

            <% } else { %>

                <div class="tracking">

                    <div class="tracking-step completed">
                        <div class="circle">✓</div>
                        <span>Pending</span>
                    </div>

                    <div class="tracking-step <%= currentStep >= 1 ? "completed" : "" %>">
                        <div class="circle">
                            <%= currentStep >= 1 ? "✓" : "2" %>
                        </div>
                        <span>Confirmed</span>
                    </div>

                    <div class="tracking-step <%= currentStep >= 2 ? "completed" : "" %>">
                        <div class="circle">
                            <%= currentStep >= 2 ? "✓" : "3" %>
                        </div>
                        <span>Preparing</span>
                    </div>

                    <div class="tracking-step <%= currentStep >= 3 ? "completed" : "" %>">
                        <div class="circle">
                            <%= currentStep >= 3 ? "✓" : "4" %>
                        </div>
                        <span>Delivered</span>
                    </div>

                </div>

                <p class="tracking-note">
                    <% if ("DELIVERED".equals(status)) { %>
                        Your order has been completed. Thank you!
                    <% } else if ("PREPARING".equals(status)) { %>
                        Your delicious order is being prepared.
                    <% } else if ("CONFIRMED".equals(status)) { %>
                        Your order has been confirmed by the café.
                    <% } else { %>
                        Your order is waiting for confirmation.
                    <% } %>
                </p>

            <% } %>

            <a class="view-details-btn"
               href="<%= context %>/order-details?id=<%= escapeHtml(orderId) %>">
                View Details →
            </a>

            <% if (items != null && !items.isEmpty()) { %>

                <form action="<%= context %>/reorder"
                      method="post"
                      style="display:inline;">

                    <input type="hidden"
                           name="orderId"
                           value="<%= escapeHtml(orderId) %>">

                    <button type="submit" class="reorder-btn">
                        ↻ Order Again
                    </button>

                </form>

            <% } %>

        </div>

        <% } %>

    <% } %>

    <a class="back"
       href="<%= context %>/menu">
        ← Back to Menu
    </a>

</div>

<footer>
    © 2026 <span>Musafir Café.</span> All Rights Reserved.
    <br>
    A place for coffee, conversations and great food.
</footer>

</body>
</html>
