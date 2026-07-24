<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.project.Entities.MenuItem" %>
<%@ page import="com.project.Entities.User" %>
<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    User currentUser = (User) session.getAttribute("Currentuser");
    if (currentUser == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String category = (String) request.getAttribute("category");
    List<MenuItem> categoryItems = (List<MenuItem>) request.getAttribute("categoryItems");
    
    if (category == null) {
        response.sendRedirect("UserHome");
        return;
    }

    int totalItems = 0;
    List<com.project.Entities.Cartitem> cartList = (List<com.project.Entities.Cartitem>) session.getAttribute("Cart");
    if (cartList != null) {
        for (com.project.Entities.Cartitem ci : cartList) {
            totalItems += ci.getQuantity();
        }
    }
%>
<!DOCTYPE html>
<html class="scroll-smooth" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Bite Sync - Coffee Collection</title>
<script src="https://cdn.tailwindcss.comRs. plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@600;700;800&amp;family=Be+Vietnam+Pro:wght@400;600&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2Rs. family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
      tailwind.config = {
        darkMode: "class",
        theme: {
          extend: {
            "colors": {
                    "outline": "#906f6c",
                    "inverse-primary": "#ffb4ac",
                    "basil-green": "#436D2E",
                    "surface-container-highest": "#fadcd8",
                    "on-error-container": "#93000a",
                    "surface-bright": "#fff8f7",
                    "on-primary-container": "#ffedeb",
                    "surface-tint": "#bb181e",
                    "earth-brown": "#5C4033",
                    "surface-dim": "#f1d3d0",
                    "primary-fixed": "#ffdad6",
                    "on-tertiary-fixed-variant": "#004c68",
                    "tertiary-fixed": "#c3e8ff",
                    "on-tertiary-fixed": "#001e2c",
                    "on-secondary": "#ffffff",
                    "on-tertiary-container": "#e4f3ff",
                    "on-error": "#ffffff",
                    "surface-variant": "#fadcd8",
                    "surface": "#fff8f7",
                    "background": "#fff8f7",
                    "on-primary-fixed-variant": "#93000e",
                    "on-tertiary": "#ffffff",
                    "primary-fixed-dim": "#ffb4ac",
                    "on-secondary-container": "#684000",
                    "tertiary-container": "#00769f",
                    "secondary": "#855300",
                    "secondary-container": "#fea619",
                    "on-surface-variant": "#5b403d",
                    "outline-variant": "#e4beb9",
                    "charcoal-text": "#1A1A1A",
                    "tertiary-fixed-dim": "#7dd0fd",
                    "on-primary": "#ffffff",
                    "primary": "#ad0916",
                    "on-primary-fixed": "#410003",
                    "inverse-on-surface": "#ffedea",
                    "secondary-fixed": "#ffddb8",
                    "on-secondary-fixed": "#2a1700",
                    "secondary-fixed-dim": "#ffb95f",
                    "error-container": "#ffdad6",
                    "inverse-surface": "#3e2c2a",
                    "surface-container-lowest": "#ffffff",
                    "surface-container": "#ffe9e6",
                    "surface-container-high": "#ffe2de",
                    "tertiary": "#005c7d",
                    "surface-container-low": "#fff0ef",
                    "on-surface": "#271716",
                    "on-background": "#271716",
                    "primary-container": "#d12b2b",
                    "on-secondary-fixed-variant": "#653e00",
                    "cream-surface": "#FFFBF5",
                    "error": "#ba1a1a",
                    "sauce-accent": "#E65100"
            },
            "borderRadius": {
                    "DEFAULT": "0.25rem",
                    "lg": "0.5rem",
                    "xl": "0.75rem",
                    "full": "9999px"
            },
            "spacing": {
                    "gutter": "24px",
                    "unit": "4px",
                    "section-gap": "48px",
                    "margin-mobile": "16px",
                    "margin-desktop": "64px"
            },
            "fontFamily": {
                    "title-md": ["Plus Jakarta Sans"],
                    "label-sm": ["Be Vietnam Pro"],
                    "headline-lg": ["Plus Jakarta Sans"],
                    "display-xl": ["Plus Jakarta Sans"],
                    "headline-lg-mobile": ["Plus Jakarta Sans"],
                    "body-lg": ["Be Vietnam Pro"],
                    "body-md": ["Be Vietnam Pro"]
            },
            "fontSize": {
                    "title-md": ["20px", {"lineHeight": "28px", "fontWeight": "600"}],
                    "label-sm": ["13px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600"}],
                    "headline-lg": ["32px", {"lineHeight": "40px", "fontWeight": "700"}],
                    "display-xl": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                    "headline-lg-mobile": ["28px", {"lineHeight": "34px", "fontWeight": "700"}],
                    "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                    "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}]
            }
          },
        },
      }
    </script>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.12), 0 4px 12px -4px rgba(92, 64, 51, 0.08);
        }
        .text-shadow-sm {
            text-shadow: 0 2px 4px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body class="bg-background text-on-background font-body-md selection:bg-primary/20">
<!-- TopNavBar -->
<header class="w-full top-0 sticky z-[60] shadow-sm bg-surface dark:bg-surface-dim transition-all">
<nav class="flex justify-between items-center px-gutter py-4 max-w-7xl mx-auto">
<div class="flex items-center gap-8">
<a href="UserHome" class="font-display-xl text-[24px] text-primary dark:text-primary-fixed tracking-tight cursor-pointer font-bold">Bite Sync</a>
<div class="hidden md:flex gap-6 items-center">
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="UserHome">Home</a>
<a class="font-body-md text-body-md text-primary border-b-2 border-primary pb-1" href="#">Menu</a>
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
</div>
</div>
<div class="flex items-center gap-4">
<button class="material-symbols-outlined p-2 scale-95 active:scale-90 transition-transform text-on-surface-variant">search</button>
<a href="checkout.jsp" class="relative block">
<button class="material-symbols-outlined p-2 scale-95 active:scale-90 transition-transform text-on-surface-variant">shopping_cart</button>
<% if (totalItems > 0) { %>
    <span class="absolute top-1 right-1 w-4 h-4 bg-primary text-white text-[10px] flex items-center justify-center rounded-full"><%= totalItems %></span>
<% } %>
</a>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden border-2 border-primary-container">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</nav>
</header>
<main class="max-w-7xl mx-auto pb-32 md:pb-20">
<!-- Hero Section -->
<section class="relative w-full h-[400px] md:h-[500px] overflow-hidden md:rounded-b-[40px]">
<div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent z-10"></div>
<img alt="Premium Coffee Selection" class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuDuaXzxfPZT7sq3UxC8KrJvpGo4azWX94cDE5xtktzPPUoTlSuLJP8BBmqrPzv4WOtjj_xmXiqFNOOT4IzMCZyeJcCBkkL-ygY_5-Noi2ksrcGo-SK6kWh04cYO3tszJm3_9SBHCZjBGcMIjlRxoYg-mSLh1z4fu0VP179u6MXtkcMIksu4o9NGgZsQbDT6QCAOFLOwz0MjnBaZ1FoxB9ngeexxCSzLWeew0C4kNa-OrKSxdwpEdfc1os07irtBXfb5GCc"/>
<div class="absolute bottom-0 left-0 p-gutter md:p-margin-desktop z-20">
<span class="bg-secondary-container text-on-secondary-container px-3 py-1 rounded-full font-label-sm text-label-sm mb-4 inline-block">Category</span>
<h1 class="font-display-xl text-display-xl text-white text-shadow-sm mb-2">The Coffee Ritual</h1>
<p class="font-body-lg text-body-lg text-white/90 max-w-xl">From sun-drenched highlands to your morning cup. Discover our curated collection of artisanal roasts and precise brews.</p>
</div>
</section>
<!-- Filter Chips -->
<section class="px-gutter py-8 overflow-x-auto no-scrollbar whitespace-nowrap flex gap-3">
<button class="bg-primary text-white px-6 py-2 rounded-full font-label-sm text-label-sm transition-transform active:scale-95 shadow-lg shadow-primary/20">All Brews</button>
<button class="bg-surface-variant text-on-surface-variant px-6 py-2 rounded-full font-label-sm text-label-sm hover:bg-surface-container-high transition-colors">Hot Coffees</button>
<button class="bg-surface-variant text-on-surface-variant px-6 py-2 rounded-full font-label-sm text-label-sm hover:bg-surface-container-high transition-colors">Cold Brews</button>
</section>
<!-- Bento Grid Products -->
<section class="px-gutter grid grid-cols-1 md:grid-cols-12 gap-6">
<%
    if (categoryItems != null && !categoryItems.isEmpty()) {
        for (int i = 0; i < categoryItems.size(); i++) {
            MenuItem item = categoryItems.get(i);
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "https://lh3.googleusercontent.com/aida-public/AB6AXuCbG84Hl3H9M3y6B_OlFHDR9jyZ6DcNdiXs2PLLs2L9OwhXxqtTOm5uJh8UiAfCPZNSvlJpTjwjDdF98vSH4IHY8kUtt3Tql90EFCI9_FFa3bOxLgvsVQNS6hec1c9wVCSTIx-N1VaLq1fFcsHNucwDxaf4jYsA8mcr0V13BgvXJbiAWn-Nh8ZWDIt536PtJs3FFJDbVo2gJLBRMpRt8olAb6jNakCpmBRoZyBAmd_CZYpP-lquoQguiA";
            
            String desc = item.getDescription() != null ? item.getDescription() : "Enjoy our rich, artisanal coffee.";
            String price = String.format("%.2f", item.getPrice());
            
            int styleType = i % 4;
            
            if (styleType == 0) {
                // Layout 1: Featured Cappuccino Style (col-span-7)
%>
<div class="md:col-span-7 group relative overflow-hidden bg-white rounded-[24px] sauce-shadow transition-all duration-300 hover:-translate-y-1">
<div class="flex flex-col md:flex-row h-full">
<div class="md:w-1/2 h-64 md:h-auto overflow-hidden">
<img class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuCbG84Hl3H9M3y6B_OlFHDR9jyZ6DcNdiXs2PLLs2L9OwhXxqtTOm5uJh8UiAfCPZNSvlJpTjwjDdF98vSH4IHY8kUtt3Tql90EFCI9_FFa3bOxLgvsVQNS6hec1c9wVCSTIx-N1VaLq1fFcsHNucwDxaf4jYsA8mcr0V13BgvXJbiAWn-Nh8ZWDIt536PtJs3FFJDbVo2gJLBRMpRt8olAb6jNakCpmBRoZyBAmd_CZYpP-lquoQguiA'"/>
</div>
<div class="p-8 md:w-1/2 flex flex-col justify-between">
<div>
<div class="flex justify-between items-start mb-4">
<span class="text-basil-green bg-basil-green/10 px-2 py-1 rounded font-label-sm text-[10px] uppercase tracking-widest">Customer Favorite</span>
<span class="font-title-md text-title-md text-secondary">Rs. <%= price %></span>
</div>
<h3 class="font-headline-lg text-headline-lg text-charcoal-text mb-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<p class="text-on-surface-variant font-body-md text-body-md line-clamp-3"><%= desc %></p>
</div>
<div class="mt-8">
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=coffee">
    <button type="submit" class="w-full bg-primary hover:bg-primary-container text-white py-4 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2 transition-all active:scale-95 shadow-md coffee-add-btn relative overflow-hidden">
        <span class="material-symbols-outlined text-[20px]">add_shopping_cart</span>
        Add to Order
    </button>
</form>
<% } else { %>
    <button disabled class="w-full bg-surface-variant text-on-surface-variant py-4 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2">Unavailable</button>
<% } %>
</div>
</div>
</div>
</div>
<%
            } else if (styleType == 1) {
                // Layout 2: Espresso Style (col-span-5)
%>
<div class="md:col-span-5 group bg-white rounded-[24px] overflow-hidden sauce-shadow transition-all duration-300 hover:-translate-y-1 flex flex-col">
<div class="h-48 overflow-hidden relative">
<img class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuD0pu_LOWXje1ja4VEu1PbhU2aE8V4cwSEiB-qFIuHkgSn3zCXe2jrXr00a2Eo4x6RbnHS3z6fbcqC3A0aP6WjGAGQjyiuluXkdTphqajkhAMj7k8us68JhFXAaDrE5djWrAibHuFKEheiDAxF8pUd9cDyY7O0L9TB7HC3SbaR4RlWMoY0PXuF5BAfflb7tkawDyhDTJLbgRbBHseQlSahyJ4ogd_p1ZJ_3IaDF8t2OiWBRikurG_MF-A'"/>
<div class="absolute top-4 right-4 bg-white/90 backdrop-blur-md rounded-full p-2">
<span class="material-symbols-outlined text-primary" style="font-variation-settings: 'FILL' 1;">favorite</span>
</div>
</div>
<div class="p-6 flex flex-col flex-grow">
<div class="flex justify-between items-center mb-2">
<h3 class="font-title-md text-title-md text-charcoal-text truncate flex-1 pr-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<span class="text-primary font-title-md text-title-md">Rs. <%= price %></span>
</div>
<p class="text-on-surface-variant text-body-md mb-6 line-clamp-2"><%= desc %></p>
<div class="mt-auto">
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=coffee">
    <button type="submit" class="w-full border-2 border-outline/20 hover:border-primary text-on-surface py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2 transition-all active:scale-95 coffee-add-btn relative overflow-hidden">
        <span class="material-symbols-outlined">add</span> Add to Order
    </button>
</form>
<% } else { %>
    <button disabled class="w-full bg-surface-variant text-on-surface-variant py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2">Unavailable</button>
<% } %>
</div>
</div>
</div>
<%
            } else if (styleType == 2) {
                // Layout 3: Latte Art Style (col-span-4)
%>
<div class="md:col-span-4 group bg-white rounded-[24px] overflow-hidden sauce-shadow transition-all duration-300 hover:-translate-y-1 flex flex-col">
<div class="h-64 overflow-hidden relative">
<img class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuDON1plLx6Q62RC9uLb-l_r20-Fh1uIuSxc3-zzfSRZbMjLOSHpzlxYbGwlWBHMWGdhKiEkE9c1XwJgK2dKjvQasXAr6p41NTUAP071RPT0HEyMknYBRlCYvrjdSBVYN8ZlOHbdLAo_o23Rq5QSan_Ey-C-6KvIW5WFpc9Kf4G8XAygP0viT0VpgOLpK_OvWTbfEM-Gb6BvU2ZQs0xPZo31km4RR0QwkaOR5v6_MnSaXqOyoW3ijMgLYw'"/>
</div>
<div class="p-6 flex flex-col flex-grow">
<div class="flex justify-between items-center mb-2">
<h3 class="font-title-md text-title-md text-charcoal-text truncate flex-1 pr-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<span class="text-primary font-title-md text-title-md">Rs. <%= price %></span>
</div>
<p class="text-on-surface-variant text-body-md mb-6 line-clamp-2"><%= desc %></p>
<div class="mt-auto">
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=coffee">
    <button type="submit" class="w-full border-2 border-outline/20 hover:border-primary text-on-surface py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2 transition-all active:scale-95 coffee-add-btn relative overflow-hidden">
        <span class="material-symbols-outlined">add</span> Add to Order
    </button>
</form>
<% } else { %>
    <button disabled class="w-full bg-surface-variant text-on-surface-variant py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2">Unavailable</button>
<% } %>
</div>
</div>
</div>
<%
            } else if (styleType == 3) {
                // Layout 4: Cold Brew Style (col-span-8)
%>
<div class="md:col-span-8 group bg-surface-container overflow-hidden rounded-[24px] transition-all duration-300 hover:-translate-y-1">
<div class="flex flex-col md:flex-row h-full">
<div class="p-8 md:w-1/2 flex flex-col justify-center">
<div class="mb-4">
<span class="bg-tertiary-container text-on-tertiary-container px-3 py-1 rounded-full font-label-sm text-[11px] mb-4 inline-block">Specialty</span>
<h3 class="font-headline-lg text-headline-lg text-charcoal-text mb-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
</div>
<p class="text-on-surface-variant text-body-md mb-8 line-clamp-3"><%= desc %></p>
<div class="flex items-center gap-4">
<span class="text-primary font-title-md text-title-md text-2xl">Rs. <%= price %></span>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="flex-1 m-0">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=coffee">
    <button type="submit" class="w-full bg-primary hover:bg-primary-container text-white py-4 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2 transition-all active:scale-95 coffee-add-btn relative overflow-hidden">
        <span class="material-symbols-outlined">shopping_bag</span> Quick Add
    </button>
</form>
<% } else { %>
    <button disabled class="flex-1 bg-surface-variant text-on-surface-variant py-4 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2">Unavailable</button>
<% } %>
</div>
</div>
<div class="md:w-1/2 h-64 md:h-auto overflow-hidden relative">
<img class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuCTindc2rH02qHFCeg7LX3zewjMZWAmXVr4deA66q-D-fOkjghNKurEPJAbOPnjfiaaJBgUOW9wAJnhZ2c88DTLjsai3Ei08FToJLS_PN7yhY6m9xkxLt0AJ9xoc-E1DAoBa4fm28x1xNpEF-6z0_Px4dv2ApLKFW03r7Bo9sG1H5cTIcOHnqCCT1mvS90H8_EqUjsGBohyO1LM4iRt2-a0ia2BvoTlqxW7p4EUFK0nUbo7q-zxc8saYQ'"/>
<div class="absolute inset-0 bg-gradient-to-l from-transparent via-transparent to-surface-container hidden md:block"></div>
</div>
</div>
</div>
<%
            }
        }
    } else {
%>
    <div class="col-span-full py-12 text-center bg-surface-variant rounded-2xl border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[48px] text-on-surface-variant mb-4">coffee</span>
        <h3 class="text-xl font-bold text-on-surface mb-2">No Coffee available yet!</h3>
        <p class="text-on-surface-variant">Check back later for our new roasts.</p>
    </div>
<%
    }
%>
</section>
<!-- CTA Section -->
<section class="mt-section-gap px-gutter">
<div class="bg-inverse-surface text-inverse-on-surface rounded-[32px] p-8 md:p-16 flex flex-col md:flex-row items-center justify-between gap-8 relative overflow-hidden">
<div class="relative z-10">
<h2 class="font-headline-lg text-headline-lg mb-4">Roast to OrderRs. </h2>
<p class="text-body-lg opacity-80 max-w-md">Join our coffee subscription and get freshly roasted beans delivered to your doorstep every two weeks.</p>
</div>
<div class="relative z-10">
<button class="bg-white text-charcoal-text px-8 py-4 rounded-full font-title-md text-title-md hover:bg-secondary-container transition-colors active:scale-95">Explore Subscriptions</button>
</div>
<!-- Background Decoration -->
<div class="absolute -right-20 -bottom-20 w-80 h-80 bg-primary/20 rounded-full blur-[100px]"></div>
</div>
</section>
</main>
<!-- Footer -->
<footer class="w-full mt-section-gap bg-surface-container-highest dark:bg-surface-container-lowest border-t border-outline/10">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-8 md:mb-0">
<span class="font-title-md text-title-md text-primary block mb-2 font-bold">Bite Sync</span>
<p class="text-on-surface-variant font-body-md text-body-md max-w-xs">Crafted for flavor, designed for the discerning palate.</p>
</div>
<div class="text-center md:text-right">
<p class="text-on-surface-variant font-body-md text-body-md">© 2024 Bite Sync. Crafted for flavor.</p>
</div>
</div>
</footer>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 flex justify-around items-center px-4 py-2 pb-safe bg-surface-container-highest dark:bg-surface-container-low shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] rounded-t-xl">
<a class="flex flex-col items-center justify-center text-on-surface-variant py-1" href="UserHome">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1" href="#">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant py-1" href="OrderHistory">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant py-1" href="#">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<script>
        // Micro-interaction for Add buttons
        document.querySelectorAll('.coffee-add-btn').forEach(btn => {
            btn.parentElement.addEventListener('submit', function(e) {
                const button = this.querySelector('button');
                const ripple = document.createElement('span');
                ripple.className = 'absolute inset-0 bg-white/40 rounded-full animate-ping';
                button.appendChild(ripple);
                setTimeout(() => ripple.remove(), 600);
            });
        });

        // Sticky header background shift on scroll
        window.addEventListener('scroll', () => {
            const header = document.querySelector('header');
            if (window.scrollY > 50) {
                header.classList.add('backdrop-blur-md', 'bg-surface/90');
            } else {
                header.classList.remove('backdrop-blur-md', 'bg-surface/90');
            }
        });
    </script>
</body>
</html>
