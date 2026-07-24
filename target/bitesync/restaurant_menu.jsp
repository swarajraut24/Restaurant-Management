<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.project.Entities.Restaurant" %>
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

    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<MenuItem> menuItems = (List<MenuItem>) request.getAttribute("Menuitems");
    
    if (restaurant == null) {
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
<html class="light" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title><%= restaurant.getName() %> Menu | Bite Sync</title>
<script src="https://cdn.tailwindcss.comRs. plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@400;600;700;800&amp;family=Be+Vietnam+Pro:wght@400;500;600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2Rs. family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
      tailwind.config = {
        darkMode: "class",
        theme: {
          extend: {
            "colors": {
                "inverse-surface": "#3e2c2a",
                "earth-brown": "#5C4033",
                "secondary": "#855300",
                "inverse-on-surface": "#ffedea",
                "secondary-fixed": "#ffddb8",
                "surface-variant": "#fadcd8",
                "on-error": "#ffffff",
                "on-tertiary-fixed-variant": "#004c68",
                "on-secondary-container": "#684000",
                "on-tertiary-container": "#e4f3ff",
                "inverse-primary": "#ffb4ac",
                "on-surface": "#271716",
                "tertiary-fixed-dim": "#7dd0fd",
                "surface-container-lowest": "#ffffff",
                "on-primary-fixed": "#410003",
                "surface-tint": "#bb181e",
                "secondary-container": "#fea619",
                "surface": "#fff8f7",
                "outline-variant": "#e4beb9",
                "error-container": "#ffdad6",
                "surface-container-high": "#ffe2de",
                "sauce-accent": "#E65100",
                "primary-fixed": "#ffdad6",
                "on-tertiary": "#ffffff",
                "background": "#fff8f7",
                "surface-bright": "#fff8f7",
                "primary": "#ad0916",
                "on-primary": "#ffffff",
                "surface-dim": "#f1d3d0",
                "on-primary-container": "#ffedeb",
                "on-background": "#271716",
                "surface-container-highest": "#fadcd8",
                "on-primary-fixed-variant": "#93000e",
                "error": "#ba1a1a",
                "charcoal-text": "#1A1A1A",
                "primary-fixed-dim": "#ffb4ac",
                "surface-container": "#ffe9e6",
                "on-tertiary-fixed": "#001e2c",
                "surface-container-low": "#fff0ef",
                "secondary-fixed-dim": "#ffb95f",
                "outline": "#906f6c",
                "tertiary-fixed": "#c3e8ff",
                "cream-surface": "#FFFBF5",
                "on-secondary": "#ffffff",
                "tertiary": "#005c7d",
                "tertiary-container": "#00769f",
                "on-error-container": "#93000a",
                "on-surface-variant": "#5b403d",
                "on-secondary-fixed": "#2a1700",
                "primary-container": "#d12b2b",
                "on-secondary-fixed-variant": "#653e00",
                "basil-green": "#436D2E"
            },
            "borderRadius": {
                "DEFAULT": "0.25rem",
                "lg": "0.5rem",
                "xl": "0.75rem",
                "full": "9999px"
            },
            "spacing": {
                "unit": "4px",
                "gutter": "24px",
                "section-gap": "48px",
                "margin-mobile": "16px",
                "margin-desktop": "64px"
            },
            "fontFamily": {
                "headline-lg-mobile": ["Plus Jakarta Sans"],
                "body-md": ["Be Vietnam Pro"],
                "body-lg": ["Be Vietnam Pro"],
                "display-xl": ["Plus Jakarta Sans"],
                "label-sm": ["Be Vietnam Pro"],
                "headline-lg": ["Plus Jakarta Sans"],
                "title-md": ["Plus Jakarta Sans"]
            },
            "fontSize": {
                "headline-lg-mobile": ["28px", {"lineHeight": "34px", "fontWeight": "700"}],
                "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}],
                "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                "display-xl": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                "label-sm": ["13px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600"}],
                "headline-lg": ["32px", {"lineHeight": "40px", "fontWeight": "700"}],
                "title-md": ["20px", {"lineHeight": "28px", "fontWeight": "600"}]
            }
          },
        },
      }
    </script>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            display: inline-block;
            vertical-align: middle;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -10px rgba(92, 64, 51, 0.15);
        }
        .sauce-shadow-hover:hover {
            box-shadow: 0 20px 40px -15px rgba(92, 64, 51, 0.25);
            transform: translateY(-4px);
        }
        ::-webkit-scrollbar {
            width: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #fff8f7;
        }
        ::-webkit-scrollbar-thumb {
            background: #e4beb9;
            border-radius: 10px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #906f6c;
        }
        .category-scroll::-webkit-scrollbar {
            display: none;
        }
    </style>
</head>
<body class="bg-background text-on-background font-body-md selection:bg-primary-fixed selection:text-on-primary-fixed overflow-x-hidden">
<!-- TopAppBar -->
<header class="fixed top-0 w-full z-50 shadow-sm bg-surface">
<div class="flex justify-between items-center px-gutter w-full h-16 md:h-20 max-w-screen-2xl mx-auto">
<div class="flex items-center gap-8">
<h1 class="font-headline-lg text-headline-lg font-bold text-primary">Bite Sync</h1>
<nav class="hidden md:flex items-center gap-6">
<a class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors" href="UserHome">Home</a>
<a class="font-label-sm text-label-sm text-primary border-b-2 border-primary" href="#">Menu</a>
<a class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
<a class="font-label-sm text-label-sm text-on-surface-variant hover:text-primary transition-colors" href="#">Profile</a>
</nav>
</div>
<div class="flex items-center gap-4">
<form action="UserHome" method="GET" class="relative hidden sm:block">
<span class="material-symbols-outlined absolute left-3 top-1/2 -translate-y-1/2 text-outline">search</span>
<input name="search" class="bg-surface-container-low border-none rounded-full pl-10 pr-4 py-2 text-body-md focus:ring-2 focus:ring-primary w-64 outline-none" placeholder="Search flavors..." type="text"/>
</form>
<a href="checkout.jsp" class="p-2 text-on-surface-variant hover:bg-surface-variant rounded-full transition-colors relative">
<span class="material-symbols-outlined" data-icon="shopping_cart">shopping_cart</span>
<% if (totalItems > 0) { %>
    <span class="absolute top-1 right-1 w-4 h-4 bg-primary text-white text-[10px] flex items-center justify-center rounded-full"><%= totalItems %></span>
<% } %>
</a>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden border-2 border-primary-container">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</div>
</header>
<main class="pt-20 md:pt-24 pb-20 md:pb-12 min-h-screen max-w-screen-2xl mx-auto px-4 md:px-gutter">
<div class="flex flex-col md:flex-row gap-gutter mt-8">
<!-- Sidebar / Category Filters -->
<aside class="w-full md:w-64 flex-shrink-0">
<div class="sticky top-28 bg-surface-container-low p-6 rounded-xl border border-outline-variant/30">
<h2 class="font-title-md text-title-md mb-6 text-earth-brown flex items-center gap-2">
<span class="material-symbols-outlined" data-icon="filter_list">filter_list</span>
                        Categories
                    </h2>
<ul class="space-y-2">
<li>
<button class="w-full text-left px-4 py-3 rounded-lg bg-primary-container text-on-primary-container font-label-sm flex items-center justify-between group">
<span>All Flavors</span>
<span class="material-symbols-outlined text-[18px]" data-icon="chevron_right">chevron_right</span>
</button>
</li>
<li>
<button class="w-full text-left px-4 py-3 rounded-lg hover:bg-surface-variant transition-colors text-on-surface-variant font-label-sm flex items-center justify-between group">
<span>Fast Food</span>
<span class="material-symbols-outlined text-[18px] opacity-0 group-hover:opacity-100 transition-opacity" data-icon="chevron_right">chevron_right</span>
</button>
</li>
<li>
<button class="w-full text-left px-4 py-3 rounded-lg hover:bg-surface-variant transition-colors text-on-surface-variant font-label-sm flex items-center justify-between group">
<span>Italian</span>
<span class="material-symbols-outlined text-[18px] opacity-0 group-hover:opacity-100 transition-opacity" data-icon="chevron_right">chevron_right</span>
</button>
</li>
<li>
<button class="w-full text-left px-4 py-3 rounded-lg hover:bg-surface-variant transition-colors text-on-surface-variant font-label-sm flex items-center justify-between group">
<span>Indian</span>
<span class="material-symbols-outlined text-[18px] opacity-0 group-hover:opacity-100 transition-opacity" data-icon="chevron_right">chevron_right</span>
</button>
</li>
<li>
<button class="w-full text-left px-4 py-3 rounded-lg hover:bg-surface-variant transition-colors text-on-surface-variant font-label-sm flex items-center justify-between group">
<span>Desserts</span>
<span class="material-symbols-outlined text-[18px] opacity-0 group-hover:opacity-100 transition-opacity" data-icon="chevron_right">chevron_right</span>
</button>
</li>
<li>
<button class="w-full text-left px-4 py-3 rounded-lg hover:bg-surface-variant transition-colors text-on-surface-variant font-label-sm flex items-center justify-between group">
<span>Beverages</span>
<span class="material-symbols-outlined text-[18px] opacity-0 group-hover:opacity-100 transition-opacity" data-icon="chevron_right">chevron_right</span>
</button>
</li>
</ul>
<div class="mt-12 pt-8 border-t border-outline-variant/30">
<h3 class="font-label-sm text-label-sm text-earth-brown mb-4">DIETARY PREFERENCE</h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<div class="flex flex-wrap gap-2">
<span class="px-3 py-1 bg-basil-green/10 text-basil-green text-[12px] font-bold rounded-full flex items-center gap-1">
<span class="w-2 h-2 rounded-full bg-basil-green"></span> Veg
                            </span>
<span class="px-3 py-1 bg-primary/10 text-primary text-[12px] font-bold rounded-full flex items-center gap-1">
<span class="w-2 h-2 rounded-full bg-primary"></span> Non-Veg
                            </span>
</div>
</div>
</div>
</aside>
<!-- Menu Grid -->
<section class="flex-grow">
<div class="mb-8 flex flex-col sm:flex-row sm:items-end justify-between gap-4">
<div>
<h2 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface"><%= restaurant.getName() %> Menu</h2>
<p class="text-on-surface-variant font-body-md mt-1"><%= restaurant.getDescription() != null Rs.  restaurant.getDescription() : "Curated artisanal experiences." %></p>
</div>
<div class="flex items-center gap-3 bg-surface-container-high px-4 py-2 rounded-full self-start">
<span class="text-label-sm text-on-surface-variant">Sort by:</span>
<select class="bg-transparent border-none focus:ring-0 text-label-sm font-bold text-on-surface p-0 pr-6 outline-none">
<option>Popularity</option>
<option>Price: Low to High</option>
<option>Price: High to Low</option>
<option>Newest</option>
</select>
</div>
</div>
<div class="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-3 gap-6">

<%
    if (menuItems == null || menuItems.isEmpty()) {
%>
    <div class="col-span-full text-center py-12 text-on-surface-variant font-body-md border border-outline-variant rounded-xl border-dashed">
        Menu for this restaurant is currently being updated. Check back soon!
    </div>
<%
    } else {
        for (MenuItem item : menuItems) {
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "images/default_food.jpg";
%>
<!-- Menu Item -->
<article class="bg-surface rounded-2xl overflow-hidden sauce-shadow sauce-shadow-hover transition-all duration-300 border border-outline-variant/20 flex flex-col group relative">
<% if (!item.isAvailable()) { %>
<div class="absolute inset-0 bg-white/60 backdrop-blur-[2px] z-20 flex items-center justify-center">
    <span class="bg-surface-container-low border border-outline-variant px-4 py-2 rounded-lg font-bold text-on-surface-variant shadow-sm rotate-[-10deg]">Out of Stock</span>
</div>
<% } %>
<div class="relative h-56 overflow-hidden">
<img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" src="<%= imgUrl %>" onerror="this.src='images/default_food.jpg'"/>
<% if (item.isVeg()) { %>
<div class="absolute top-4 left-4 bg-basil-green text-white px-3 py-1 rounded-full text-label-sm font-bold flex items-center gap-1">
<span class="material-symbols-outlined text-[16px]" style="font-variation-settings: 'FILL' 1;">eco</span> VEG
</div>
<% } else { %>
<div class="absolute top-4 left-4 bg-primary text-white px-3 py-1 rounded-full text-label-sm font-bold flex items-center gap-1">
<span class="material-symbols-outlined text-[16px]" style="font-variation-settings: 'FILL' 1;">restaurant</span> NON-VEG
</div>
<% } %>
</div>
<div class="p-5 flex flex-col flex-grow">
<div class="flex justify-between items-start mb-2">
<h3 class="font-title-md text-title-md text-on-surface"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<span class="font-bold text-secondary text-title-md">Rs. <%= String.format("%.2f", item.getPrice()) %></span>
</div>
<p class="text-on-surface-variant font-body-md line-clamp-2 mb-6 flex-grow">
    <%= item.getDescription() != null ? item.getDescription() : "Enjoy this delicious offering from " + restaurant.getName() + "." %>
</p>
<div class="flex items-center justify-between">
<div class="flex items-center gap-1">
<span class="material-symbols-outlined text-secondary-container" style="font-variation-settings: 'FILL' 1;">star</span>
<span class="font-bold text-label-sm"><%= item.getRating() > 0 Rs.  item.getRating() : "4.5" %></span>
</div>
<% if (!item.isAvailable()) { %>
    <button disabled class="bg-outline-variant text-on-surface-variant px-5 py-2 rounded-full font-label-sm flex items-center gap-2 transition-colors duration-150">
    <span class="material-symbols-outlined text-[18px]">add_shopping_cart</span> Add
    </button>
<% } else { %>
    <form action="Cartservlet" method="POST" class="m-0">
        <input type="hidden" name="action" value="ADD">
        <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
        <input type="hidden" name="redirect" value="RestaurantMenuRs. id=<%= restaurant.getRestaurantId() %>">
        <button type="submit" class="bg-primary hover:bg-primary-container text-white active:scale-95 px-5 py-2 rounded-full font-label-sm flex items-center gap-2 transition-colors duration-150">
        <span class="material-symbols-outlined text-[18px]">add_shopping_cart</span> Add
        </button>
    </form>
<% } %>
</div>
</div>
</article>
<%
        }
    }
%>

</div>
</section>
</div>
</main>
<!-- BottomNavBar (Mobile Only) -->
<nav class="fixed bottom-0 left-0 w-full flex justify-around items-center px-4 py-2 pb-safe md:hidden bg-surface-container-low shadow-[0_-4px_12px_rgba(92,64,51,0.08)] rounded-t-xl z-50">
<a class="flex flex-col items-center justify-center text-on-surface-variant py-1" href="UserHome">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 active:scale-95 transition-transform duration-150" href="#">
<span class="material-symbols-outlined" style="font-variation-settings: 'FILL' 1;">restaurant_menu</span>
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
<!-- Floating Action Button for View Cart -->
<button class="fixed bottom-24 right-6 md:bottom-12 md:right-12 bg-secondary text-white w-16 h-16 rounded-full shadow-xl flex items-center justify-center group hover:scale-110 transition-transform active:scale-95 z-40">
<span class="material-symbols-outlined text-3xl">shopping_basket</span>
<span class="absolute -top-1 -right-1 bg-primary border-2 border-white text-white text-[10px] font-bold w-6 h-6 flex items-center justify-center rounded-full">0</span>
<div class="absolute right-full mr-4 bg-inverse-surface text-white px-4 py-2 rounded-lg text-label-sm whitespace-nowrap opacity-0 group-hover:opacity-100 translate-x-2 group-hover:translate-x-0 transition-all pointer-events-none">
            View Cart
        </div>
</button>
<script>
        // Micro-interactions for category selection
        document.querySelectorAll('aside button').forEach(button => {
            button.addEventListener('click', () => {
                document.querySelectorAll('aside button').forEach(b => {
                    b.classList.remove('bg-primary-container', 'text-on-primary-container');
                    b.classList.add('hover:bg-surface-variant', 'text-on-surface-variant');
                });
                button.classList.add('bg-primary-container', 'text-on-primary-container');
                button.classList.remove('hover:bg-surface-variant', 'text-on-surface-variant');
            });
        });
    </script>
</body></html>
