
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
    response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    if (session.getAttribute("userId") == null ||
        !"ADMIN".equalsIgnoreCase(
            String.valueOf(session.getAttribute("role")))) {

        response.sendRedirect(
            request.getContextPath() + "/login");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Musafir Café | Admin Dashboard</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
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
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: var(--ivory);
            color: var(--espresso);
            min-height: 100vh;
        }

        header {
            background: var(--espresso);
            color: var(--ivory);
            padding: 23px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 4px 18px rgba(36,25,20,.15);
        }

        header h2 {
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            color: var(--champagne);
        }

        .logout {
            color: var(--espresso);
            background: var(--champagne);
            padding: 11px 24px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: 600;
            font-size: 13px;
            transition: .3s;
        }

        .logout:hover {
            background: var(--ivory);
            transform: translateY(-2px);
        }

        .container {
            max-width: 1400px;
            margin: auto;
            padding: 65px 7%;
        }

        .welcome-label {
            color: var(--mocha);
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 39px;
            margin-bottom: 12px;
            color: var(--espresso);
        }

        .subtitle {
            color: var(--mocha);
            font-size: 14px;
            margin-bottom: 45px;
            line-height: 1.8;
        }

        .dashboard-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 22px;
        }

        .dashboard-heading h2 {
            font-family: 'Playfair Display', serif;
            font-size: 25px;
        }

        .admin-badge {
            display: inline-block;
            background: rgba(197,161,107,.18);
            color: var(--mocha);
            border: 1px solid var(--champagne);
            padding: 7px 14px;
            border-radius: 30px;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 1px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }

        .card {
            background: var(--white);
            padding: 32px 28px;
            border-radius: 12px;
            border: 1px solid var(--taupe);
            box-shadow: 0 5px 18px rgba(36,25,20,.05);
            transition: .3s;
        }

        .card:hover {
            transform: translateY(-7px);
            box-shadow: 0 14px 30px rgba(36,25,20,.12);
            border-color: var(--champagne);
        }

        .card-icon {
            width: 55px;
            height: 55px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: var(--ivory);
            border-radius: 10px;
            color: var(--coffee);
            font-size: 25px;
            margin-bottom: 22px;
        }

        .card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            margin-bottom: 12px;
            color: var(--espresso);
        }

        .card p {
            color: var(--mocha);
            font-size: 13px;
            margin-bottom: 25px;
            line-height: 1.8;
            min-height: 48px;
        }

        .card a {
            display: inline-block;
            background: var(--espresso);
            color: var(--white);
            padding: 11px 19px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 12px;
            font-weight: 500;
            transition: .3s;
        }

        .card a:hover {
            background: var(--champagne);
            color: var(--espresso);
        }

        .footer {
            text-align: center;
            padding: 25px 15px;
            color: var(--mocha);
            font-size: 12px;
            border-top: 1px solid var(--taupe);
            margin-top: 35px;
        }

        .footer strong {
            color: var(--coffee);
        }

        @media(max-width: 600px) {
            header {
                padding: 20px 5%;
            }

            header h2 {
                font-size: 23px;
            }

            .container {
                padding: 40px 5%;
            }

            h1 {
                font-size: 30px;
            }

            .cards {
                grid-template-columns: 1fr;
            }

            .card p {
                min-height: auto;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>Musafir Café | Admin</h2>

    <a class="logout"
       href="${pageContext.request.contextPath}/logout">
       Logout
    </a>
</header>

<div class="container">

    <div class="welcome-label">Administration Panel</div>

    <h1>
        Welcome,
        <c:out value="${sessionScope.userName}" default="Admin"/>!
    </h1>

    <p class="subtitle">
        Manage your café operations, menu and customer orders
        from one convenient place.
    </p>

    <div class="dashboard-heading">
        <h2>Dashboard Overview</h2>
        <span class="admin-badge">ADMIN ACCESS</span>
    </div>

    <div class="cards">

        <div class="card">
            <div class="card-icon">☕</div>
            <h3>Menu Management</h3>
            <p>
                Add menu items, update prices,
                edit descriptions and manage availability.
            </p>
            <a href="${pageContext.request.contextPath}/admin/menu">
                Manage Menu →
            </a>
        </div>

        <div class="card">
            <div class="card-icon">▤</div>
            <h3>Order Management</h3>
            <p>
                View customer orders and manage
                their order status and processing.
            </p>
            <a href="${pageContext.request.contextPath}/admin/orders">
                Manage Orders →
            </a>
        </div>

        <div class="card">
            <div class="card-icon">⌂</div>
            <h3>Customer Menu</h3>
            <p>
                Explore the menu displayed to customers
                and review the café's available items.
            </p>
            <a href="${pageContext.request.contextPath}/menu">
                View Menu →
            </a>
        </div>

    </div>

    <div class="footer">
        <strong>Musafir Café</strong>
        <p>Good Food. Warm Moments. Beautiful Journeys.</p>
        <p>© 2026 Musafir Café. All Rights Reserved.</p>
    </div>

</div>

</body>
</html>
