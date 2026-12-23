
<%@ page contentType="text/html;charset=UTF-8" %>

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

        try {
            return new java.math.BigDecimal(value.toString())
                .setScale(2, java.math.RoundingMode.HALF_UP)
                .toString();
        } catch (NumberFormatException e) {
            return "0.00";
        }
    }
%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Object orderId = request.getAttribute("orderId");

    // Support both PlaceOrderServlet and CheckoutServlet.
    if (orderId == null) {
        orderId = session.getAttribute("lastOrderId");
    }

    if (orderId == null) {
        response.sendRedirect(request.getContextPath() + "/menu");
        return;
    }

    Object orderType = session.getAttribute("lastOrderType");
    Object paymentMethod = session.getAttribute("lastOrderPaymentMethod");
    Object orderTotal = session.getAttribute("lastOrderTotal");

    String orderTypeText = "Not specified";

    if (orderType != null) {
        String type = orderType.toString();

        if ("DINE_IN".equals(type)) {
            orderTypeText = "Dine-in at Café";
        } else if ("TAKEAWAY".equals(type)) {
            orderTypeText = "Takeaway / Pickup";
        } else if ("HOME_DELIVERY".equals(type)) {
            orderTypeText = "Home Delivery";
        }
    }

    String paymentText = "Not specified";

    if (paymentMethod != null) {
        String method = paymentMethod.toString();

        if ("COD".equals(method)) {
            paymentText = "Cash on Delivery";
        } else if ("UPI_DEMO".equals(method)) {
            paymentText = "UPI Demo";
        } else if ("CARD_DEMO".equals(method)) {
            paymentText = "Card Demo";
        } else {
            paymentText = method;
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Successful | Musafir Café</title>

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
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 25px 15px;
            background:
                radial-gradient(circle at top, #E8DCCB, transparent 55%),
                var(--ivory);
            color: var(--espresso);
            font-family: 'DM Sans', sans-serif;
        }

        .success-card {
            background: var(--white);
            max-width: 540px;
            width: 100%;
            padding: 45px 38px;
            border: 1px solid #E8DFD3;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 15px 45px rgba(36,25,20,0.10);
            animation: appear 0.5s ease;
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: translateY(15px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .brand {
            font-family: 'Playfair Display', serif;
            font-size: 25px;
            font-weight: 700;
            color: var(--espresso);
            margin-bottom: 32px;
        }

        .brand span {
            color: var(--champagne);
        }

        .check {
            width: 82px;
            height: 82px;
            border-radius: 50%;
            background: #F1E8D8;
            color: #85663C;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 23px;
            font-size: 42px;
            font-weight: 600;
            border: 2px solid var(--champagne);
        }

        .eyebrow {
            color: #9A713E;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 11px;
            font-weight: 700;
            margin-bottom: 12px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(32px, 5vw, 40px);
            margin-bottom: 13px;
            color: var(--espresso);
        }

        .intro {
            color: var(--mocha);
            line-height: 1.8;
            font-size: 14px;
        }

        .order-number {
            background: var(--ivory);
            border: 1px dashed var(--champagne);
            padding: 17px;
            border-radius: 12px;
            margin: 27px 0;
            font-weight: 700;
            color: var(--deep-coffee);
            font-size: 17px;
        }

        .details {
            background: #FCFAF6;
            border: 1px solid #EEE7DD;
            padding: 20px;
            border-radius: 13px;
            text-align: left;
            margin-bottom: 22px;
        }

        .details-heading {
            font-family: 'Playfair Display', serif;
            font-size: 19px;
            color: var(--espresso);
            margin-bottom: 12px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 12px 0;
            border-bottom: 1px solid #EEE7DD;
            font-size: 13px;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-row span {
            color: var(--mocha);
        }

        .detail-row strong {
            color: var(--deep-coffee);
            text-align: right;
            overflow-wrap: anywhere;
        }

        .total-row strong {
            color: #9A713E;
            font-size: 17px;
        }

        .status {
            color: #94651B !important;
            background: #FFF3D8;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
        }

        .message {
            color: var(--mocha);
            font-size: 13px;
            line-height: 1.7;
            margin-bottom: 22px;
        }

        .btn {
            display: block;
            padding: 14px;
            margin-top: 13px;
            border-radius: 28px;
            text-decoration: none;
            font-weight: 700;
            font-size: 13px;
            transition: 0.3s;
        }

        .primary {
            background: var(--deep-coffee);
            color: var(--ivory);
        }

        .primary:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .secondary {
            border: 1px solid var(--champagne);
            color: var(--deep-coffee);
        }

        .secondary:hover {
            background: var(--ivory);
        }

        .footer-note {
            margin-top: 28px;
            color: var(--mocha);
            font-size: 11px;
            line-height: 1.7;
        }

        .footer-note span {
            color: #9A713E;
        }

        @media(max-width: 480px) {
            .success-card {
                padding: 32px 20px;
            }

            .brand {
                margin-bottom: 25px;
            }

            .detail-row {
                font-size: 12px;
            }

            .order-number {
                font-size: 15px;
            }
        }
    </style>
</head>

<body>

<div class="success-card">

    <div class="brand">
        Musafir <span>Café.</span>
    </div>

    <div class="check">✓</div>

    <div class="eyebrow">Thank You For Your Order</div>

    <h1>Order Placed!</h1>

    <p class="intro">
        Your delicious journey starts here.
        Thank you for choosing Musafir Café.
        Your order has been successfully placed.
    </p>

    <div class="order-number">
        Order ID: #<%= escapeHtml(orderId) %>
    </div>

    <div class="details">

        <div class="details-heading">
            Order Summary
        </div>

        <div class="detail-row">
            <span>Order Type</span>
            <strong><%= escapeHtml(orderTypeText) %></strong>
        </div>

        <div class="detail-row">
            <span>Payment Method</span>
            <strong><%= escapeHtml(paymentText) %></strong>
        </div>

        <% if (orderTotal != null) { %>

            <div class="detail-row total-row">
                <span>Total Amount</span>
                <strong>₹<%= formatAmount(orderTotal) %></strong>
            </div>

        <% } %>

        <div class="detail-row">
            <span>Order Status</span>
            <strong class="status">Pending</strong>
        </div>

    </div>

    <p class="message">
        Your order is awaiting confirmation from the café.
        You can follow its progress from your order history.
    </p>

    <a class="btn primary"
       href="<%= request.getContextPath() %>/my-orders">
        View My Orders
    </a>

    <a class="btn secondary"
       href="<%= request.getContextPath() %>/menu">
        Continue Shopping
    </a>

    <div class="footer-note">
        © 2026 <span>Musafir Café.</span> All Rights Reserved.
        <br>
        A place for coffee, conversations and great food.
    </div>

</div>

</body>
</html>
