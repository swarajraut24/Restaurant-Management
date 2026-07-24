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
<title>Biriyani Treasures | Bite Sync</title>
<script src="https://cdn.tailwindcss.comRs. plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Be+Vietnam+Pro:wght@400;500;600&family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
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
            display: inline-block;
            vertical-align: middle;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.15);
        }
        .menu-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 20px 40px -10px rgba(92, 64, 51, 0.2);
        }
        .glass-overlay {
            background: rgba(255, 248, 247, 0.85);
            backdrop-filter: blur(8px);
        }
    </style>
</head>
<body class="bg-background text-on-surface font-body-md selection:bg-primary-fixed">
<!-- TopNavBar -->
<header class="w-full top-0 sticky z-50 shadow-sm bg-surface dark:bg-surface-dim">
<nav class="flex justify-between items-center px-gutter py-4 max-w-7xl mx-auto">
<div class="flex items-center gap-8">
<a href="UserHome" class="font-display-xl text-[24px] text-primary dark:text-primary-fixed tracking-tight cursor-pointer font-bold">Bite Sync</a>
<div class="hidden md:flex gap-6">
<a class="text-on-surface-variant hover:text-primary transition-colors font-body-md" href="UserHome">Home</a>
<a class="text-primary dark:text-primary-fixed border-b-2 border-primary pb-1 font-body-md" href="#">Menu</a>
<a class="text-on-surface-variant hover:text-primary transition-colors font-body-md" href="OrderHistory">Orders</a>
<a class="text-on-surface-variant hover:text-primary transition-colors font-body-md" href="#">Profile</a>
</div>
</div>
<div class="flex items-center gap-4">
<div class="relative hidden sm:block">
<input class="bg-surface-container-low border-none rounded-full px-6 py-2 w-64 text-body-md focus:ring-2 focus:ring-primary transition-all outline-none" placeholder="Search for flavors..." type="text"/>
<span class="material-symbols-outlined absolute right-4 top-2 text-on-surface-variant">search</span>
</div>
<a href="checkout.jsp" class="relative block">
<button class="scale-95 active:scale-90 transition-transform p-2 rounded-full hover:bg-surface-variant">
<span class="material-symbols-outlined text-primary text-2xl">shopping_cart</span>
</button>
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
<main class="max-w-7xl mx-auto px-margin-mobile md:px-gutter py-8 space-y-section-gap">
<!-- Hero Section: Biriyani Category -->
<section class="relative h-[400px] md:h-[500px] rounded-3xl overflow-hidden shadow-2xl">
<div class="absolute inset-0 bg-cover bg-center transition-transform duration-1000 hover:scale-105" style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuAqsng8wlAfryG6cTBcf8Et95PqERp4wP14xnvWiY5Lallxx2RSir_9K4WJZIii2MhaU6ui7DlRmPhXLqtRBGiZZgriTKW8Sf0rZtigTwseYeAvpOJ1wSByDbaX5VvHcdd3IS3v-1FHHruWOGntjcGCKffQ1OF7XVVHPmVgMMmYPPb5JWjIcaNBwhMWV7iIz9EcQ-o2T9eG8IeSoBMe6y6jS9VSOqsSGIvXyLkf1CfFWA0LnAtzpkpskHHQFf1gcjpOUP4')">
</div>
<div class="absolute inset-0 bg-gradient-to-t from-charcoal-text/80 via-transparent to-transparent"></div>
<div class="absolute bottom-0 left-0 p-gutter md:p-12 w-full md:w-2/3 space-y-4">
<nav class="flex items-center gap-2 text-white/80 font-label-sm uppercase tracking-widest">
<span>Menu</span>
<span class="material-symbols-outlined text-sm">chevron_right</span>
<span class="text-white">Biriyani Treasures</span>
</nav>
<h1 class="text-white font-display-xl text-display-xl leading-tight">The Art of <br/><span class="text-secondary-container">Authentic Biriyani</span></h1>
<p class="text-white/90 text-body-lg max-w-xl">From the royal kitchens of Lucknow to the aromatic streets of Hyderabad, experience the world's most beloved rice heritage.</p>
</div>
</section>
<!-- Filter & Sorting Bar -->
<div class="flex flex-wrap items-center justify-between gap-4 py-4 border-b border-outline-variant">
<div class="flex gap-2 overflow-x-auto no-scrollbar whitespace-nowrap">
<span class="px-4 py-2 bg-primary text-on-primary rounded-full font-label-sm cursor-pointer shadow-md">All Varieties</span>
<span class="px-4 py-2 bg-surface-container-high text-on-surface-variant rounded-full font-label-sm cursor-pointer hover:bg-surface-variant transition-colors">Vegetarian</span>
<span class="px-4 py-2 bg-surface-container-high text-on-surface-variant rounded-full font-label-sm cursor-pointer hover:bg-surface-variant transition-colors">Spicy</span>
</div>
<div class="flex items-center gap-2 text-on-surface-variant">
<span class="material-symbols-outlined">sort</span>
<span class="font-label-sm uppercase">Sort by Popularity</span>
</div>
</div>
<!-- Bento-style Grid for Menu Items -->
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
<%
    if (categoryItems != null && !categoryItems.isEmpty()) {
        for (int i = 0; i < categoryItems.size(); i++) {
            MenuItem item = categoryItems.get(i);
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "https://lh3.googleusercontent.com/aida-public/AB6AXuDnZYzvyq2pW0ElWBOGgc3Be_UH4aP5RHzscNtat6hxeru4MD7kJtYLBfdMTy6JhPuuR7LR-EBC8RIgyHpqVUllt5FlckbmQKzBUayfC_2iNteuyCh_7jnWhFHjG98tjJzfXZfiVMimo_eHOf8xGHJXRyaKsEjsyw0zPwjb6a-IDzOh1IRmik5NqPmEgdVZZitYP0cT8ja5g1pcYJ0goQArBY0AY-DsS-nTiXy-VEmz7_3iAXmIPLDrBQ";
            String desc = item.getDescription() != null ? item.getDescription() : "A flavorful biryani dish cooked with aromatic basmati rice.";
            String price = String.format("%.2f", item.getPrice());
            
            String tagClass = item.isVeg() ? "bg-basil-green text-white" : "bg-primary text-on-primary";
            String tagIcon = item.isVeg() Rs.  "eco" : "local_fire_department";
            String tagText = item.isVeg() Rs.  "Vegetarian" : "Must Try";
            
            String vegNonVegIcon = item.isVeg() 
                Rs.  "<span class=\"bg-green-100 text-green-700 p-1 rounded-sm\"><span class=\"material-symbols-outlined text-xs\">circle</span></span>" 
                : "<span class=\"bg-red-100 text-red-700 p-1 rounded-sm\"><span class=\"material-symbols-outlined text-xs\">circle</span></span>";
%>
<div class="menu-card bg-surface-container-lowest rounded-2xl overflow-hidden sauce-shadow transition-all group border border-outline-variant/30 flex flex-col">
<div class="relative h-64 overflow-hidden">
<img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="<%= imgUrl %>" onerror="this.src='https://lh3.googleusercontent.com/aida-public/AB6AXuDnZYzvyq2pW0ElWBOGgc3Be_UH4aP5RHzscNtat6hxeru4MD7kJtYLBfdMTy6JhPuuR7LR-EBC8RIgyHpqVUllt5FlckbmQKzBUayfC_2iNteuyCh_7jnWhFHjG98tjJzfXZfiVMimo_eHOf8xGHJXRyaKsEjsyw0zPwjb6a-IDzOh1IRmik5NqPmEgdVZZitYP0cT8ja5g1pcYJ0goQArBY0AY-DsS-nTiXy-VEmz7_3iAXmIPLDrBQ'"/>
<div class="absolute top-4 left-4 <%= tagClass %> px-3 py-1 rounded-md text-label-sm flex items-center gap-1">
<span class="material-symbols-outlined text-sm"><%= tagIcon %></span>
                        <%= tagText %>
                    </div>
</div>
<div class="p-6 flex-grow flex flex-col justify-between">
<div>
<div class="flex justify-between items-start mb-2">
<h3 class="font-title-md text-title-md text-charcoal-text truncate pr-2"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<%= vegNonVegIcon %>
</div>
<p class="text-on-surface-variant text-body-md line-clamp-2 mb-4"><%= desc %></p>
</div>
<div class="flex justify-between items-center mt-4 border-t border-outline-variant/30 pt-4">
<span class="font-headline-lg text-secondary text-2xl font-bold">Rs. <%= price %></span>
<% if (item.isAvailable()) { %>
<form action="Cartservlet" method="POST" class="m-0">
    <input type="hidden" name="action" value="ADD">
    <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
    <input type="hidden" name="redirect" value="CategoryMenu?category=biryani">
    <button type="submit" class="add-btn bg-primary hover:bg-primary-container text-on-primary px-6 py-2 rounded-full font-label-sm transition-all flex items-center gap-2 active:scale-95 relative overflow-hidden">
        <span class="material-symbols-outlined text-lg">add</span>
        Add
    </button>
</form>
<% } else { %>
    <button disabled class="bg-surface-variant text-on-surface-variant px-6 py-2 rounded-full font-label-sm">Unavailable</button>
<% } %>
</div>
</div>
</div>
<%
        }
    } else {
%>
    <div class="col-span-full py-12 text-center bg-surface-variant rounded-2xl border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[48px] text-on-surface-variant mb-4">restaurant</span>
        <h3 class="text-xl font-bold text-on-surface mb-2">No Biryani available yet!</h3>
        <p class="text-on-surface-variant">Check back later for exciting new menu additions.</p>
    </div>
<%
    }
%>
</div>
</main>
<!-- Footer -->
<footer class="w-full mt-section-gap bg-surface-container-highest dark:bg-surface-container-lowest border-t border-outline/10">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-8 md:mb-0 space-y-4">
<span class="font-title-md text-title-md text-primary font-bold">Bite Sync</span>
<p class="text-on-surface-variant max-w-xs text-body-md">Delivering the finest culinary experiences directly to your doorstep. Every meal is a masterpiece.</p>
</div>
<div class="grid grid-cols-2 gap-12 text-body-md">
<div class="space-y-3">
<h4 class="font-title-md text-charcoal-text">Explore</h4>
<ul class="space-y-2 text-on-surface-variant">
<li class="hover:text-sauce-accent cursor-pointer transition-colors">About Us</li>
<li class="hover:text-sauce-accent cursor-pointer transition-colors">Menu</li>
<li class="hover:text-sauce-accent cursor-pointer transition-colors">Gift Cards</li>
</ul>
</div>
<div class="space-y-3">
<h4 class="font-title-md text-charcoal-text">Support</h4>
<ul class="space-y-2 text-on-surface-variant">
<li class="hover:text-sauce-accent cursor-pointer transition-colors">Contact</li>
<li class="hover:text-sauce-accent cursor-pointer transition-colors">Privacy Policy</li>
<li class="hover:text-sauce-accent cursor-pointer transition-colors">Terms of Service</li>
</ul>
</div>
</div>
</div>
<div class="text-center py-6 border-t border-outline-variant/30 text-on-surface-variant font-label-sm">
            © 2024 Bite Sync. Crafted for flavor.
        </div>
</footer>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 flex justify-around items-center px-4 py-2 pb-safe bg-surface-container-highest dark:bg-surface-container-low shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] rounded-t-xl">
<a class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" href="UserHome">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 active:scale-95 transition-all duration-200" href="#">
<span class="material-symbols-outlined">restaurant_menu</span>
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
        // Micro-interaction for Add buttons
        const addButtons = document.querySelectorAll('.add-btn');
        addButtons.forEach(btn => {
            btn.parentElement.addEventListener('submit', function(e) {
                const button = this.querySelector('button');
                const ripple = document.createElement('span');
                ripple.className = 'absolute inset-0 bg-white/40 rounded-full animate-ping';
                button.appendChild(ripple);
                setTimeout(() => ripple.remove(), 600);
            });
        });
    </script>
</body></html>
