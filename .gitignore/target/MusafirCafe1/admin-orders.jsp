
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Orders | Musafir Café</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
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
            --success: #416B50;
            --danger: #A63E36;
        }

        body {
            margin: 0;
            background: var(--ivory);
            color: var(--espresso);
            font-family: 'Poppins', sans-serif;
        }

        /* HEADER */

        header {
            background: var(--espresso);
            color: var(--ivory);
            padding: 22px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 4px 18px rgba(36,25,20,.12);
        }

        header h1 {
            font-family: 'Playfair Display', serif;
            margin: 0;
            font-size: 27px;
            color: var(--champagne);
        }

        header nav {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 22px;
        }

        header a {
            color: var(--ivory);
            text-decoration: none;
            font-size: 12px;
            transition: .3s;
        }

        header a:hover {
            color: var(--champagne);
        }

        /* MAIN */

        .container {
            width: 92%;
            max-width: 1250px;
            margin: 45px auto;
        }

        .page-label {
            color: var(--mocha);
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .page-title {
            font-family: 'Playfair Display', serif;
            font-size: 37px;
            margin: 0 0 10px;
        }

        .subtitle {
            color: var(--mocha);
            font-size: 13px;
            margin-bottom: 30px;
            line-height: 1.8;
        }

        /* MESSAGES */

        .message {
            padding: 15px 18px;
            border-radius: 7px;
            margin-bottom: 20px;
            background: #E8EFE6;
            color: #315A3D;
            border-left: 4px solid var(--success);
            font-size: 13px;
        }

        .error {
            background: #F8E8E5;
            color: #92342E;
            border-left-color: var(--danger);
        }

        /* EMPTY STATE */

        .empty {
            background: var(--white);
            padding: 55px 25px;
            border-radius: 12px;
            text-align: center;
            border: 1px solid var(--taupe);
            box-shadow: 0 5px 20px rgba(36,25,20,.04);
        }

        .empty-icon {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .empty h2 {
            font-family: 'Playfair Display', serif;
            font-size: 26px;
            margin-bottom: 10px;
        }

        .empty p {
            color: var(--mocha);
            font-size: 13px;
        }

        /* ORDER CARDS */

        .order-card {
            background: var(--white);
            border-radius: 12px;
            padding: 27px;
            margin-bottom: 25px;
            border: 1px solid var(--taupe);
            border-left: 5px solid var(--champagne);
            box-shadow: 0 5px 20px rgba(36,25,20,.045);
            transition: .3s;
        }

        .order-card:hover {
            box-shadow: 0 10px 27px rgba(36,25,20,.09);
        }

        .order-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            border-bottom: 1px solid #EAE3D8;
            padding-bottom: 18px;
            margin-bottom: 22px;
        }

        .order-heading h2 {
            margin: 0;
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            color: var(--espresso);
        }

        .status {
            display: inline-block;
            padding: 7px 14px;
            border-radius: 20px;
            background: #F4EBD7;
            color: var(--mocha);
            font-size: 11px;
            font-weight: 600;
            letter-spacing: .5px;
        }

        /* DETAILS */

        .details {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px 30px;
            margin-bottom: 25px;
        }

        .detail {
            font-size: 13px;
            color: var(--coffee);
            overflow-wrap: anywhere;
            line-height: 1.8;
        }

        .detail strong {
            display: block;
            color: var(--mocha);
            font-size: 11px;
            letter-spacing: .7px;
            text-transform: uppercase;
            margin-bottom: 4px;
        }

        /* ORDERED ITEMS */

        .items-title {
            font-family: 'Playfair Display', serif;
            font-size: 21px;
            margin: 24px 0 13px;
            color: var(--espresso);
        }

        .table-wrap {
            overflow-x: auto;
            border-radius: 8px;
            border: 1px solid #EAE3D8;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 500px;
        }

        th, td {
            padding: 13px 15px;
            text-align: left;
            border-bottom: 1px solid #EAE3D8;
            font-size: 12px;
        }

        th {
            background: var(--espresso);
            color: var(--champagne);
            font-weight: 600;
            letter-spacing: .4px;
        }

        td {
            color: var(--coffee);
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        tbody tr:hover {
            background: #FCFAF6;
        }

        /* TOTAL */

        .total {
            text-align: right;
            font-size: 18px;
            font-weight: 600;
            color: var(--espresso);
            margin-top: 20px;
            padding: 15px;
            background: var(--ivory);
            border-radius: 7px;
        }

        /* STATUS FORM */

        .status-form {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 22px;
            padding-top: 20px;
            border-top: 1px solid #EAE3D8;
        }

        .status-form label {
            font-size: 12px;
            color: var(--coffee);
        }

        select {
            padding: 11px 14px;
            border: 1px solid var(--taupe);
            border-radius: 6px;
            font-family: inherit;
            font-size: 12px;
            color: var(--espresso);
            background: var(--white);
            outline: none;
            cursor: pointer;
        }

        select:focus {
            border-color: var(--champagne);
            box-shadow: 0 0 0 3px rgba(197,161,107,.15);
        }

        button {
            padding: 11px 19px;
            background: var(--espresso);
            color: var(--white);
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-family: inherit;
            font-size: 12px;
            font-weight: 500;
            transition: .3s;
        }

        button:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        /* FOOTER */

        footer {
            background: var(--espresso);
            text-align: center;
            padding: 27px 15px;
            color: var(--taupe);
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

            .details {
                grid-template-columns: 1fr;
                gap: 14px;
            }

            header {
                padding: 20px 5%;
            }

            header nav {
                gap: 14px;
            }

            .container {
                width: 94%;
                margin: 30px auto;
            }

            .page-title {
                font-size: 30px;
            }

            .order-card {
                padding: 18px;
            }

            .order-heading h2 {
                font-size: 21px;
            }

            .status-form {
                align-items: stretch;
                flex-direction: column;
            }

            .status-form select,
            .status-form button {
                width: 100%;
            }

            .total {
                font-size: 16px;
            }
        }
    </style>
</head>

<body>

<header>

    <h1>Musafir Café | Admin</h1>

    <nav>
        <a href="${pageContext.request.contextPath}/admin/dashboard">
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/admin/menu">
            Manage Menu
        </a>

        <a href="${pageContext.request.contextPath}/logout">
            Logout
        </a>
    </nav>

</header>

<main class="container">

    <div class="page-label">Administration Panel</div>

    <h1 class="page-title">Manage Orders</h1>

    <p class="subtitle">
        View customer orders, review order details
        and manage their processing status.
    </p>

    <c:if test="${not empty sessionScope.adminOrderMessage}">
        <div class="message">
            <c:out value="${sessionScope.adminOrderMessage}"/>
        </div>
        <c:remove var="adminOrderMessage" scope="session"/>
    </c:if>

    <c:if test="${not empty sessionScope.adminOrderError}">
        <div class="message error">
            <c:out value="${sessionScope.adminOrderError}"/>
        </div>
        <c:remove var="adminOrderError" scope="session"/>
    </c:if>

    <c:choose>

        <c:when test="${empty orders}">
            <div class="empty">
                <div class="empty-icon">☕</div>
                <h2>No Orders Yet</h2>
                <p>Customer orders will appear here when they are placed.</p>
            </div>
        </c:when>

        <c:otherwise>

            <c:forEach var="order" items="${orders}">

                <section class="order-card">

                    <div class="order-heading">

                        <h2>
                            Order #<c:out value="${order.orderId}"/>
                        </h2>

                        <span class="status">
                            <c:out value="${order.status}"/>
                        </span>

                    </div>

                    <div class="details">

                        <div class="detail">
                            <strong>Customer Name</strong>
                            <c:out value="${order.fullName}"/>
                        </div>

                        <div class="detail">
                            <strong>Email</strong>
                            <c:out value="${order.email}"/>
                        </div>

                        <div class="detail">
                            <strong>Phone</strong>
                            <c:out value="${order.phone}" default="Not provided"/>
                        </div>

                        <div class="detail">
                            <strong>Order Date</strong>

                            <c:choose>
                                <c:when test="${not empty order.orderDate}">
                                    <fmt:formatDate value="${order.orderDate}"
                                        pattern="dd MMM yyyy, hh:mm a"/>
                                </c:when>

                                <c:otherwise>
                                    Not available
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="detail">
                            <strong>Order Type</strong>

                            <c:choose>
                                <c:when test="${order.orderType eq 'DINE_IN'}">
                                    Dine-in at Café
                                </c:when>

                                <c:when test="${order.orderType eq 'TAKEAWAY'}">
                                    Takeaway / Pickup
                                </c:when>

                                <c:when test="${order.orderType eq 'HOME_DELIVERY'}">
                                    Home Delivery
                                </c:when>

                                <c:otherwise>
                                    Not specified
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <c:if test="${order.orderType eq 'HOME_DELIVERY'}">
                            <div class="detail">
                                <strong>Delivery Address</strong>

                                <c:out value="${order.deliveryAddress}"
                                       default="Not provided"/>
                            </div>
                        </c:if>

                        <div class="detail">
                            <strong>Payment Method</strong>

                            <c:choose>
                                <c:when test="${order.paymentMethod eq 'COD'}">
                                    Cash Payment
                                </c:when>

                                <c:when test="${order.paymentMethod eq 'UPI_DEMO'}">
                                    UPI Demo
                                </c:when>

                                <c:when test="${order.paymentMethod eq 'CARD_DEMO'}">
                                    Card Demo
                                </c:when>

                                <c:otherwise>
                                    <c:out value="${order.paymentMethod}"
                                           default="Not specified"/>
                                </c:otherwise>
                            </c:choose>
                        </div>

                    </div>

                    <h3 class="items-title">Ordered Items</h3>

                    <div class="table-wrap">

                        <table>

                            <thead>
                                <tr>
                                    <th>Item Name</th>
                                    <th>Quantity</th>
                                    <th>Price</th>
                                    <th>Subtotal</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="item" items="${order.items}">

                                    <tr>

                                        <td>
                                            <c:out value="${item.itemName}"/>
                                        </td>

                                        <td>
                                            <c:out value="${item.quantity}"/>
                                        </td>

                                        <td>
                                            ₹<fmt:formatNumber value="${item.price}"
                                                minFractionDigits="2"
                                                maxFractionDigits="2"/>
                                        </td>

                                        <td>
                                            ₹<fmt:formatNumber value="${item.subtotal}"
                                                minFractionDigits="2"
                                                maxFractionDigits="2"/>
                                        </td>

                                    </tr>

                                </c:forEach>

                            </tbody>

                        </table>

                    </div>

                    <div class="total">
                        Order Total:
                        ₹<fmt:formatNumber value="${order.totalAmount}"
                            minFractionDigits="2"
                            maxFractionDigits="2"/>
                    </div>

                    <form class="status-form"
                          method="post"
                          action="${pageContext.request.contextPath}/admin/orders">

                        <input type="hidden"
                               name="orderId"
                               value="<c:out value='${order.orderId}'/>">

                        <label>
                            <strong>Update Order Status:</strong>
                        </label>

                        <select name="status" required>

                            <option value="PENDING"
                                ${order.status eq 'PENDING' ? 'selected' : ''}>
                                Pending
                            </option>

                            <option value="CONFIRMED"
                                ${order.status eq 'CONFIRMED' ? 'selected' : ''}>
                                Confirmed
                            </option>

                            <option value="PREPARING"
                                ${order.status eq 'PREPARING' ? 'selected' : ''}>
                                Preparing
                            </option>

                            <option value="DELIVERED"
                                ${order.status eq 'DELIVERED' ? 'selected' : ''}>
                                Delivered
                            </option>

                            <option value="CANCELLED"
                                ${order.status eq 'CANCELLED' ? 'selected' : ''}>
                                Cancelled
                            </option>

                        </select>

                        <button type="submit">
                            Update Status →
                        </button>

                    </form>

                </section>

            </c:forEach>

        </c:otherwise>

    </c:choose>

</main>

<footer>
    <strong>Musafir Café</strong>
    <p>Good Food. Warm Moments. Beautiful Journeys.</p>
    <p>© 2026 Musafir Café. All Rights Reserved.</p>
</footer>

</body>
</html>
