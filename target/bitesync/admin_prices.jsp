<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null || !"ADMIN".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bitesync - Price Management</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #e74c3c;
            --bg-gradient: linear-gradient(135deg, #16171a 0%, #0d0e10 100%);
            --card-bg: rgba(26, 28, 33, 0.7);
            --card-border: rgba(255, 255, 255, 0.08);
            --text-main: #f3f4f6;
            --text-muted: #9ca3af;
            --sidebar-bg: rgba(20, 22, 26, 0.95);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Plus Jakarta Sans', sans-serif; }
        body { background: var(--bg-gradient); color: var(--text-main); min-height: 100vh; display: flex; overflow: hidden; }
        
        .sidebar { width: 260px; background: var(--sidebar-bg); border-right: 1px solid var(--card-border); display: flex; flex-direction: column; padding: 30px 20px; z-index: 10; }
        .logo-title { color: var(--primary); font-size: 26px; font-weight: 800; letter-spacing: -1px; background: linear-gradient(135deg, #e74c3c 0%, #f39c12 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; margin-bottom: 40px; padding-left: 10px; }
        .nav-list { list-style: none; display: flex; flex-direction: column; gap: 10px; flex-grow: 1; }
        .nav-item a { display: flex; align-items: center; gap: 12px; color: var(--text-muted); text-decoration: none; padding: 12px 16px; border-radius: 12px; font-weight: 500; transition: all 0.3s ease; }
        .nav-item.active a, .nav-item a:hover { color: var(--text-main); background: rgba(255, 255, 255, 0.05); }
        .nav-item.active a { border-left: 3px solid var(--primary); background: rgba(231, 76, 60, 0.08); color: var(--primary); }
        .nav-item svg { width: 20px; height: 20px; stroke-width: 2; }
        .logout-btn { width: 100%; display: flex; align-items: center; justify-content: center; gap: 10px; background: rgba(239, 68, 68, 0.1); border: 1px solid rgba(239, 68, 68, 0.2); color: #ef4444; padding: 14px; border-radius: 12px; font-weight: 700; cursor: pointer; transition: all 0.3s; margin-top: auto; }
        
        .main-content { flex-grow: 1; padding: 40px; overflow-y: auto; }
        .header { margin-bottom: 40px; }
        .welcome-title { font-size: 28px; font-weight: 800; }
        .welcome-title span { color: var(--primary); }
        
        /* Grid Layout */
        .layout-grid { display: grid; grid-template-columns: 350px 1fr; gap: 30px; align-items: start; }
        @media (max-width: 900px) { .layout-grid { grid-template-columns: 1fr; } }
        
        .panel-card { background: var(--card-bg); border: 1px solid var(--card-border); border-radius: 20px; padding: 30px; backdrop-filter: blur(20px); }
        .panel-title { font-size: 18px; font-weight: 700; margin-bottom: 24px; color: #fff; }
        
        /* Form */
        .form-group { margin-bottom: 20px; }
        .form-label { display: block; font-size: 13px; font-weight: 600; color: var(--text-muted); margin-bottom: 8px; text-transform: uppercase; letter-spacing: 1px; }
        .form-control { width: 100%; padding: 14px 16px; background: rgba(0,0,0,0.2); border: 1px solid rgba(255,255,255,0.1); border-radius: 12px; color: white; font-family: inherit; font-size: 15px; outline: none; transition: border 0.3s; }
        .form-control:focus { border-color: var(--primary); }
        .submit-btn { width: 100%; padding: 16px; background: var(--primary); color: white; border: none; border-radius: 12px; font-size: 15px; font-weight: 700; cursor: pointer; transition: background 0.3s; margin-top: 10px; }
        .submit-btn:hover { background: #c0392b; }
        
        /* Table */
        table { width: 100%; border-collapse: collapse; text-align: left; }
        th { color: var(--text-muted); font-size: 13px; font-weight: 600; text-transform: uppercase; letter-spacing: 1px; padding: 16px; border-bottom: 1px solid var(--card-border); }
        td { padding: 16px; font-size: 15px; border-bottom: 1px solid rgba(255,255,255,0.03); color: var(--text-main); font-weight: 500; }
        tbody tr:hover { background: rgba(255, 255, 255, 0.02); }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo-section"><h1 class="logo-title">Bitesync</h1></div>
        <ul class="nav-list">
            <li class="nav-item"><a href="dashboard.jsp"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2H6a2 2 0 01-2-2v-4zM14 16a2 2 0 012-2h2a2 2 0 012 2v4a2 2 0 01-2 2h-2a2 2 0 01-2-2v-4z"/></svg>Dashboard</a></li>
            <li class="nav-item"><a href="OrderHistory"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"/></svg>Orders</a></li>
            <li class="nav-item"><a href="DeliveryServlet"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/></svg>Delivery</a></li>
            <li class="nav-item"><a href="TableBooking"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 7h18M3 12h18M3 17h18"/></svg>Table Booking</a></li>
            <li class="nav-item active"><a href="AdminDashboard"><svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/></svg>Admin Dashboard</a></li>
        </ul>
        <form action="Logoutservlet" method="POST" style="margin-top:auto;"><button type="submit" class="logout-btn">Sign Out</button></form>
    </div>
    
    <div class="main-content">
        <div class="header">
            <h2 class="welcome-title">Price <span>Management</span></h2>
        </div>
        
        <div class="layout-grid">
            <div class="panel-card">
                <h3 class="panel-title">Add / Update Price</h3>
                <form method="post" action="admin_prices">
                    <div class="form-group">
                        <label for="dish" class="form-label">Dish Name</label>
                        <input type="text" id="dish" name="dish" required class="form-control" placeholder="e.g. Margherita Pizza">
                    </div>
                    <div class="form-group">
                        <label for="price" class="form-label">Price (USD)</label>
                        <input type="number" step="0.01" id="price" name="price" required class="form-control" placeholder="0.00">
                    </div>
                    <button type="submit" class="submit-btn">Save Price</button>
                </form>
            </div>
            
            <div class="panel-card">
                <h3 class="panel-title">Current Prices</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Dish</th>
                            <th>Price (USD)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            java.util.List<com.project.servlet.PriceItem> prices = (java.util.List<com.project.servlet.PriceItem>) request.getAttribute("prices");
                            if (prices != null && !prices.isEmpty()) {
                                for (com.project.servlet.PriceItem item : prices) {
                        %>
                        <tr>
                            <td><%= item.getDish() %></td>
                            <td style="color: #f39c12; font-weight: 700;">Rs. <%= String.format("?%.2f", item.getPrice()) %></td>
                        </tr>
                        <%      }
                            } else { %>
                        <tr>
                            <td colspan="2" style="text-align: center; padding: 40px; color: var(--text-muted);">
                                No prices configured yet. Add one from the sidebar.
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
