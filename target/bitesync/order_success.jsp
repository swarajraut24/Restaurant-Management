<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bitesync - Order Confirmed</title>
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
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .success-card {
            background: var(--card-bg);
            border: 1px solid var(--card-border);
            border-radius: 24px;
            padding: 48px;
            max-width: 500px;
            width: 100%;
            text-align: center;
            backdrop-filter: blur(16px);
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.4);
        }
        /* Animated Success Checkmark */
        .success-icon-wrapper {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: rgba(16, 185, 129, 0.1);
            border: 2px solid var(--success);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px auto;
            color: var(--success);
            font-size: 36px;
            animation: popIn 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards;
        }
        @keyframes popIn {
            0% {
                transform: scale(0.5);
                opacity: 0;
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }
        .success-title {
            font-size: 28px;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin-bottom: 12px;
            color: var(--text-main);
        }
        .success-desc {
            color: var(--text-muted);
            font-size: 15px;
            line-height: 1.5;
            margin-bottom: 36px;
        }
        .order-meta-info {
            background: rgba(17, 19, 23, 0.4);
            border: 1px solid var(--card-border);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 40px;
            text-align: left;
        }
        .meta-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 13px;
        }
        .meta-row:last-child {
            margin-bottom: 0;
        }
        .meta-label {
            color: var(--text-muted);
        }
        .meta-val {
            color: var(--text-main);
            font-weight: 600;
        }
        .btn-group {
            display: flex;
            gap: 16px;
        }
        .btn {
            flex: 1;
            padding: 12px 20px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s ease;
            text-align: center;
        }
        .btn-primary {
            background: linear-gradient(90deg, #e74c3c 0%, #f39c12 100%);
            color: white;
            border: none;
        }
        .btn-primary:hover {
            box-shadow: 0 4px 12px rgba(231, 76, 60, 0.3);
            transform: translateY(-1px);
        }
        .btn-secondary {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--card-border);
            color: var(--text-main);
        }
        .btn-secondary:hover {
            background: rgba(255, 255, 255, 0.1);
        }
    </style>
</head>
<body>
    <div class="success-card">
        <div class="success-icon-wrapper">
            ✓
        </div>
        <h1 class="success-title">Order Confirmed!</h1>
        <p class="success-desc">Thank you for ordering with Bitesync. Your order has been registered successfully and sent to the kitchen.</p>
        
        <div class="order-meta-info">
            <div class="meta-row">
                <span class="meta-label">Status</span>
                <span class="meta-val" style="color:var(--success);">PLACED</span>
            </div>
            <div class="meta-row">
                <span class="meta-label">Est. Preparation Time</span>
                <span class="meta-val">25-35 mins</span>
            </div>
            <div class="meta-row">
                <span class="meta-label">Delivery Fee</span>
                <span class="meta-val" style="color:var(--success);">Free</span>
            </div>
        </div>
        <div class="btn-group">
            <a href="view_menu.jsp" class="btn btn-secondary">Browse More</a>
            <a href="dashboard.jsp" class="btn btn-primary">Go to Dashboard</a>
        </div>
    </div>
</body>
</html>
