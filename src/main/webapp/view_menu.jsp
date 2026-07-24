<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.project.Entities.MenuItem" %>
<%@ page import="com.project.Entities.Restaurant" %>
<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.dao.MenuItemDAO" %>
<%@ page import="com.project.dao.Restaurantdao" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="currentUser" value="${sessionScope.Currentuser}" />
<c:set var="restaurantId" value="${param.restaurantId}" />
<jsp:useBean id="restaurantDao" class="com.project.dao.Restaurantdao" />
<jsp:useBean id="menuItemDao" class="com.project.dao.MenuItemDAO" />

<c:choose>
    <c:when test="${not empty param.restaurantId}">
        <c:set var="rId" value="${param.restaurantId}" />
        <c:set var="selectedRestaurant" value="${restaurantDao.getRestaurantById(rId)}" />
        <c:choose>
            <c:when test="${not empty selectedRestaurant}">
                <c:set var="menuItems" value="${menuItemDao.getMenubyrestaurant(rId)}" />
            </c:when>
            <c:otherwise>
                <c:set var="activeRestaurants" value="${restaurantDao.getAllActiveRestaurants()}" />
            </c:otherwise>
        </c:choose>
    </c:when>
    <c:otherwise>
        <c:set var="activeRestaurants" value="${restaurantDao.getAllActiveRestaurants()}" />
    </c:otherwise>
</c:choose>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bitesync - Browse Menu</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #e74c3c;
            --primary-hover: #c0392b;
            --bg-gradient: linear-gradient(135deg, #16171a 0%, #0d0e10 100%);
            --card-bg: rgba(26, 28, 33, 0.7);
            --card-border: rgba(255, 255, 255, 0.08);
            --text-main: #f3f4f6;
            --text-muted: #9ca3af;
            --sidebar-bg: rgba(20, 22, 26, 0.95);
            --success: #10b981;
            --accent: #f39c12;
            --danger: #ef4444;
        }
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }
        body {
            background: var(--bg-gradient);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
        }
        /* Navigation Bar */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            height: 70px;
            background: rgba(20, 22, 26, 0.8);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--card-border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 40px;
            z-index: 100;
        }
        .logo {
            font-size: 24px;
            font-weight: 800;
            letter-spacing: -0.5px;
            background: linear-gradient(90deg, #e74c3c 0%, #f39c12 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-decoration: none;
        }
        .nav-links {
            display: flex;
            align-items: center;
            gap: 24px;
        }
        .nav-link {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: color 0.2s ease;
        }
        .nav-link:hover, .nav-link.active {
            color: var(--text-main);
        }
        .nav-btn {
            background: linear-gradient(90deg, #e74c3c 0%, #f39c12 100%);
            padding: 8px 16px;
            border-radius: 8px;
            color: white;
            font-size: 13px;
            font-weight: 700;
            border: none;
            cursor: pointer;
            text-decoration: none;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .nav-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(231, 76, 60, 0.3);
        }
        /* Container Settings */
        .main-container {
            margin-top: 70px;
            width: 100%;
            padding: 40px;
            max-width: 1200px;
            margin-left: auto;
            margin-right: auto;
        }
        .header-title {
            font-size: 32px;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin-bottom: 8px;
        }
        .header-desc {
            color: var(--text-muted);
            font-size: 15px;
            margin-bottom: 40px;
        }
        /* Restaurant Cards Grid */
        .grid-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 30px;
        }
        .restaurant-card {
            background: var(--card-bg);
            border: 1px solid var(--card-border);
            border-radius: 16px;
            overflow: hidden;
            transition: transform 0.3s ease, border-color 0.3s ease;
            cursor: pointer;
            display: flex;
            flex-direction: column;
            text-decoration: none;
            color: inherit;
        }
        .restaurant-card:hover {
            transform: translateY(-4px);
            border-color: rgba(231, 76, 60, 0.4);
        }
        .card-img-placeholder {
            height: 180px;
            background: linear-gradient(135deg, rgba(231, 76, 60, 0.2) 0%, rgba(243, 156, 18, 0.1) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
        }
        .card-body {
            padding: 24px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .restaurant-name {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 8px;
        }
        .restaurant-addr {
            font-size: 13px;
            color: var(--text-muted);
            margin-bottom: 16px;
            line-height: 1.4;
        }
        .badge-status {
            align-self: flex-start;
            padding: 4px 10px;
            border-radius: 99px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
        }
        .badge-active {
            background: rgba(16, 185, 129, 0.15);
            color: var(--success);
            border: 1px solid rgba(16, 185, 129, 0.3);
        }
        /* Menu Items Layout */
        .back-link {
            display: inline-flex;
            align-items: center;
            color: var(--primary);
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 24px;
            transition: color 0.2s ease;
        }
        .back-link:hover {
            color: var(--primary-hover);
        }
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 24px;
        }
        .menu-card {
            background: var(--card-bg);
            border: 1px solid var(--card-border);
            border-radius: 16px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: border-color 0.3s ease;
        }
        .menu-card:hover {
            border-color: rgba(231, 76, 60, 0.3);
        }
        .menu-img-placeholder {
            height: 140px;
            background: linear-gradient(135deg, rgba(30,34,42,0.6) 0%, rgba(20,22,26,0.8) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
        }
        .menu-details {
            padding: 20px;
        }
        .menu-name {
            font-size: 16px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 4px;
        }
        .menu-cat {
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            color: var(--accent);
            letter-spacing: 0.5px;
            margin-bottom: 12px;
        }
        .menu-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 16px;
        }
        .menu-price {
            font-size: 18px;
            font-weight: 800;
            color: var(--text-main);
        }
        .btn-add-cart {
            background: var(--primary);
            border: none;
            padding: 8px 16px;
            border-radius: 8px;
            color: white;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.2s ease, transform 0.2s ease;
        }
        .btn-add-cart:hover {
            background: var(--primary-hover);
            transform: translateY(-1px);
        }
        .btn-add-cart.disabled {
            background: #374151;
            color: #9ca3af;
            cursor: not-allowed;
            pointer-events: none;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="dashboard.jsp" class="logo">Bitesync</a>
        <div class="nav-links">
            <a href="dashboard.jsp" class="nav-link">Dashboard</a>
            <a href="view_menu.jsp" class="nav-link active">Restaurants & Menus</a>
            <a href="view_cart.jsp" class="nav-link">My Cart</a>
            <c:choose>
    <c:when test="${empty currentUser}">
        <a href="login.jsp" class="nav-btn">Log In</a>
    </c:when>
    <c:otherwise>
        <span style="font-size:13px; color:var(--text-muted)">Hi, ${currentUser.firstname}</span>
        <form action="Logoutservlet" method="POST" style="display:inline;">
            <button type="submit" class="nav-btn" style="background:transparent; border:1px solid var(--primary); color:var(--primary);">Sign Out</button>
        </form>
    </c:otherwise>
</c:choose>
        </div>
    </nav>
    <div class="main-container">
        <c:choose>
    <c:when test="${empty param.restaurantId}">
        <h1 class="header-title">Partner Restaurants</h1>
        <p class="header-desc">Choose from our selected local kitchens and restaurants</p>
        <div class="grid-container">
            <c:if test="${not empty activeRestaurants}">
                <c:forEach var="rest" items="${activeRestaurants}">
                    <a href="view_menu.jspRs. restaurantId=${rest.restaurantId}" class="restaurant-card">
                        <div class="card-img-placeholder">🍳</div>
                        <div class="card-body">
                            <div>
                                <h3 class="restaurant-name">${rest.name}</h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
                                <p class="restaurant-addr">${rest.address}</p>
                            </div>
                            <span class="badge-status badge-active">Active</span>
                        </div>
                    </a>
                </c:forEach>
            </c:if>
            <c:if test="${empty activeRestaurants}">
                <p style="grid-column: 1/-1; text-align: center; color: var(--text-muted); padding: 40px 0;">No active restaurants available at the moment.</p>
            </c:if>
        </div>
    </c:when>
    <c:otherwise>
        <a href="view_menu.jsp" class="back-link">← Back to Restaurants</a>
        <h1 class="header-title">${selectedRestaurant.name}</h1>
        <p class="header-desc">📍 ${selectedRestaurant.address}</p>
        <h2 style="font-size:22px; font-weight:700; margin-bottom:20px; border-bottom: 1px solid var(--card-border); padding-bottom: 10px;">Menu Items</h2>
        <div class="menu-grid">
            <c:if test="${not empty menuItems}">
                <c:forEach var="item" items="${menuItems}">
                    <div class="menu-card">
                        <div class="menu-img-placeholder">🍔</div>
                        <div class="menu-details">
                            <h3 class="menu-name">${item.name}</h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
                            <span class="menu-cat">${item.category}</span>
                            <div class="menu-footer">
                                <span class="menu-price">Rs. ${item.price}</span>
                                <c:choose>
                                    <c:when test="${item.available}">
                                        <form action="Cartservlet" method="POST">
                                            <input type="hidden" name="action" value="ADD"/>
                                            <input type="hidden" name="itemid" value="${item.itemId}"/>
                                            <button type="submit" class="btn-add-cart">Add to Cart</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn-add-cart disabled">Sold Out</button>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:if>
            <c:if test="${empty menuItems}">
                <p style="grid-column: 1/-1; text-align: center; color: var(--text-muted); padding: 40px 0;">This restaurant doesn't have any available menu items.</p>
            </c:if>
        </div>
    </c:otherwise>
</c:choose>
    </div>
</body>
</html>
