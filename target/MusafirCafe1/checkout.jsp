
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout | Musafir Café</title>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">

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
            font-family: 'DM Sans', sans-serif;
            background: var(--ivory);
            color: var(--espresso);
        }

        header {
            background: var(--espresso);
            padding: 19px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 18px rgba(0,0,0,0.12);
        }

        header h2 {
            font-family: 'Playfair Display', serif;
            color: var(--white);
            font-size: 25px;
        }

        header h2 span {
            color: var(--champagne);
        }

        header a {
            color: var(--white);
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            border: 1px solid rgba(197,161,107,0.55);
            padding: 10px 17px;
            border-radius: 30px;
            transition: 0.3s;
        }

        header a:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .page-heading {
            text-align: center;
            padding: 55px 15px 48px;
            background: linear-gradient(135deg, var(--coffee), var(--espresso));
            color: var(--white);
        }

        .page-heading h1 {
            font-family: 'Playfair Display', serif;
            font-size: 43px;
            margin-bottom: 10px;
        }

        .page-heading p {
            color: var(--taupe);
            font-size: 14px;
        }

        .heading-line {
            width: 65px;
            height: 3px;
            background: var(--champagne);
            margin: 17px auto 0;
        }

        .container {
            max-width: 1150px;
            margin: 45px auto;
            padding: 0 22px;
            display: grid;
            grid-template-columns: 1.2fr 0.8fr;
            gap: 30px;
            align-items: start;
        }

        .panel {
            background: var(--white);
            padding: 32px;
            border-radius: 15px;
            border: 1px solid rgba(128,99,79,0.12);
            box-shadow: 0 8px 28px rgba(36,25,20,0.06);
            margin-bottom: 25px;
        }

        .panel h2 {
            font-family: 'Playfair Display', serif;
            margin-bottom: 23px;
            font-size: 25px;
            color: var(--coffee);
        }

        .section-subtitle {
            color: var(--mocha);
            font-size: 13px;
            margin-top: -15px;
            margin-bottom: 22px;
        }

        .form-label {
            display: block;
            margin: 18px 0 9px;
            font-weight: 700;
            font-size: 14px;
            color: var(--coffee);
        }

        textarea {
            width: 100%;
            padding: 15px;
            border: 1px solid var(--taupe);
            border-radius: 9px;
            font-family: inherit;
            font-size: 14px;
            resize: vertical;
            background: #FFFEFC;
            color: var(--espresso);
            transition: 0.2s;
        }

        textarea:focus {
            outline: none;
            border-color: var(--champagne);
            box-shadow: 0 0 0 3px rgba(197,161,107,0.16);
        }

        .option {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            padding: 18px;
            border: 1px solid #E8E0D5;
            border-radius: 11px;
            margin-bottom: 13px;
            cursor: pointer;
            transition: 0.25s;
            background: #FFFEFC;
        }

        .option:hover {
            border-color: var(--champagne);
            background: #FBF7F0;
            transform: translateY(-1px);
        }

        .option input {
            margin-top: 4px;
            accent-color: var(--coffee);
            cursor: pointer;
            flex-shrink: 0;
        }

        .option strong {
            display: block;
            margin-bottom: 6px;
            color: var(--coffee);
            font-size: 14px;
        }

        .option small {
            display: block;
            color: var(--mocha);
            line-height: 1.6;
            font-size: 12px;
        }

        .demo-note {
            display: block;
            color: #98703E;
            font-size: 11px;
            margin-top: 7px;
            font-weight: 600;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 15px;
            padding: 17px 0;
            border-bottom: 1px solid #EEE7DD;
            font-size: 14px;
        }

        .order-item span:first-child {
            line-height: 1.8;
        }

        .order-item strong {
            color: var(--coffee);
        }

        .order-item span:last-child {
            font-weight: 700;
            color: var(--coffee);
            white-space: nowrap;
        }

        .summary-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .summary-heading h2 {
            margin-bottom: 0;
        }

        .summary-tag {
            font-size: 10px;
            color: var(--mocha);
            background: var(--ivory);
            padding: 7px 11px;
            border-radius: 20px;
            font-weight: 700;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            font-size: 20px;
            font-weight: 700;
            margin-top: 22px;
            padding-top: 19px;
            border-top: 2px solid var(--champagne);
            color: var(--espresso);
        }

        .place-order {
            display: block;
            width: 100%;
            margin-top: 28px;
            background: var(--coffee);
            color: var(--white);
            border: 1px solid var(--coffee);
            padding: 17px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 0.4px;
            cursor: pointer;
            transition: 0.3s;
        }

        .place-order:hover {
            background: var(--champagne);
            color: var(--espresso);
            border-color: var(--champagne);
        }

        .place-order:disabled {
            opacity: 0.7;
            cursor: not-allowed;
        }

        .error {
            background: #FFF0EE;
            color: #A12D22;
            padding: 14px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            border-left: 4px solid #A12D22;
        }

        .empty-cart {
            text-align: center;
            padding: 38px 10px;
        }

        .empty-cart h3 {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            margin-bottom: 10px;
        }

        .empty-cart p {
            color: var(--mocha);
            font-size: 13px;
        }

        .empty-cart a {
            display: inline-block;
            margin-top: 22px;
            background: var(--coffee);
            color: var(--white);
            text-decoration: none;
            padding: 13px 25px;
            border-radius: 7px;
            font-size: 13px;
            font-weight: 600;
            transition: 0.3s;
        }

        .empty-cart a:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .summary-note {
            font-size: 12px;
            color: var(--mocha);
            margin-top: 17px;
            line-height: 1.6;
        }

        footer {
            background: var(--espresso);
            color: var(--taupe);
            text-align: center;
            padding: 25px;
            margin-top: 55px;
            font-size: 12px;
        }

        footer span {
            color: var(--champagne);
        }

        @media(max-width: 750px) {
            header {
                padding: 17px 5%;
            }

            header h2 {
                font-size: 21px;
            }

            .page-heading h1 {
                font-size: 35px;
            }

            .container {
                grid-template-columns: 1fr;
                margin-top: 28px;
                gap: 15px;
            }

            .panel {
                padding: 23px;
            }
        }

        @media(max-width: 400px) {
            header h2 {
                font-size: 18px;
            }

            header a {
                font-size: 12px;
                padding: 8px 11px;
            }

            .panel {
                padding: 19px;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>Musafir <span>Café.</span></h2>
    <a href="${pageContext.request.contextPath}/cart">
        ← Back to Cart
    </a>
</header>

<section class="page-heading">
    <h1>Checkout</h1>
    <p>Almost there! Complete your order with us.</p>
    <div class="heading-line"></div>
</section>

<div class="container">

    <div class="panel">

        <h2>Order Details</h2>
        <p class="section-subtitle">Choose how you would like to enjoy your order.</p>

        <c:if test="${not empty errorMessage}">
            <div class="error">
                <c:out value="${errorMessage}"/>
            </div>
        </c:if>

        <c:choose>

            <c:when test="${empty cartItems}">

                <div class="empty-cart">
                    <h3>Your cart is empty.</h3>
                    <p>Please add some delicious items first.</p>
                    <a href="${pageContext.request.contextPath}/menu">
                        Explore Menu
                    </a>
                </div>

            </c:when>

            <c:otherwise>

                <form method="post"
                      action="${pageContext.request.contextPath}/checkout"
                      id="checkoutForm"
                      onsubmit="return confirmOrder();">

                    <h2>Select Order Type</h2>

                    <label class="option">
                        <input type="radio"
                               name="orderType"
                               value="DINE_IN"
                               checked
                               required>

                        <span>
                            <strong>🍽️ Dine-in at Café</strong>
                            <small>Enjoy your food inside Musafir Café. No home address required.</small>
                        </span>
                    </label>

                    <label class="option">
                        <input type="radio"
                               name="orderType"
                               value="TAKEAWAY">

                        <span>
                            <strong>🥡 Takeaway / Pickup</strong>
                            <small>Collect your order directly from our café. No home address required.</small>
                        </span>
                    </label>

                    <label class="option">
                        <input type="radio"
                               name="orderType"
                               value="HOME_DELIVERY">

                        <span>
                            <strong>🏠 Home Delivery</strong>
                            <small>Get your order delivered to your home.</small>
                        </span>
                    </label>

                    <div id="addressSection" hidden>

                        <label class="form-label" for="deliveryAddress">
                            Complete Delivery Address
                        </label>

                        <textarea
                            id="deliveryAddress"
                            name="deliveryAddress"
                            rows="4"
                            maxlength="255"
                            placeholder="Enter your house number, street, area and city..."
                            disabled></textarea>

                    </div>

                    <h2 style="margin-top:35px;">
                        Select Payment Method
                    </h2>

                    <label class="option">
                        <input type="radio"
                               name="paymentMethod"
                               value="COD"
                               required>

                        <span>
                            <strong>💵 Cash Payment</strong>
                            <small>Pay in cash when receiving or collecting your order.</small>
                        </span>
                    </label>

                    <label class="option">
                        <input type="radio"
                               name="paymentMethod"
                               value="UPI_DEMO">

                        <span>
                            <strong>📱 UPI Payment</strong>
                            <small>UPI payment option for project demonstration.</small>
                            <span class="demo-note">
                                Demo only – no actual payment is processed.
                            </span>
                        </span>
                    </label>

                    <label class="option">
                        <input type="radio"
                               name="paymentMethod"
                               value="CARD_DEMO">

                        <span>
                            <strong>💳 Credit / Debit Card</strong>
                            <small>Card payment option for project demonstration.</small>
                            <span class="demo-note">
                                Demo only – no card details are collected.
                            </span>
                        </span>
                    </label>

                    <button type="submit" class="place-order" id="placeOrderButton">
                        Place My Order →
                    </button>

                </form>

            </c:otherwise>

        </c:choose>

    </div>

    <div class="panel">

        <div class="summary-heading">
            <h2>Your Order Summary</h2>
            <span class="summary-tag">ORDER SUMMARY</span>
        </div>

        <c:forEach var="item" items="${cartItems}">

            <div class="order-item">

                <span>
                    <strong>
                        <c:out value="${item.itemName}"/>
                    </strong>
                    <br>
                    Quantity: <c:out value="${item.quantity}"/>
                </span>

                <span>
                    ₹<fmt:formatNumber
                        value="${item.subtotal}"
                        minFractionDigits="2"
                        maxFractionDigits="2"/>
                </span>

            </div>

        </c:forEach>

        <div class="total-row">
            <span>Total</span>

            <span>
                ₹<fmt:formatNumber
                    value="${cartTotal}"
                    minFractionDigits="2"
                    maxFractionDigits="2"/>
            </span>
        </div>

        <p class="summary-note">
            Delivery charges, if applicable, are not included.
        </p>

    </div>

</div>

<footer>
    © 2026 Musafir Café. All Rights Reserved.
    <br>
    <span>A Taste Worth Travelling For.</span>
</footer>

<script>
    const orderTypeInputs =
        document.querySelectorAll('input[name="orderType"]');

    const addressSection =
        document.getElementById('addressSection');

    const deliveryAddress =
        document.getElementById('deliveryAddress');

    const checkoutForm =
        document.getElementById('checkoutForm');

    const placeOrderButton =
        document.getElementById('placeOrderButton');

    let orderSubmitting = false;

    function updateAddressField() {

        const selected =
            document.querySelector('input[name="orderType"]:checked');

        const isDelivery =
            selected && selected.value === 'HOME_DELIVERY';

        addressSection.hidden = !isDelivery;

        deliveryAddress.disabled = !isDelivery;
        deliveryAddress.required = isDelivery;

        if (!isDelivery) {
            deliveryAddress.value = '';
        }
    }

    orderTypeInputs.forEach(function(input) {
        input.addEventListener('change', updateAddressField);
    });

    updateAddressField();

    function confirmOrder() {

        if (orderSubmitting) {
            return false;
        }

        const selectedOrder =
            document.querySelector('input[name="orderType"]:checked');

        const selectedPayment =
            document.querySelector('input[name="paymentMethod"]:checked');

        if (!selectedOrder) {
            alert("Please select an order type.");
            return false;
        }

        if (!selectedPayment) {
            alert("Please select a payment method.");
            return false;
        }

        if (selectedOrder.value === 'HOME_DELIVERY') {

            if (deliveryAddress.value.trim() === '') {
                alert("Please enter your complete delivery address.");
                deliveryAddress.focus();
                return false;
            }
        }

        const orderNames = {
            'DINE_IN': 'Dine-in at Café',
            'TAKEAWAY': 'Takeaway / Pickup',
            'HOME_DELIVERY': 'Home Delivery'
        };

        const paymentNames = {
            'COD': 'Cash Payment',
            'UPI_DEMO': 'UPI Demo',
            'CARD_DEMO': 'Card Demo'
        };

        const message =
            "Please confirm your order.\n\n" +
            "Order Type: " + orderNames[selectedOrder.value] + "\n" +
            "Payment Method: " + paymentNames[selectedPayment.value] +
            "\n\nDo you want to place this order?";

        const confirmed = window.confirm(message);

        if (!confirmed) {
            return false;
        }

        orderSubmitting = true;

        placeOrderButton.disabled = true;
        placeOrderButton.textContent = "Placing Your Order...";

        return true;
    }
</script>

</body>
</html>
