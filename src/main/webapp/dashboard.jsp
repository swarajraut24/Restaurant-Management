<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.Entities.CustomerOrder" %>
<%@ page import="com.project.dao.Orderdao" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    // Prevent caching of dashboard to ensure session invalidation works correctly
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    // Redirect to login if user session is not present
    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    Orderdao orderDao = new Orderdao();
    List<CustomerOrder> recentOrders = orderDao.getAllOrders();
    double totalRevenue = 0;
    int orderCount = 0;
    if (recentOrders != null) {
        orderCount = recentOrders.size();
        for (CustomerOrder o : recentOrders) {
            totalRevenue += o.getTotalAmount();
        }
    }
%>
<!DOCTYPE html>
<html class="light" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Bite Sync | Partner Portal</title>
<!-- Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&amp;family=Be+Vietnam+Pro:wght@400;500;600&amp;display=swap" rel="stylesheet"/>
<!-- Icons -->
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<script id="tailwind-config">
      tailwind.config = {
        darkMode: "class",
        theme: {
          extend: {
            "colors": {
                    "on-primary-fixed": "#410003",
                    "earth-brown": "#5C4033",
                    "on-primary": "#ffffff",
                    "surface-bright": "#fff8f7",
                    "surface-container": "#ffe9e6",
                    "on-surface": "#271716",
                    "surface-container-high": "#ffe2de",
                    "basil-green": "#436D2E",
                    "secondary-container": "#fea619",
                    "surface-dim": "#f1d3d0",
                    "primary-fixed-dim": "#ffb4ac",
                    "inverse-surface": "#3e2c2a",
                    "outline-variant": "#e4beb9",
                    "on-secondary-fixed": "#2a1700",
                    "background": "#fff8f7",
                    "tertiary-fixed-dim": "#7dd0fd",
                    "on-tertiary-fixed-variant": "#004c68",
                    "tertiary-fixed": "#c3e8ff",
                    "charcoal-text": "#1A1A1A",
                    "primary": "#ad0916",
                    "secondary-fixed-dim": "#ffb95f",
                    "surface": "#fff8f7",
                    "tertiary": "#005c7d",
                    "on-primary-container": "#ffedeb",
                    "on-secondary-fixed-variant": "#653e00",
                    "tertiary-container": "#00769f",
                    "on-error-container": "#93000a",
                    "primary-container": "#d12b2b",
                    "error-container": "#ffdad6",
                    "on-tertiary-fixed": "#001e2c",
                    "error": "#ba1a1a",
                    "inverse-on-surface": "#ffedea",
                    "secondary-fixed": "#ffddb8",
                    "on-primary-fixed-variant": "#93000e",
                    "inverse-primary": "#ffb4ac",
                    "surface-variant": "#fadcd8",
                    "on-tertiary": "#ffffff",
                    "cream-surface": "#FFFBF5",
                    "surface-tint": "#bb181e",
                    "on-secondary": "#ffffff",
                    "surface-container-highest": "#fadcd8",
                    "secondary": "#855300",
                    "on-secondary-container": "#684000",
                    "primary-fixed": "#ffdad6",
                    "on-tertiary-container": "#e4f3ff",
                    "sauce-accent": "#E65100",
                    "surface-container-lowest": "#ffffff",
                    "on-background": "#271716",
                    "outline": "#906f6c",
                    "on-error": "#ffffff",
                    "surface-container-low": "#fff0ef",
                    "on-surface-variant": "#5b403d"
            },
            "borderRadius": {
                    "DEFAULT": "0.25rem",
                    "lg": "0.5rem",
                    "xl": "0.75rem",
                    "full": "9999px"
            },
            "spacing": {
                    "margin-mobile": "16px",
                    "gutter": "24px",
                    "section-gap": "48px",
                    "unit": "4px",
                    "margin-desktop": "64px"
            },
            "fontFamily": {
                    "label-sm": ["Be Vietnam Pro"],
                    "body-md": ["Be Vietnam Pro"],
                    "title-md": ["Plus Jakarta Sans"],
                    "headline-lg": ["Plus Jakarta Sans"],
                    "display-xl": ["Plus Jakarta Sans"],
                    "headline-lg-mobile": ["Plus Jakarta Sans"],
                    "body-lg": ["Be Vietnam Pro"]
            },
            "fontSize": {
                    "label-sm": ["13px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600"}],
                    "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}],
                    "title-md": ["20px", {"lineHeight": "28px", "fontWeight": "600"}],
                    "headline-lg": ["32px", {"lineHeight": "40px", "fontWeight": "700"}],
                    "display-xl": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                    "headline-lg-mobile": ["28px", {"lineHeight": "34px", "fontWeight": "700"}],
                    "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}]
            }
          },
        },
      }
    </script>
<style>
        body {
            background-color: #fff8f7; /* background token */
            color: #271716; /* on-surface token */
            -webkit-font-smoothing: antialiased;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -10px rgba(92, 64, 51, 0.08);
        }
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            vertical-align: middle;
        }
        .chart-bar {
            transition: height 1s cubic-bezier(0.34, 1.56, 0.64, 1);
        }
    </style>
</head>
<body class="font-body-md text-body-md overflow-x-hidden">
<!-- TopNavBar -->
<nav class="fixed top-0 w-full z-50 flex justify-between items-center px-gutter h-16 bg-surface dark:bg-on-surface shadow-sm dark:shadow-none">
<div class="flex items-center gap-8">
<h1 class="font-display-xl text-display-xl font-extrabold text-primary dark:text-primary-fixed-dim text-[24px]">Bite Sync</h1>
<div class="hidden md:flex items-center gap-6">
<a class="font-title-md text-title-md text-primary font-bold border-b-2 border-primary py-4" href="#">Dashboard</a>
<a class="font-title-md text-title-md text-on-surface-variant hover:bg-surface-container-low transition-colors px-2 py-1 rounded" href="#">Orders</a>
<a class="font-title-md text-title-md text-on-surface-variant hover:bg-surface-container-low transition-colors px-2 py-1 rounded" href="#">Menu</a>
</div>
</div>
<div class="flex items-center gap-4">
<div class="relative hidden sm:block">
<span class="material-symbols-outlined absolute left-3 top-1/2 -translate-y-1/2 text-on-surface-variant">search</span>
<input class="pl-10 pr-4 py-2 rounded-full border-none bg-surface-container text-label-sm font-label-sm w-64 focus:ring-2 focus:ring-primary" placeholder="Search orders..." type="text"/>
</div>
<button class="material-symbols-outlined text-on-surface-variant p-2 rounded-full hover:bg-surface-container-low transition-colors scale-95 active:scale-90 transition-transform">notifications</button>
<button class="material-symbols-outlined text-on-surface-variant p-2 rounded-full hover:bg-surface-container-low transition-colors scale-95 active:scale-90 transition-transform">help_outline</button>
<div class="w-8 h-8 rounded-full overflow-hidden border border-outline-variant flex items-center justify-center bg-primary text-white font-bold">
<%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</nav>
<!-- SideNavBar (Desktop Only) -->
<aside class="fixed left-0 top-16 bottom-0 w-64 flex flex-col py-4 border-r border-outline-variant bg-surface-container dark:bg-inverse-surface hidden md:flex">
<div class="px-6 mb-8 flex items-center gap-3">
<div class="w-10 h-10 rounded-lg bg-primary flex items-center justify-center text-on-primary">
<span class="material-symbols-outlined">restaurant</span>
</div>
<div>
<p class="font-headline-lg text-headline-lg text-primary text-[16px]">Partner Portal</p>
<p class="font-label-sm text-label-sm text-on-surface-variant opacity-70">Restaurant Admin</p>
</div>
</div>
<nav class="flex-1 space-y-1 px-3">
<a class="flex items-center gap-3 px-4 py-3 rounded-lg text-primary font-bold border-r-4 border-primary bg-surface-bright translate-x-1 transition-transform duration-200" href="#">
<span class="material-symbols-outlined">dashboard</span>
<span class="font-label-sm text-label-sm">Dashboard</span>
</a>
<a class="flex items-center gap-3 px-4 py-3 rounded-lg text-on-surface-variant hover:text-primary hover:bg-surface-variant transition-colors group" href="#">
<span class="material-symbols-outlined group-hover:fill-current">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a class="flex items-center gap-3 px-4 py-3 rounded-lg text-on-surface-variant hover:text-primary hover:bg-surface-variant transition-colors group" href="#">
<span class="material-symbols-outlined group-hover:fill-current">menu_book</span>
<span class="font-label-sm text-label-sm">Menu Manager</span>
</a>
<a class="flex items-center gap-3 px-4 py-3 rounded-lg text-on-surface-variant hover:text-primary hover:bg-surface-variant transition-colors group" href="#">
<span class="material-symbols-outlined group-hover:fill-current">bar_chart</span>
<span class="font-label-sm text-label-sm">Analytics</span>
</a>
</nav>
<div class="mt-auto px-3 space-y-1">
<div class="mx-4 mb-4 p-4 rounded-xl bg-primary-container text-on-primary-container sauce-shadow">
<p class="text-[12px] font-bold mb-2">Need help?</p>
<button class="w-full py-2 bg-on-primary text-primary rounded-lg text-[12px] font-bold hover:bg-surface-bright transition-colors">Support Center</button>
</div>
<a class="flex items-center gap-3 px-4 py-3 rounded-lg text-on-surface-variant hover:text-primary hover:bg-surface-variant transition-colors" href="#">
<span class="material-symbols-outlined">settings</span>
<span class="font-label-sm text-label-sm">Settings</span>
</a>
<form action="Logoutservlet" method="POST" class="w-full m-0 p-0">
<button type="submit" class="w-full flex items-center gap-3 px-4 py-3 rounded-lg text-on-surface-variant hover:text-primary hover:bg-surface-variant transition-colors bg-transparent border-none cursor-pointer text-left font-body-md text-body-md">
<span class="material-symbols-outlined">logout</span>
<span class="font-label-sm text-label-sm">Logout</span>
</button>
</form>
</div>
</aside>
<!-- Main Content Canvas -->
<main class="pt-24 pb-12 px-6 md:ml-64 transition-all duration-300">
<div class="max-w-7xl mx-auto">
<!-- Header Section -->
<header class="mb-10 flex flex-col md:flex-row md:items-end justify-between gap-4">
<div>
<h2 class="font-headline-lg text-headline-lg text-on-surface md:text-[32px] text-[28px] leading-tight">Welcome back, <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername() : "Partner" %></h2>
<p class="text-on-surface-variant opacity-80 mt-1">Here's what's happening at your restaurant today.</p>
</div>
<div class="flex items-center gap-3">
<button class="px-6 py-2.5 rounded-full bg-primary text-on-primary font-bold text-label-sm transition-transform hover:scale-105 active:scale-95 shadow-lg shadow-primary/20">
                        Add Menu Item
                    </button>
</div>
</header>
<!-- Stats Bento Grid -->
<section class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-section-gap">
<!-- Stat Card 1 -->
<div class="bg-surface rounded-xl p-6 sauce-shadow border border-outline-variant flex flex-col justify-between group hover:border-primary transition-colors duration-300">
<div class="flex justify-between items-start mb-4">
<div class="p-3 bg-surface-container rounded-lg text-primary">
<span class="material-symbols-outlined">shopping_bag</span>
</div>
<span class="text-basil-green font-bold text-label-sm flex items-center">
<span class="material-symbols-outlined text-[16px] mr-1">trending_up</span> +12%
                        </span>
</div>
<div>
<p class="text-on-surface-variant text-label-sm font-label-sm uppercase tracking-wider">Today's Orders</p>
<h3 class="text-display-xl font-bold text-on-surface mt-1 text-[32px]"><%= orderCount %></h3>
</div>
</div>
<!-- Stat Card 2 -->
<div class="bg-surface rounded-xl p-6 sauce-shadow border border-outline-variant flex flex-col justify-between group hover:border-primary transition-colors duration-300">
<div class="flex justify-between items-start mb-4">
<div class="p-3 bg-surface-container rounded-lg text-secondary">
<span class="material-symbols-outlined">payments</span>
</div>
<span class="text-basil-green font-bold text-label-sm flex items-center">
<span class="material-symbols-outlined text-[16px] mr-1">trending_up</span> +8.4%
                        </span>
</div>
<div>
<p class="text-on-surface-variant text-label-sm font-label-sm uppercase tracking-wider">Revenue</p>
<h3 class="text-display-xl font-bold text-on-surface mt-1 text-[32px]">Rs. <%= String.format("%.2f", totalRevenue) %></h3>
</div>
</div>
<!-- Stat Card 3 -->
<div class="bg-surface rounded-xl p-6 sauce-shadow border border-outline-variant flex flex-col justify-between group hover:border-primary transition-colors duration-300">
<div class="flex justify-between items-start mb-4">
<div class="p-3 bg-surface-container rounded-lg text-tertiary">
<span class="material-symbols-outlined">table_restaurant</span>
</div>
<span class="text-on-surface-variant font-bold text-label-sm">85% Full</span>
</div>
<div>
<p class="text-on-surface-variant text-label-sm font-label-sm uppercase tracking-wider">Active Tables</p>
<h3 class="text-display-xl font-bold text-on-surface mt-1 text-[32px]">18 / 24</h3>
</div>
</div>
<!-- Stat Card 4 (Live Feed Placeholder) -->
<div class="bg-inverse-surface rounded-xl p-6 sauce-shadow relative overflow-hidden flex flex-col justify-between">

<div class="relative z-10">
<p class="text-primary-fixed-dim text-label-sm font-label-sm uppercase tracking-wider">Peak Hour</p>
<h3 class="text-on-primary font-bold text-[24px] mt-2">12:30 PM</h3>
<p class="text-surface-variant text-body-md mt-2 leading-tight">Usually busiest in 15 mins</p>
</div>
<div class="relative z-10 flex items-center gap-2 mt-4">
<div class="w-2 h-2 rounded-full bg-basil-green animate-pulse"></div>
<span class="text-on-primary text-[12px] font-medium uppercase">Live Monitoring</span>
</div>
</div>
</section>
<!-- Main Grid: Charts and Orders -->
<div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
<!-- Left: Recent Orders List -->
<div class="lg:col-span-2 bg-surface rounded-xl border border-outline-variant sauce-shadow overflow-hidden">
<div class="px-6 py-4 border-b border-outline-variant flex justify-between items-center bg-cream-surface">
<h4 class="font-title-md text-title-md text-on-surface">Recent Orders</h4>
<button class="text-primary font-bold text-label-sm flex items-center hover:underline">
                            View All <span class="material-symbols-outlined text-[18px] ml-1">chevron_right</span>
</button>
</div>
<div class="overflow-x-auto">
<table class="w-full text-left">
<thead>
<tr class="text-on-surface-variant text-label-sm border-b border-outline-variant">
<th class="px-6 py-4 font-semibold uppercase tracking-wider">Order ID</th>
<th class="px-6 py-4 font-semibold uppercase tracking-wider">Customer</th>
<th class="px-6 py-4 font-semibold uppercase tracking-wider">Status</th>
<th class="px-6 py-4 font-semibold uppercase tracking-wider">Time</th>
<th class="px-6 py-4 font-semibold uppercase tracking-wider text-right">Total</th>
</tr>
</thead>
<tbody class="divide-y divide-outline-variant/50">
<%
    if (recentOrders != null && !recentOrders.isEmpty()) {
        int displayCount = 0;
        SimpleDateFormat sdf = new SimpleDateFormat("hh:mm a");
        for (CustomerOrder order : recentOrders) {
            if (displayCount >= 5) break;
            String customerName = order.getCustomer() != null ? order.getCustomer().getUsername() : "Guest";
            String initials = customerName.length() >= 2 ? customerName.substring(0, 2).toUpperCase() : "GU";
            String status = order.getStatus() != null ? order.getStatus() : "Pending";
            
            String statusBadgeClass = "bg-primary-fixed-dim text-on-primary-fixed-variant border-primary/20";
            if ("DELIVERED".equalsIgnoreCase(status) || "READY".equalsIgnoreCase(status)) {
                statusBadgeClass = "bg-tertiary-fixed text-on-tertiary-fixed-variant border-tertiary/20";
            } else if ("PREPARING".equalsIgnoreCase(status) || "PLACED".equalsIgnoreCase(status)) {
                statusBadgeClass = "bg-secondary-fixed-dim text-on-secondary-fixed-variant border-secondary/20";
            }
%>
<tr class="hover:bg-surface-container-low transition-colors group">
<td class="px-6 py-5 font-bold text-on-surface">#ORD-<%= order.getOrderId() %></td>
<td class="px-6 py-5">
<div class="flex items-center gap-3">
<div class="w-8 h-8 rounded-full bg-secondary-container text-on-secondary-fixed flex items-center justify-center font-bold text-[12px]"><%= initials %></div>
<span class="text-on-surface font-medium"><%= customerName %></span>
</div>
</td>
<td class="px-6 py-5">
<span class="px-3 py-1 rounded-full text-[12px] font-bold border <%= statusBadgeClass %>">
    <%= status %>
</span>
</td>
<td class="px-6 py-5 text-on-surface-variant text-[14px]">
<%= order.getOrderDate() != null ? sdf.format(order.getOrderDate()) : "Just now" %>
</td>
<td class="px-6 py-5 text-right font-bold text-on-surface">Rs. <%= String.format("%.2f", order.getTotalAmount()) %></td>
</tr>
<%
            displayCount++;
        }
    } else {
%>
<tr>
    <td colspan="5" class="px-6 py-5 text-center text-on-surface-variant font-medium">No recent orders found.</td>
</tr>
<%
    }
%>
</tbody>
</table>
</div>
</div>
<!-- Right: Weekly Revenue Chart & Summary -->
<div class="space-y-6">
<!-- Revenue Chart -->
<div class="bg-surface rounded-xl border border-outline-variant sauce-shadow p-6">
<div class="flex justify-between items-center mb-6">
<h4 class="font-title-md text-title-md text-on-surface">Weekly Revenue</h4>
<select class="bg-transparent border-none text-label-sm text-on-surface-variant focus:ring-0 cursor-pointer">
<option>Last 7 Days</option>
<option>This Month</option>
</select>
</div>
<div class="h-48 flex items-end justify-between gap-2 px-2">
<div class="flex flex-col items-center gap-2 flex-1 group">
<div class="chart-bar w-full bg-primary-container rounded-t-lg opacity-40 hover:opacity-100 transition-opacity" style="height: 60%"></div>
<span class="text-[10px] font-bold text-on-surface-variant">MON</span>
</div>
<div class="flex flex-col items-center gap-2 flex-1 group">
<div class="chart-bar w-full bg-primary-container rounded-t-lg opacity-40 hover:opacity-100 transition-opacity" style="height: 85%"></div>
<span class="text-[10px] font-bold text-on-surface-variant">TUE</span>
</div>
<div class="flex flex-col items-center gap-2 flex-1 group">
<div class="chart-bar w-full bg-primary-container rounded-t-lg opacity-40 hover:opacity-100 transition-opacity" style="height: 45%"></div>
<span class="text-[10px] font-bold text-on-surface-variant">WED</span>
</div>
<div class="flex flex-col items-center gap-2 flex-1 group">
<div class="chart-bar w-full bg-primary-container rounded-t-lg opacity-40 hover:opacity-100 transition-opacity" style="height: 95%"></div>
<span class="text-[10px] font-bold text-on-surface-variant">THU</span>
</div>
<div class="flex flex-col items-center gap-2 flex-1 group">
<div class="chart-bar w-full bg-primary-container rounded-t-lg opacity-100" style="height: 75%"></div>
<span class="text-[10px] font-bold text-on-surface">FRI</span>
</div>
<div class="flex flex-col items-center gap-2 flex-1 group">
<div class="chart-bar w-full bg-primary-container rounded-t-lg opacity-40 hover:opacity-100 transition-opacity" style="height: 80%"></div>
<span class="text-[10px] font-bold text-on-surface-variant">SAT</span>
</div>
<div class="flex flex-col items-center gap-2 flex-1 group">
<div class="chart-bar w-full bg-primary-container rounded-t-lg opacity-40 hover:opacity-100 transition-opacity" style="height: 55%"></div>
<span class="text-[10px] font-bold text-on-surface-variant">SUN</span>
</div>
</div>
<div class="mt-8 pt-6 border-t border-outline-variant flex items-center justify-between">
<div>
<p class="text-[12px] text-on-surface-variant">Week Total</p>
<p class="text-[20px] font-bold text-on-surface">Rs. <%= String.format("%.2f", totalRevenue) %></p>
</div>
<div class="text-right">
<p class="text-[12px] text-on-surface-variant">Avg Daily</p>
<p class="text-[20px] font-bold text-on-surface">Rs. <%= String.format("%.2f", totalRevenue / 7.0) %></p>
</div>
</div>
</div>
<!-- Top Selling Items (Asymmetric Layout Extra) -->
<div class="bg-cream-surface rounded-xl border border-outline-variant sauce-shadow p-6 overflow-hidden relative">
<div class="relative z-10">
<h4 class="font-title-md text-title-md text-on-surface mb-4">Popular Today</h4>
<div class="space-y-4">
<div class="flex items-center justify-between group">
<div class="flex items-center gap-3">
<div class="w-12 h-12 rounded-lg bg-surface-container overflow-hidden group-hover:scale-110 transition-transform duration-300">
<img class="w-full h-full object-cover" data-alt="Close-up of a vibrant signature dish, artisanal gourmet burger with melted cheese and fresh greens, macro photography, high-end restaurant lighting, warm and appetizing tones." src="https://lh3.googleusercontent.com/aida-public/AB6AXuBjOTCpg1Y9etp-axcAzLF0TI8GOFND7Fge3dyuwwz4Cb04aZ1NYb0Yfg7OAvEQ0VEGCaPgLEUyOKCe0tC82myg-blYcQDQVBAMWe2z7m9w2A4oPtK7XQ5r68kg-xzpoaVxOjlLGjUQDXf2rNx09JGLnVMZyGJq3AZl40H9GEZME7b5KoY8x_1rbQfNAkO52lh7lvDLGJaO5LNA1TQRonqrkGLFrj4CVibi_wUyhVjstOcKMq1tYJ5GVw"/>
</div>
<div>
<p class="font-bold text-[14px]">Truffle Burger</p>
<p class="text-[12px] text-on-surface-variant">48 sold</p>
</div>
</div>
<div class="text-basil-green">
<span class="material-symbols-outlined text-[18px]">trending_up</span>
</div>
</div>
<div class="flex items-center justify-between group">
<div class="flex items-center gap-3">
<div class="w-12 h-12 rounded-lg bg-surface-container overflow-hidden group-hover:scale-110 transition-transform duration-300">
<img class="w-full h-full object-cover" data-alt="Artisanal pasta carbonara in a ceramic bowl, steaming hot, garnished with fresh herbs and cracked pepper, warm lighting, elegant food photography." src="https://lh3.googleusercontent.com/aida-public/AB6AXuDYPdkHoMhQ_reY2i-5lLFNJNw_gg9nGY5_r3WMqetOW3NmaGrbMedkZ0HR136LkHIscwnXAf2DCBbOa12qXxEOCNKm65lH9P-AIWHLNHoRYpoECxf0IotJFKoeYji_-Mt7V4CZF7VlayaQpmCYkywjM7g_lphaBs0YwikwJN_YjmfMpGyjKctwut_-5g18HsPuNCR7krVSVQTqe9QCHFzn9AWgEqO6xnuTQ-nxwEfthKcxFW0vvtB4Fg"/>
</div>
<div>
<p class="font-bold text-[14px]">Classic Carbonara</p>
<p class="text-[12px] text-on-surface-variant">32 sold</p>
</div>
</div>
<div class="text-basil-green">
<span class="material-symbols-outlined text-[18px]">trending_up</span>
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</main>
<!-- Interactive Layer: FAB for Mobile (as requested in shared component logic) -->
<div class="md:hidden fixed bottom-6 right-6 z-50">
<button class="w-14 h-14 rounded-full bg-primary text-on-primary flex items-center justify-center shadow-xl hover:scale-110 active:scale-95 transition-transform">
<span class="material-symbols-outlined text-[30px]">add</span>
</button>
</div>
<script>
        // Micro-interactions for chart animation
        document.addEventListener('DOMContentLoaded', () => {
            const bars = document.querySelectorAll('.chart-bar');
            bars.forEach(bar => {
                const finalHeight = bar.style.height;
                bar.style.height = '0%';
                setTimeout(() => {
                    bar.style.height = finalHeight;
                }, 300);
            });

            // Notification toast simulation
            const showToast = () => {
                const toast = document.createElement('div');
                toast.className = 'fixed bottom-8 left-1/2 -translate-x-1/2 bg-inverse-surface text-on-primary px-6 py-3 rounded-full shadow-2xl z-[100] transition-all duration-500 transform translate-y-20 flex items-center gap-3 font-label-sm text-label-sm';
                toast.innerHTML = `<span class="material-symbols-outlined text-primary-fixed-dim">notifications_active</span> New Online Order Received!`;
                document.body.appendChild(toast);
                
                requestAnimationFrame(() => {
                    toast.style.transform = 'translate(-50%, 0)';
                });

                setTimeout(() => {
                    toast.style.transform = 'translate(-50%, 100px)';
                    setTimeout(() => toast.remove(), 500);
                }, 4000);
            };

            // Simulate random order every 20 seconds
            setTimeout(showToast, 5000);
        });
    </script>
</body>
</html>
