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
<html lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Bite Sync - <%= category.substring(0, 1).toUpperCase() + category.substring(1) %></title>
<script src="https://cdn.tailwindcss.comRs. plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2Rs. family=Plus+Jakarta+Sans:wght@400;600;700;800&amp;family=Be+Vietnam+Pro:wght@400;500;600&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2Rs. family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            display: inline-block;
            line-height: 1;
            text-transform: none;
            letter-spacing: normal;
            word-wrap: normal;
            white-space: nowrap;
            direction: ltr;
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -5px rgba(92, 64, 51, 0.12), 0 4px 12px -4px rgba(92, 64, 51, 0.08);
        }
        .pizza-card-hover:hover {
            transform: translateY(-4px);
            box-shadow: 0 20px 40px -10px rgba(92, 64, 51, 0.18);
        }
        .custom-scrollbar::-webkit-scrollbar {
            width: 6px;
        }
        .custom-scrollbar::-webkit-scrollbar-track {
            background: #fff8f7;
        }
        .custom-scrollbar::-webkit-scrollbar-thumb {
            background: #e4beb9;
            border-radius: 10px;
        }
    </style>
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
</head>
<body class="bg-background text-on-surface custom-scrollbar selection:bg-primary-fixed selection:text-on-primary-fixed">
<!-- TopNavBar -->
<header class="w-full top-0 sticky z-50 shadow-sm bg-surface dark:bg-surface-dim">
<nav class="flex justify-between items-center px-gutter py-4 max-w-7xl mx-auto">
<div class="flex items-center gap-8">
<a href="UserHome" class="font-display-xl text-[24px] text-primary dark:text-primary-fixed cursor-pointer font-bold">Bite Sync</a>
<div class="hidden md:flex gap-6">
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="UserHome">Home</a>
<a class="font-body-md text-body-md text-primary dark:text-primary-fixed border-b-2 border-primary pb-1" href="#">Menu</a>
<a class="font-body-md text-body-md text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
</div>
</div>
<div class="flex items-center gap-4">
<div class="hidden lg:flex items-center bg-surface-container-high rounded-full px-4 py-2 gap-2">
<span class="material-symbols-outlined text-on-surface-variant">search</span>
<input class="bg-transparent border-none focus:ring-0 text-body-md font-body-md w-48 outline-none" placeholder="Search for flavors..." type="text"/>
</div>
<a href="checkout.jsp" class="material-symbols-outlined text-primary p-2 transition-transform scale-95 active:scale-90 relative">
    shopping_cart
    <% if (totalItems > 0) { %>
        <span class="absolute top-0 right-0 w-4 h-4 bg-primary text-white text-[10px] flex items-center justify-center rounded-full"><%= totalItems %></span>
    <% } %>
</a>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold overflow-hidden border-2 border-primary-container">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</nav>
</header>
<main class="max-w-7xl mx-auto px-margin-mobile md:px-gutter py-8">
<!-- Hero Category Section -->
<section class="relative h-[300px] md:h-[400px] w-full rounded-3xl overflow-hidden mb-section-gap sauce-shadow flex items-center justify-center bg-surface-variant border border-outline-variant">
<!-- We can use a generic hero or dynamically select one based on category if we had images. Using a simple text hero for now -->
<div class="text-center p-8 z-10 relative">
    <span class="inline-block px-3 py-1 bg-secondary-container text-on-secondary-container font-label-sm text-label-sm rounded-lg mb-4 uppercase tracking-widest"><%= category %></span>
    <h1 class="font-display-xl text-display-xl text-on-surface mb-2 md:text-6xl font-bold capitalize">Explore <%= category %></h1>
    <p class="font-body-lg text-body-lg text-on-surface-variant max-w-xl mx-auto">
        Discover the finest selections of <%= category %>, prepared with the freshest ingredients and authentic recipes.
    </p>
</div>
</section>

<!-- Filter Bar -->
<section class="flex flex-col md:flex-row justify-between items-start md:items-center gap-6 mb-12">
<% if (!"ice cream".equalsIgnoreCase(category)) { %>
<div class="flex items-center gap-4 p-1 bg-surface-container-low rounded-xl border border-outline-variant overflow-x-auto w-full md:w-auto">
<button class="filter-btn active whitespace-nowrap px-6 py-2 rounded-lg font-title-md text-body-md bg-primary text-on-primary transition-all shadow-sm" onclick="filterItems('all')">All</button>
<button class="filter-btn whitespace-nowrap px-6 py-2 rounded-lg font-title-md text-body-md text-on-surface-variant hover:bg-surface-variant transition-all" onclick="filterItems('veg')">
<span class="flex items-center gap-2">
<span class="w-3 h-3 bg-basil-green rounded-full"></span> Veg
</span>
</button>
<button class="filter-btn whitespace-nowrap px-6 py-2 rounded-lg font-title-md text-body-md text-on-surface-variant hover:bg-surface-variant transition-all" onclick="filterItems('non-veg')">
<span class="flex items-center gap-2">
<span class="w-3 h-3 bg-primary rounded-full"></span> Non-Veg
</span>
</button>
</div>
<% } else { %>
<div class="flex items-center gap-4 w-full md:w-auto"></div>
<% } %>
<div class="flex items-center gap-2 text-on-surface-variant">
<span class="material-symbols-outlined">sort</span>
<span class="font-label-sm text-label-sm">SORT BY: RELEVANCE</span>
</div>
</section>

<!-- Item Grid -->
<section class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
<%
    if (categoryItems != null && !categoryItems.isEmpty()) {
        for (MenuItem item : categoryItems) {
            String categoryClass = item.isVeg() ? "veg" : "non-veg";
            String tagClass = item.isVeg() ? "bg-basil-green text-white" : "bg-primary text-white";
            String tagText = item.isVeg() ? "Veg" : "Non-Veg";
            
            String imgUrl = (item.getImageName() != null && !item.getImageName().isEmpty()) ? "images/" + item.getImageName() 
                            : "images/default_food.jpg";
%>
<article class="pizza-item group bg-white dark:bg-surface-dim rounded-2xl overflow-hidden pizza-card-hover transition-all duration-300 border border-outline-variant/30 flex flex-col" data-category="<%= categoryClass %>">
<div class="relative h-48 overflow-hidden">
<img class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500" src="<%= imgUrl %>" onerror="this.src='images/default_food.jpg'"/>
<% if (!"ice cream".equalsIgnoreCase(category)) { %>
<div class="absolute top-4 right-4 <%= tagClass %> px-3 py-1 rounded-full text-[10px] font-bold uppercase tracking-wider"><%= tagText %></div>
<% } %>
</div>
<div class="p-6 flex flex-col flex-grow">
<h3 class="font-title-md text-title-md text-on-surface mb-1"><%= item.getName() %></h3>
<p class="text-sm font-bold text-primary mb-1">From: <%= item.getRestaurant().getName() %></p>
<p class="font-body-md text-body-md text-on-surface-variant mb-4 line-clamp-2 text-sm"><%= item.getDescription() != null ? item.getDescription() : "Delicious " + category + " from " + item.getRestaurant().getName() %></p>
<div class="flex items-center justify-between mt-auto pt-4 border-t border-outline-variant/30">
<span class="font-headline-lg text-[24px] font-bold text-primary">Rs. <%= String.format("%.2f", item.getPrice()) %></span>
<% if (item.isAvailable()) { %>
    <form action="Cartservlet" method="POST" class="m-0">
        <input type="hidden" name="action" value="ADD">
        <input type="hidden" name="itemid" value="<%= item.getItemId() %>">
        <input type="hidden" name="redirect" value="CategoryMenu?category=<%= java.net.URLEncoder.encode(category, "UTF-8") %>">
        <button type="submit" class="bg-primary hover:bg-primary-container text-on-primary w-10 h-10 rounded-full flex items-center justify-center transition-transform active:scale-90 shadow-md relative overflow-hidden btn-add-anim">
            <span class="material-symbols-outlined">add</span>
        </button>
    </form>
<% } else { %>
    <span class="text-on-surface-variant text-sm font-semibold italic bg-surface px-3 py-1 rounded">Unavailable</span>
<% } %>
</div>
</div>
</article>
<%
        }
    } else {
%>
    <div class="col-span-full py-12 text-center bg-surface-variant rounded-2xl border-2 border-dashed border-outline-variant">
        <span class="material-symbols-outlined text-[48px] text-on-surface-variant mb-4">restaurant</span>
        <h3 class="text-xl font-bold text-on-surface mb-2">No <%= category %> available yet!</h3>
        <p class="text-on-surface-variant">Check back later for exciting new menu additions.</p>
    </div>
<%
    }
%>
</section>
</main>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 flex justify-around items-center px-4 py-2 pb-safe bg-surface-container-highest dark:bg-surface-container-low shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] rounded-t-xl">
<a href="UserHome" class="flex flex-col items-center justify-center text-on-surface-variant">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a href="#" class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a href="OrderHistory" class="flex flex-col items-center justify-center text-on-surface-variant">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a href="#" class="flex flex-col items-center justify-center text-on-surface-variant">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<!-- Footer -->
<footer class="bg-surface-container-highest dark:bg-surface-container-lowest mt-section-gap w-full border-t border-outline-variant/50">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-8 md:mb-0 text-center md:text-left">
<span class="font-title-md text-title-md text-primary block mb-2 font-bold">Bite Sync</span>
<p class="font-body-md text-body-md text-on-surface-variant max-w-xs">Elevating the everyday meal into a culinary journey.</p>
</div>
<div class="text-center md:text-right">
<p class="font-body-md text-body-md text-on-surface-variant">© 2024 Bite Sync. Crafted for flavor.</p>
</div>
</div>
</footer>
<script>
        function filterItems(category) {
            const items = document.querySelectorAll('.pizza-item');
            const buttons = document.querySelectorAll('.filter-btn');
            
            buttons.forEach(btn => {
                btn.classList.remove('bg-primary', 'text-on-primary', 'active', 'shadow-sm');
                btn.classList.add('text-on-surface-variant');
            });

            const activeBtn = event.currentTarget;
            activeBtn.classList.remove('text-on-surface-variant');
            activeBtn.classList.add('bg-primary', 'text-on-primary', 'active', 'shadow-sm');

            items.forEach(item => {
                if (category === 'all') {
                    item.style.display = 'flex';
                    setTimeout(() => item.style.opacity = '1', 10);
                } else {
                    if (item.getAttribute('data-category') === category) {
                        item.style.display = 'flex';
                        setTimeout(() => item.style.opacity = '1', 10);
                    } else {
                        item.style.opacity = '0';
                        setTimeout(() => item.style.display = 'none', 300);
                    }
                }
            });
        }

        // Add micro-interactions for Add buttons
        document.querySelectorAll('.btn-add-anim').forEach(btn => {
            btn.parentElement.addEventListener('submit', function(e) {
                const ripple = document.createElement('span');
                ripple.className = 'absolute inset-0 bg-white/40 rounded-full animate-ping';
                btn.appendChild(ripple);
                setTimeout(() => ripple.remove(), 600);
            });
        });
    </script>
</body></html>
