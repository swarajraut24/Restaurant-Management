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
<title>Bite Sync - Artisanal Pasta Collection</title>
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
            box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.12);
        }
        .text-balance { text-wrap: balance; }
    </style>
</head>
<body class="bg-background text-on-background font-body-md selection:bg-primary-container selection:text-on-primary-container">
<!-- TopNavBar (Shared Component) -->
<header class="w-full top-0 sticky z-40 shadow-sm bg-surface dark:bg-surface-dim">
<nav class="flex justify-between items-center px-gutter py-4 max-w-7xl mx-auto">
<a href="UserHome" class="font-display-xl text-[24px] text-primary dark:text-primary-fixed tracking-tight cursor-pointer font-bold">Bite Sync</a>
<div class="hidden md:flex gap-8 items-center">
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="UserHome">Home</a>
<a class="font-body-md text-body-md text-primary dark:text-primary-fixed border-b-2 border-primary pb-1 transition-colors" href="#">Menu</a>
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="#">Profile</a>
</div>
<div class="flex items-center gap-4">
<a href="checkout.jsp" class="relative block">
<button class="material-symbols-outlined text-primary scale-95 active:scale-90 transition-transform p-2 bg-surface-container rounded-full" title="Cart">
                    shopping_cart
                </button>
<% if (totalItems > 0) { %>
    <span class="absolute -top-1 -right-1 w-4 h-4 bg-primary text-white text-[10px] flex items-center justify-center rounded-full"><%= totalItems %></span>
<% } %>
</a>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden md:flex hidden border-2 border-primary-container">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</nav>
</header>
<main class="max-w-7xl mx-auto px-4 md:px-gutter mb-24">
<!-- Category Hero -->
<section class="mt-8 rounded-3xl overflow-hidden relative h-[400px] md:h-[500px] flex items-end">
<img alt="Artisanal Pasta" class="absolute inset-0 w-full h-full object-cover brightness-75 transition-transform duration-700 hover:scale-105" src="https://lh3.googleusercontent.com/aida-public/AB6AXuB0okujPsDkG3yvku_rSdUmQY5ZOlk9h0JDJUfhNVEsLToYsJcLWA9ffEcZz__5g4ugAK3B82amFjKsxYX1Rjc7pQHERULBtqQXUMN8UHgeGY9T7pHof3_jfyYgVLwzvoeU8WjNad4F3Xrr8VGlpKG85VzmLYOVLt5ILGojancZqm3MdGU9zv3PY7WttwZOzrdsFwbgJNSAMBRV6BR2QgATWBB7h2YsgqNrOnnjP0e8ekIO-xhClrp2z4d3G4gHmeyJbq8"/>
<div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent"></div>
<div class="relative z-10 p-8 md:p-16 w-full">
<nav class="flex gap-2 mb-4">
<span class="px-3 py-1 bg-primary/90 text-white rounded-full text-label-sm font-label-sm uppercase tracking-wider">Chef's Special</span>
<span class="px-3 py-1 bg-basil-green/90 text-white rounded-full text-label-sm font-label-sm uppercase tracking-wider">Handmade Daily</span>
</nav>
<h1 class="font-display-xl text-display-xl md:text-[64px] text-white leading-tight mb-4 text-balance">The Artisanal Pasta Collection</h1>
<p class="font-body-lg text-body-lg text-white/90 max-w-2xl text-balance">
                    From the sun-drenched fields of Tuscany to your table. Our pasta is extruded through bronze dies and slow-dried for the perfect al dente texture.
                </p>
</div>
</section>
<!-- Menu Filter Tabs -->
<div class="flex gap-4 mt-12 overflow-x-auto pb-4 no-scrollbar">
<button class="bg-primary text-white px-6 py-2 rounded-full font-label-sm text-label-sm whitespace-nowrap shadow-lg shadow-primary/20">All Pasta</button>
<button class="bg-surface-container-high text-on-surface-variant px-6 py-2 rounded-full font-label-sm text-label-sm whitespace-nowrap hover:bg-surface-container-highest transition-colors">Creamy</button>
<button class="bg-surface-container-high text-on-surface-variant px-6 py-2 rounded-full font-label-sm text-label-sm whitespace-nowrap hover:bg-surface-container-highest transition-colors">Tomato Based</button>
<button class="bg-surface-container-high text-on-surface-variant px-6 py-2 rounded-full font-label-sm text-label-sm whitespace-nowrap hover:bg-surface-container-highest transition-colors">Vegetarian</button>
<button class="bg-surface-container-high text-on-surface-variant px-6 py-2 rounded-full font-label-sm text-label-sm whitespace-nowrap hover:bg-surface-container-highest transition-colors">Pesto &amp; Oils</button>
</div>
<!-- Bento Grid Menu Items -->
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-12 gap-gutter mt-8">
<%
    if (categoryItems != null && !categoryItems.isEmpty()) {
        for (int i = 0; i < categoryItems.size(); i++) {
            MenuItem item = categoryItems.get(i);
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "https://lh3.googleusercontent.com/aida-public/AB6AXuB0okujPsDkG3yvku_rSdUmQY5ZOlk9h0JDJUfhNVEsLToYsJcLWA9ffEcZz__5g4ugAK3B82amFjKsxYX1Rjc7pQHERULBtqQXUMN8UHgeGY9T7pHof3_jfyYgVLwzvoeU8WjNad4F3Xrr8VGlpKG85VzmLYOVLt5ILGojancZqm3MdGU9zv3PY7WttwZOzrdsFwbgJNSAMBRV6BR2QgATWBB7h2YsgqNrOnnjP0e8ekIO-xhClrp2z4d3G4gHmeyJbq8";
            String desc = item.getDescription() != null ? item.getDescription() : "Freshly made artisanal pasta.";
            String price = String.format("%.2f", item.getPrice());
            
            int styleIndex = i % 4;
            
            if (styleIndex == 0) {
%>
<!-- Style 0: Large Horizontal, Image Left -->
<div class="lg:col-span-7 group relative bg-white rounded-3xl overflow-hidden sauce-shadow transition-all hover:-translate-y-1">
<div class="flex flex-col md:flex-row h-full">
<div class="md:w-1/2 h-64 md:h-auto overflow-hidden">
<img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuB0okujPsDkG3yvku_rSdUmQY5ZOlk9h0JDJUfhNVEsLToYsJcLWA9ffEcZz__5g4ugAK3B82amFjKsxYX1Rjc7pQHERULBtqQXUMN8UHgeGY9T7pHof3_jfyYgVLwzvoeU8WjNad4F3Xrr8VGlpKG85VzmLYOVLt5ILGojancZqm3MdGU9zv3PY7WttwZOzrdsFwbgJNSAMBRV6BR2QgATWBB7h2YsgqNrOnnjP0e8ekIO-xhClrp2z4d3G4gHmeyJbq8'"/>
</div>
<div class="md:w-1/2 p-8 flex flex-col justify-center">
<div class="flex justify-between items-start mb-4">
<h3 class="font-title-md text-title-md text-charcoal-text truncate pr-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<span class="text-primary font-bold text-lg">Rs. <%= price %></span>
</div>
<p class="text-on-surface-variant font-body-md text-body-md mb-8 line-clamp-3"><%= desc %></p>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0 w-full">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=pasta">
    <button type="submit" class="w-full bg-primary text-white py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2 hover:bg-primary-container transition-all active:scale-95">
        <span class="material-symbols-outlined">add_shopping_cart</span>
        Add to Cart
    </button>
</form>
<% } else { %>
    <button disabled class="w-full bg-surface-variant text-on-surface-variant py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2">Unavailable</button>
<% } %>
</div>
</div>
<% if(item.isVeg()) { %>
<div class="absolute top-4 left-4">
<span class="px-3 py-1 bg-basil-green text-white text-[10px] font-bold uppercase rounded-md">Vegetarian</span>
</div>
<% } else { %>
<div class="absolute top-4 left-4">
<span class="px-3 py-1 bg-secondary-container text-on-secondary-container text-[10px] font-bold uppercase rounded-md">Bestseller</span>
</div>
<% } %>
</div>
<%
            } else if (styleIndex == 1) {
%>
<!-- Style 1: Square/Vertical, Image Top (White Border Btn) -->
<div class="lg:col-span-5 group bg-white rounded-3xl overflow-hidden sauce-shadow transition-all hover:-translate-y-1">
<div class="h-64 overflow-hidden relative">
<img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuB0okujPsDkG3yvku_rSdUmQY5ZOlk9h0JDJUfhNVEsLToYsJcLWA9ffEcZz__5g4ugAK3B82amFjKsxYX1Rjc7pQHERULBtqQXUMN8UHgeGY9T7pHof3_jfyYgVLwzvoeU8WjNad4F3Xrr8VGlpKG85VzmLYOVLt5ILGojancZqm3MdGU9zv3PY7WttwZOzrdsFwbgJNSAMBRV6BR2QgATWBB7h2YsgqNrOnnjP0e8ekIO-xhClrp2z4d3G4gHmeyJbq8'"/>
<div class="absolute bottom-4 right-4 bg-white/90 backdrop-blur-sm px-3 py-1 rounded-full text-primary font-bold text-sm">Rs. <%= price %></div>
</div>
<div class="p-6">
<h3 class="font-title-md text-title-md text-charcoal-text mb-2 truncate"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<p class="text-on-surface-variant font-body-md text-body-md mb-6 line-clamp-2"><%= desc %></p>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0 w-full">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=pasta">
    <button type="submit" class="w-full border-2 border-primary text-primary py-2 rounded-full font-label-sm text-label-sm hover:bg-primary hover:text-white transition-all flex items-center justify-center gap-2 active:scale-95">
        <span class="material-symbols-outlined">add</span>
        Add Item
    </button>
</form>
<% } else { %>
    <button disabled class="w-full border-2 border-outline-variant text-on-surface-variant py-2 rounded-full font-label-sm text-label-sm">Unavailable</button>
<% } %>
</div>
</div>
<%
            } else if (styleIndex == 2) {
%>
<!-- Style 2: Square/Vertical, Image Top (White Border Btn + Spicy Icon) -->
<div class="lg:col-span-5 group bg-white rounded-3xl overflow-hidden sauce-shadow transition-all hover:-translate-y-1">
<div class="h-64 overflow-hidden relative">
<img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuB0okujPsDkG3yvku_rSdUmQY5ZOlk9h0JDJUfhNVEsLToYsJcLWA9ffEcZz__5g4ugAK3B82amFjKsxYX1Rjc7pQHERULBtqQXUMN8UHgeGY9T7pHof3_jfyYgVLwzvoeU8WjNad4F3Xrr8VGlpKG85VzmLYOVLt5ILGojancZqm3MdGU9zv3PY7WttwZOzrdsFwbgJNSAMBRV6BR2QgATWBB7h2YsgqNrOnnjP0e8ekIO-xhClrp2z4d3G4gHmeyJbq8'"/>
<div class="absolute bottom-4 right-4 bg-white/90 backdrop-blur-sm px-3 py-1 rounded-full text-primary font-bold text-sm">Rs. <%= price %></div>
</div>
<div class="p-6">
<div class="flex items-center gap-2 mb-2">
<h3 class="font-title-md text-title-md text-charcoal-text truncate max-w-[80%]"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<% if(!item.isVeg()) { %>
<span class="material-symbols-outlined text-sauce-accent text-sm" style="font-variation-settings: 'FILL' 1;">local_fire_department</span>
<% } else { %>
<span class="bg-green-100 text-green-700 p-0.5 rounded-sm"><span class="material-symbols-outlined text-[10px]">circle</span></span>
<% } %>
</div>
<p class="text-on-surface-variant font-body-md text-body-md mb-6 line-clamp-2"><%= desc %></p>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0 w-full">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=pasta">
    <button type="submit" class="w-full border-2 border-primary text-primary py-2 rounded-full font-label-sm text-label-sm hover:bg-primary hover:text-white transition-all flex items-center justify-center gap-2 active:scale-95">
        <span class="material-symbols-outlined">add</span>
        Add Item
    </button>
</form>
<% } else { %>
    <button disabled class="w-full border-2 border-outline-variant text-on-surface-variant py-2 rounded-full font-label-sm text-label-sm">Unavailable</button>
<% } %>
</div>
</div>
<%
            } else if (styleIndex == 3) {
%>
<!-- Style 3: Large Horizontal, Image Right -->
<div class="lg:col-span-7 group relative bg-white rounded-3xl overflow-hidden sauce-shadow transition-all hover:-translate-y-1">
<div class="flex flex-col md:flex-row h-full">
<div class="md:w-1/2 p-8 flex flex-col justify-center order-2 md:order-1">
<div class="flex justify-between items-start mb-4">
<h3 class="font-title-md text-title-md text-charcoal-text truncate pr-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<span class="text-primary font-bold text-lg">Rs. <%= price %></span>
</div>
<p class="text-on-surface-variant font-body-md text-body-md mb-8 line-clamp-3"><%= desc %></p>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0 w-full">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=pasta">
    <button type="submit" class="w-full bg-primary text-white py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2 hover:bg-primary-container transition-all active:scale-95">
        <span class="material-symbols-outlined">add_shopping_cart</span>
        Add to Cart
    </button>
</form>
<% } else { %>
    <button disabled class="w-full bg-surface-variant text-on-surface-variant py-3 rounded-full font-label-sm text-label-sm flex items-center justify-center gap-2">Unavailable</button>
<% } %>
</div>
<div class="md:w-1/2 h-64 md:h-auto overflow-hidden order-1 md:order-2">
<img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuB0okujPsDkG3yvku_rSdUmQY5ZOlk9h0JDJUfhNVEsLToYsJcLWA9ffEcZz__5g4ugAK3B82amFjKsxYX1Rjc7pQHERULBtqQXUMN8UHgeGY9T7pHof3_jfyYgVLwzvoeU8WjNad4F3Xrr8VGlpKG85VzmLYOVLt5ILGojancZqm3MdGU9zv3PY7WttwZOzrdsFwbgJNSAMBRV6BR2QgATWBB7h2YsgqNrOnnjP0e8ekIO-xhClrp2z4d3G4gHmeyJbq8'"/>
</div>
</div>
<% if(item.isVeg()) { %>
<div class="absolute top-4 right-4 z-10">
<span class="px-3 py-1 bg-basil-green text-white text-[10px] font-bold uppercase rounded-md">Vegetarian</span>
</div>
<% } %>
</div>
<%
            }
        }
    } else {
%>
    <div class="col-span-full py-16 text-center bg-surface-variant rounded-2xl border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[64px] text-on-surface-variant mb-4">restaurant</span>
        <h3 class="text-2xl font-bold text-on-surface mb-2">No Pasta currently available</h3>
        <p class="text-on-surface-variant">Please check back later for our delicious artisanal pasta options.</p>
    </div>
<%
    }
%>
</div>

<!-- Order Summary Floating Component (Desktop Only) -->
<% if (totalItems > 0) { %>
<aside class="hidden xl:block fixed right-8 bottom-32 w-80 bg-white rounded-3xl sauce-shadow p-6 border border-outline-variant/30 z-50">
<h4 class="font-title-md text-title-md mb-4 flex items-center gap-2">
<span class="material-symbols-outlined text-primary">shopping_basket</span>
                Your Basket
            </h4>
<div class="space-y-4 mb-6">
<div class="flex justify-between text-sm">
<span class="text-on-surface-variant"><%= totalItems %> <%= totalItems == 1 Rs.  "Item" : "Items" %> in cart</span>
</div>
</div>
<a href="checkout.jsp" class="block w-full text-center bg-primary text-white py-4 rounded-2xl font-bold shadow-lg shadow-primary/20 hover:shadow-xl hover:-translate-y-1 transition-all active:scale-95">
                Checkout Now
</a>
</aside>
<% } %>
</main>
<!-- Footer (Shared Component) -->
<footer class="w-full mt-section-gap bg-surface-container-highest dark:bg-surface-container-lowest border-t border-outline/10">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-8 md:mb-0">
<div class="font-title-md text-title-md text-primary font-bold mb-2">Bite Sync</div>
<p class="text-on-surface-variant font-body-md text-body-md">Crafted for flavor. Delivered with love.</p>
</div>
<div class="flex flex-wrap justify-center gap-8 mb-8 md:mb-0">
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">About Us</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Contact</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Privacy Policy</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Terms of Service</a>
</div>
<div class="text-on-surface-variant font-body-md text-body-md text-center md:text-right">
                © 2024 Bite Sync. Crafted for flavor.
            </div>
</div>
</footer>
<!-- BottomNavBar (Shared Mobile Component) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 flex justify-around items-center px-4 py-2 pb-safe bg-surface-container-highest dark:bg-surface-container-low shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] rounded-t-xl">
<a class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" href="UserHome">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 active:scale-95 transition-all duration-200" href="#">
<span class="material-symbols-outlined" style="font-variation-settings: 'FILL' 1;">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" href="OrderHistory">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" href="#">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<script>
        // Sticky Header scroll effect
        window.addEventListener('scroll', () => {
            const header = document.querySelector('header');
            if (window.scrollY > 20) {
                header.classList.add('shadow-lg');
            } else {
                header.classList.remove('shadow-lg');
            }
        });
    </script>
</body></html>
