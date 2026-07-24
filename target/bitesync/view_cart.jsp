<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.project.Entities.Cartitem" %>
<%@ page import="com.project.Entities.User" %>
<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    User currentUser = (User) session.getAttribute("Currentuser");
    List<Cartitem> cartList = (List<Cartitem>) session.getAttribute("Cart");
    double subtotal = 0.0;
    if (cartList != null) {
        for (Cartitem item : cartList) {
            if (item.getMenuitem() != null) {
                subtotal += item.getMenuitem().getPrice() * item.getQuantity();
            }
        }
    }
    double tax = subtotal * 0.05;
    double grandTotal = subtotal + tax;
    String error = request.getParameter("error");
    String message = null;
    if ("table_lookup_failed".equals(error)) {
        message = "Could not fetch available tables. Please try again.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bitesync - My Cart</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #e74c3c;
            --primary-hover: #c0392b;
            --bg-gradient: linear-gradient(135deg, #16171a 0%, #0d0e10 100%);
            --card-bg: rgba(26, 28, 33, 0.7);
            --card-border: rgba(255, 255, 255, 0.08);
            --text-main: #f3f4f6;
            --text-muted: #9ca3af;
            --success: #10b981;
            --input-bg: rgba(17, 19, 23, 0.6);
            --input-border: rgba(255, 255, 255, 0.1);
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
        /* Cart View Layout */
        .cart-container {
            margin-top: 70px;
            width: 100%;
            padding: 40px;
            max-width: 1200px;
            margin-left: auto;
            margin-right: auto;
            display: flex;
            gap: 40px;
            flex-wrap: wrap;
        }
        .cart-items-section {
            flex: 2;
            min-width: 320px;
        }
        .cart-summary-section {
            flex: 1;
            min-width: 300px;
        }
        .section-title {
            font-size: 28px;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin-bottom: 24px;
        }
        .alert-banner {
            padding: 12px 16px;
            border-radius: 10px;
            background: rgba(239, 68, 68, 0.15);
            border: 1px solid rgba(239, 68, 68, 0.3);
            color: #f87171;
            margin-bottom: 20px;
            font-size: 13px;
        }
        /* Cart Item Card */
        .cart-card {
            background: var(--card-bg);
            border: 1px solid var(--card-border);
            border-radius: 16px;
            padding: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
            backdrop-filter: blur(8px);
        }
        .item-details {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .item-icon {
            font-size: 24px;
            background: rgba(255, 255, 255, 0.05);
            padding: 12px;
            border-radius: 12px;
        }
        .item-name {
            font-size: 16px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 4px;
        }
        .item-price {
            font-size: 14px;
            color: var(--accent);
            font-weight: 600;
        }
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .qty-input {
            width: 50px;
            text-align: center;
            background: var(--input-bg);
            border: 1px solid var(--input-border);
            border-radius: 6px;
            color: var(--text-main);
            padding: 6px;
            font-size: 14px;
            font-weight: 600;
        }
        .btn-update {
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--input-border);
            color: var(--text-main);
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .btn-update:hover {
            background: rgba(255,255,255,0.1);
        }
        .btn-remove {
            background: rgba(239, 68, 68, 0.1);
            border: 1px solid rgba(239, 68, 68, 0.2);
            color: var(--danger);
            padding: 8px;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
        }
        .btn-remove:hover {
            background: var(--danger);
            color: white;
        }
        /* Summary Card */
        .summary-card {
            background: var(--card-bg);
            border: 1px solid var(--card-border);
            border-radius: 20px;
            padding: 30px;
            backdrop-filter: blur(12px);
            position: sticky;
            top: 110px;
        }
        .summary-title {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 20px;
            border-bottom: 1px solid var(--card-border);
            padding-bottom: 12px;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 14px;
            font-size: 14px;
            color: var(--text-muted);
        }
        .summary-row.total {
            font-size: 18px;
            font-weight: 800;
            color: var(--text-main);
            border-top: 1px solid var(--card-border);
            padding-top: 16px;
            margin-top: 16px;
            margin-bottom: 24px;
        }
        .btn-checkout {
            width: 100%;
            padding: 14px;
            background: linear-gradient(90deg, #e74c3c 0%, #f39c12 100%);
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            display: block;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .btn-checkout:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 15px rgba(231, 76, 60, 0.4);
        }
        .empty-cart-state {
            text-align: center;
            padding: 60px 0;
        }
        .empty-cart-icon {
            font-size: 64px;
            margin-bottom: 16px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="dashboard.jsp" class="logo">Bitesync</a>
        <div class="nav-links">
            <a href="dashboard.jsp" class="nav-link">Dashboard</a>
            <a href="view_menu.jsp" class="nav-link">Restaurants & Menus</a>
            <a href="view_cart.jsp" class="nav-link active">My Cart</a>
            <% if (currentUser == null) { %>
                <a href="login.jsp" class="nav-btn">Log In</a>
            <% } else { %>
                <span style="font-size:13px; color:var(--text-muted)">Hi, <%= currentUser.getFirstname() %></span>
                <form action="Logoutservlet" method="POST" style="display:inline;">
                    <button type="submit" class="nav-btn" style="background:transparent; border:1px solid var(--primary); color:var(--primary);">Sign Out</button>
                </form>
            <% } %>
        </div>
    </nav>
    <div class="cart-container">
        <% if (message != null) { %>
            <div class="alert-banner" style="width:100%;">
                <%= message %>
            </div>
        <% } %>
        <div class="cart-items-section">
            <h1 class="section-title">Shopping Cart</h1>
            <% if (cartList != null && !cartList.isEmpty()) { %>
                <% for (Cartitem item : cartList) { %>
                    <% if (item.getMenuitem() != null) { %>
                        <div class="cart-card">
                            <div class="item-details">
                                <span class="item-icon">🍕</span>
                                <div>
                                    <h3 class="item-name"><%= item.getMenuitem().getName() %></h3>
                                    <span class="item-price">Rs. <%= String.format("%.2f", item.getMenuitem().getPrice()) %></span>
                                </div>
                            </div>
                            
                            <div style="display:flex; align-items:center; gap:20px;">
                                <form action="Cartservlet" method="POST" class="quantity-controls">
                                    <input type="hidden" name="action" value="UPDATE">
                                    <input type="hidden" name="itemid" value="<%= item.getMenuitem().getItemId() %>">
                                    <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" max="50" class="qty-input">
                                    <button type="submit" class="btn-update">Update</button>
                                </form>
                                <form action="Cartservlet" method="POST">
                                    <input type="hidden" name="action" value="REMOVE">
                                    <input type="hidden" name="itemid" value="<%= item.getMenuitem().getItemId() %>">
                                    <button type="submit" class="btn-remove" title="Remove Item">🗑️</button>
                                </form>
                            </div>
                        </div>
                    <% } %>
                <% } %>
            <% } else { %>
                <div class="empty-cart-state">
                    <div class="empty-cart-icon">🛒</div>
                    <h3 style="font-size:20px; font-weight:700; margin-bottom:8px;">Your cart is empty</h3>
                    <p style="color:var(--text-muted); margin-bottom:24px;">Add delicious dishes from our partner kitchens to start your order.</p>
                    <a href="view_menu.jsp" class="nav-btn">Browse Restaurants</a>
                </div>
            <% } %>
        </div>
        <% if (cartList != null && !cartList.isEmpty()) { %>
            <div class="cart-summary-section">
                <div class="summary-card">
                    <h2 class="summary-title">Order Summary</h2>
                    
                    <div class="summary-row">
                        <span>Subtotal</span>
                        <span>Rs. <%= String.format("%.2f", subtotal) %></span>
                    </div>
                    <div class="summary-row">
                        <span>GST / Taxes (5%)</span>
                        <span>Rs. <%= String.format("%.2f", tax) %></span>
                    </div>
                    <div class="summary-row">
                        <span>Delivery Fee</span>
                        <span style="color:var(--success);">FREE</span>
                    </div>
                    <div class="summary-row total">
                        <span>Total Amount</span>
                        <span>Rs. <%= String.format("%.2f", grandTotal) %></span>
                    </div>
                    <% if (currentUser == null) { %>
                        <a href="login.jsp" class="btn-checkout" style="background:#374151; color:#9ca3af; pointer-events:none;">Log in to Checkout</a>
                        <p style="font-size:12px; color:var(--text-muted); text-align:center; margin-top:12px;">You must sign in as a CUSTOMER to place orders.</p>
                    <% } else if (!"CUSTOMER".equalsIgnoreCase(currentUser.getRole())) { %>
                        <a href="#" class="btn-checkout" style="background:#374151; color:#9ca3af; pointer-events:none;">Checkout (Unauthorized Role)</a>
                        <p style="font-size:12px; color:var(--danger); text-align:center; margin-top:12px;">Only Customer accounts can checkout.</p>
                    <% } else { %>
                        <form action="Tableservlet" method="POST">
                            <button type="submit" class="btn-checkout">Proceed to Checkout</button>
                        </form>
                    <% } %>
                </div>
            </div>
        <% } %>
    </div>
</body>
</html>
