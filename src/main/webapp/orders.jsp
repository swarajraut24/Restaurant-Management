<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.project.Entities.CustomerOrder" %>
<%@ page import="com.project.Entities.OrderItem" %>
<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.dao.OrderItemdao" %>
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

    List<CustomerOrder> allOrders = (List<CustomerOrder>) request.getAttribute("ordersList");
    List<CustomerOrder> activeOrders = new ArrayList<>();
    List<CustomerOrder> pastOrders = new ArrayList<>();

    if (allOrders != null) {
        for (CustomerOrder o : allOrders) {
            String status = o.getStatus();
            if ("DELIVERED".equalsIgnoreCase(status) || "CANCELLED".equalsIgnoreCase(status)) {
                pastOrders.add(o);
            } else {
                activeOrders.add(o);
            }
        }
    }
    
    OrderItemdao itemDao = new OrderItemdao();
    SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, yyyy");
%>
<!DOCTYPE html>
<html class="light" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Order History - Bite Sync</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&amp;family=Be+Vietnam+Pro:wght@400;600&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "on-secondary-fixed-variant": "#653e00",
                        "primary-container": "#d12b2b",
                        "inverse-primary": "#ffb4ac",
                        "on-primary-container": "#ffedeb",
                        "sauce-accent": "#E65100",
                        "charcoal-text": "#1A1A1A",
                        "tertiary-fixed": "#c3e8ff",
                        "cream-surface": "#FFFBF5",
                        "tertiary-fixed-dim": "#7dd0fd",
                        "surface-dim": "#f1d3d0",
                        "surface-container-lowest": "#ffffff",
                        "inverse-surface": "#3e2c2a",
                        "surface-bright": "#fff8f7",
                        "on-error": "#ffffff",
                        "error": "#ba1a1a",
                        "surface-container-low": "#fff0ef",
                        "on-secondary": "#ffffff",
                        "tertiary": "#005c7d",
                        "secondary-fixed": "#ffddb8",
                        "on-error-container": "#93000a",
                        "on-primary": "#ffffff",
                        "secondary-fixed-dim": "#ffb95f",
                        "on-surface": "#271716",
                        "surface-tint": "#bb181e",
                        "on-tertiary-container": "#e4f3ff",
                        "on-tertiary-fixed-variant": "#004c68",
                        "error-container": "#ffdad6",
                        "earth-brown": "#5C4033",
                        "secondary": "#855300",
                        "outline": "#906f6c",
                        "outline-variant": "#e4beb9",
                        "on-tertiary-fixed": "#001e2c",
                        "surface-container": "#ffe9e6",
                        "surface": "#fff8f7",
                        "surface-variant": "#fadcd8",
                        "on-background": "#271716",
                        "secondary-container": "#fea619",
                        "background": "#fff8f7",
                        "primary-fixed": "#ffdad6",
                        "primary-fixed-dim": "#ffb4ac",
                        "inverse-on-surface": "#ffedea",
                        "primary": "#ad0916",
                        "on-secondary-fixed": "#2a1700",
                        "on-surface-variant": "#5b403d",
                        "surface-container-high": "#ffe2de",
                        "on-primary-fixed": "#410003",
                        "basil-green": "#436D2E",
                        "surface-container-highest": "#fadcd8",
                        "on-primary-fixed-variant": "#93000e",
                        "on-tertiary": "#ffffff",
                        "on-secondary-container": "#684000",
                        "tertiary-container": "#00769f"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                    "spacing": {
                        "gutter": "24px",
                        "margin-desktop": "64px",
                        "section-gap": "48px",
                        "unit": "4px",
                        "margin-mobile": "16px"
                    },
                    "fontFamily": {
                        "title-md": ["Plus Jakarta Sans"],
                        "label-sm": ["Be Vietnam Pro"],
                        "body-lg": ["Be Vietnam Pro"],
                        "headline-lg-mobile": ["Plus Jakarta Sans"],
                        "headline-lg": ["Plus Jakarta Sans"],
                        "body-md": ["Be Vietnam Pro"],
                        "display-xl": ["Plus Jakarta Sans"]
                    },
                    "fontSize": {
                        "title-md": ["20px", {"lineHeight": "28px", "fontWeight": "600"}],
                        "label-sm": ["13px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600"}],
                        "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                        "headline-lg-mobile": ["28px", {"lineHeight": "34px", "fontWeight": "700"}],
                        "headline-lg": ["32px", {"lineHeight": "40px", "fontWeight": "700"}],
                        "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}],
                        "display-xl": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "800"}]
                    }
                },
            },
        }
    </script>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
            display: inline-block;
            line-height: 1;
            vertical-align: middle;
        }
        .sauce-shadow {
            box-shadow: 0 10px 25px -5px rgba(92, 64, 51, 0.1), 0 8px 10px -6px rgba(92, 64, 51, 0.1);
        }
        .hover-lift {
            transition: transform 0.2s cubic-bezier(0.34, 1.56, 0.64, 1), box-shadow 0.2s ease;
        }
        .hover-lift:hover {
            transform: translateY(-4px);
            box-shadow: 0 20px 25px -5px rgba(92, 64, 51, 0.15);
        }
    </style>
</head>
<body class="bg-background text-on-surface font-body-md antialiased pb-24 md:pb-0">
<!-- TopNavBar -->
<nav class="w-full top-0 sticky shadow-sm bg-surface dark:bg-surface-dim z-50">
<div class="flex justify-between items-center px-gutter py-4 max-w-7xl mx-auto">
<div class="font-display-xl text-display-xl text-primary dark:text-primary-fixed">Bite Sync</div>
<!-- Desktop Navigation -->
<div class="hidden md:flex items-center space-x-8">
<a class="text-on-surface-variant hover:text-primary font-body-md text-body-md" href="UserHome">Home</a>
<a class="text-primary border-b-2 border-primary pb-1 font-body-md text-body-md" href="OrderHistory">Orders</a>
<div class="flex items-center space-x-4 ml-4">
<button class="material-symbols-outlined text-on-surface-variant hover:text-primary transition-colors scale-95 active:scale-90">shopping_cart</button>
<div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white font-bold border-2 border-primary overflow-hidden">
    <%= (currentUser != null && currentUser.getUsername() != null) ? currentUser.getUsername().substring(0, Math.min(currentUser.getUsername().length(), 2)).toUpperCase() : "U" %>
</div>
</div>
</div>
</div>
</nav>
<main class="max-w-7xl mx-auto px-margin-mobile md:px-margin-desktop py-8">
<!-- Order History Header -->
<div class="flex flex-col md:flex-row md:items-end justify-between mb-8 gap-4">
<div>
<h1 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface">Order History</h1>
<p class="text-on-surface-variant font-body-md text-body-md mt-1">Review and manage your culinary journey.</p>
</div>
<!-- Filters & Search -->
<div class="flex flex-wrap gap-3">
<div class="relative flex-grow md:flex-grow-0">
<span class="material-symbols-outlined absolute left-3 top-1/2 -translate-y-1/2 text-on-surface-variant">search</span>
<input class="w-full md:w-64 pl-10 pr-4 py-2 rounded-xl border border-outline-variant bg-white focus:ring-primary focus:border-primary font-body-md text-body-md outline-none" placeholder="Search orders..." type="text"/>
</div>
<button class="flex items-center gap-2 px-4 py-2 border border-outline-variant rounded-xl bg-white text-on-surface-variant hover:bg-surface-variant transition-colors">
<span class="material-symbols-outlined">filter_list</span>
<span class="font-label-sm text-label-sm">Filters</span>
</button>
</div>
</div>
<!-- Active Orders Section -->
<section class="mb-section-gap">
<h2 class="font-title-md text-title-md text-secondary mb-4 flex items-center gap-2">
<span class="material-symbols-outlined" style="font-variation-settings: 'FILL' 1;">timer</span>
                Active Orders
            </h2>
<div class="grid grid-cols-1 lg:grid-cols-2 gap-gutter">
<%
    if (activeOrders.isEmpty()) {
%>
        <div class="col-span-full text-center py-8 text-on-surface-variant font-body-md border border-outline-variant rounded-xl border-dashed">
            No active orders at the moment. Time to explore the menu!
        </div>
<%
    } else {
        for (CustomerOrder order : activeOrders) {
            List<OrderItem> items = itemDao.getOrderItemsByOrder(order.getOrderId());
            String itemsSummary = "";
            int displayCount = 0;
            if (items != null) {
                for (int i = 0; i < items.size(); i++) {
                    if (i < 2) {
                        if (i > 0) itemsSummary += ", ";
                        itemsSummary += items.get(i).getQuantity() + "x " + items.get(i).getMenuItem().getName();
                    }
                    displayCount++;
                }
                if (displayCount > 2) {
                    itemsSummary += " + " + (displayCount - 2) + " items";
                }
            }
            String restaurantName = order.getRestaurant() != null ? order.getRestaurant().getName() : "Restaurant";
            
            String img1 = "";
            String img2 = "";
            if (items != null && items.size() > 0 && items.get(0).getMenuItem().getImageName() != null) {
                img1 = "images/" + items.get(0).getMenuItem().getImageName();
            } else if (order.getRestaurant() != null && order.getRestaurant().getImageName() != null) {
                img1 = "images/restaurants/" + order.getRestaurant().getImageName();
            } else {
                img1 = "images/default_food.jpg";
            }
            if (items != null && items.size() > 1 && items.get(1).getMenuItem().getImageName() != null) {
                img2 = "images/" + items.get(1).getMenuItem().getImageName();
            } else {
                img2 = img1;
            }
%>
<!-- Active Order Card -->
<div class="bg-primary-container p-6 rounded-xl text-on-primary-container sauce-shadow relative overflow-hidden group">
<div class="absolute -right-8 -top-8 w-32 h-32 bg-white/10 rounded-full transition-transform group-hover:scale-110"></div>
<div class="flex justify-between items-start mb-4 relative z-10">
<div>
<span class="bg-white/20 px-3 py-1 rounded-full font-label-sm text-label-sm"><%= order.getStatus() %></span>
<h3 class="font-title-md text-title-md mt-2"><%= restaurantName %></h3>
</div>
<div class="text-right">
<p class="font-label-sm text-label-sm opacity-80">Order #ORD-<%= order.getOrderId() %></p>
<p class="font-title-md text-title-md">Rs. <%= String.format("%.2f", order.getTotalAmount()) %></p>
</div>
</div>
<div class="flex items-center gap-4 mb-6 relative z-10">
<div class="flex -space-x-3">
<div class="w-12 h-12 rounded-lg border-2 border-primary-container overflow-hidden bg-white">
<img class="w-full h-full object-cover" src="<%= img1 %>" onerror="this.src='images/default_food.jpg'"/>
</div>
<div class="w-12 h-12 rounded-lg border-2 border-primary-container overflow-hidden bg-white">
<img class="w-full h-full object-cover" src="<%= img2 %>" onerror="this.src='images/default_food.jpg'"/>
</div>
</div>
<p class="font-body-md text-body-md italic opacity-90"><%= itemsSummary %></p>
</div>
<div class="flex gap-3 relative z-10">
<button class="flex-1 bg-white text-primary font-title-md text-body-md py-3 rounded-lg hover:bg-surface-bright transition-all active:scale-95 shadow-sm">Track Order</button>
<button class="px-4 py-3 border border-white/30 rounded-lg hover:bg-white/10 transition-all">
<span class="material-symbols-outlined">support_agent</span>
</button>
</div>
</div>
<%
        }
    }
%>
</div>
</section>
<!-- Past Orders List -->
<section>
<h2 class="font-title-md text-title-md text-secondary mb-4 flex items-center gap-2">
<span class="material-symbols-outlined">history</span>
                Past Orders
            </h2>
<div class="space-y-4">
<%
    if (pastOrders.isEmpty()) {
%>
        <div class="text-center py-8 text-on-surface-variant font-body-md border border-outline-variant rounded-xl border-dashed">
            No past orders found.
        </div>
<%
    } else {
        for (CustomerOrder order : pastOrders) {
            List<OrderItem> items = itemDao.getOrderItemsByOrder(order.getOrderId());
            String itemsSummary = "";
            int displayCount = 0;
            if (items != null) {
                for (int i = 0; i < items.size(); i++) {
                    if (i < 2) {
                        if (i > 0) itemsSummary += ", ";
                        itemsSummary += items.get(i).getQuantity() + "x " + items.get(i).getMenuItem().getName();
                    }
                    displayCount++;
                }
                if (displayCount > 2) {
                    itemsSummary += " + " + (displayCount - 2) + " items";
                }
            }
            String restaurantName = order.getRestaurant() != null ? order.getRestaurant().getName() : "Restaurant";
            
            String img1 = "";
            if (items != null && items.size() > 0 && items.get(0).getMenuItem().getImageName() != null) {
                img1 = "images/" + items.get(0).getMenuItem().getImageName();
            } else if (order.getRestaurant() != null && order.getRestaurant().getImageName() != null) {
                img1 = "images/restaurants/" + order.getRestaurant().getImageName();
            } else {
                img1 = "images/default_food.jpg";
            }
            
            boolean isCancelled = "CANCELLED".equalsIgnoreCase(order.getStatus());
            String cardClass = isCancelled ? "bg-surface-container-low border border-outline-variant/30 opacity-80" : "bg-white border border-outline-variant hover-lift";
            String imgClass = isCancelled ? "grayscale bg-surface-variant" : "shadow-inner bg-surface-variant";
            String statusTextClass = isCancelled ? "text-error font-semibold" : "text-on-surface-variant";
%>
<!-- Past Order Item -->
<div class="<%= cardClass %> p-4 md:p-6 rounded-xl flex flex-col md:flex-row gap-6 items-center">
<div class="w-24 h-24 flex-shrink-0 rounded-xl overflow-hidden <%= imgClass %>">
<img class="w-full h-full object-cover" src="<%= img1 %>" onerror="this.src='images/default_food.jpg'"/>
</div>
<div class="flex-grow text-center md:text-left">
<div class="flex flex-col md:flex-row md:items-center gap-2 mb-1">
<span class="font-title-md text-title-md text-on-surface"><%= restaurantName %></span>
<span class="hidden md:block w-1 h-1 bg-outline-variant rounded-full"></span>
<span class="text-on-surface-variant font-label-sm text-label-sm">Order #ORD-<%= order.getOrderId() %></span>
</div>
<p class="<%= statusTextClass %> font-body-md text-body-md mb-3">
    <%= order.getOrderDate() != null ? sdf.format(order.getOrderDate()) : "" %> • <%= order.getStatus() %>
</p>
<p class="text-on-surface-variant font-body-md text-body-md"><%= itemsSummary %></p>
</div>
<div class="flex flex-col items-center md:items-end gap-3 w-full md:w-auto">
<span class="font-title-md text-title-md text-on-surface<%= isCancelled ? "-variant" : "" %>">Rs. <%= String.format("%.2f", order.getTotalAmount()) %></span>
<div class="flex gap-2 w-full">
<button class="flex-1 md:flex-none px-6 py-2 bg-primary text-on-primary rounded-full font-label-sm text-label-sm hover:brightness-110 transition-all active:scale-95"><%= isCancelled ? "Retry Order" : "Reorder" %></button>
<button class="flex-1 md:flex-none px-4 py-2 border border-outline rounded-full font-label-sm text-label-sm hover:bg-surface-variant transition-all">Details</button>
</div>
</div>
</div>
<%
        }
    }
%>
</div>
</section>
</main>
<!-- Footer -->
<footer class="w-full mt-section-gap bg-surface-container-highest dark:bg-surface-container-lowest">
<div class="flex flex-col md:flex-row justify-between items-center px-margin-desktop py-12 w-full max-w-7xl mx-auto">
<div class="mb-6 md:mb-0">
<div class="font-title-md text-title-md text-primary mb-2">Bite Sync</div>
<p class="text-on-surface-variant font-body-md text-body-md">© 2024 Bite Sync. Crafted for flavor.</p>
</div>
<div class="flex flex-wrap justify-center gap-8">
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">About Us</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Contact</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Privacy Policy</a>
<a class="text-on-surface-variant hover:text-sauce-accent transition-colors font-body-md text-body-md" href="#">Terms of Service</a>
</div>
</div>
</footer>
<!-- BottomNavBar (Mobile Only) -->
<nav class="md:hidden fixed bottom-0 w-full z-50 rounded-t-xl bg-surface-container-highest dark:bg-surface-container-low shadow-[0_-4px_6px_-1px_rgba(92,64,51,0.1)] px-4 py-2 pb-safe flex justify-around items-center">
<button class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200" onclick="location.href='UserHome'">
<span class="material-symbols-outlined">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</button>
<button class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</button>
<button class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 active:scale-95 transition-all duration-200" onclick="location.href='OrderHistory'">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</button>
<button class="flex flex-col items-center justify-center text-on-surface-variant active:scale-95 transition-all duration-200">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</button>
</nav>
<script>
        // Interactive micro-effects
        document.querySelectorAll('.hover-lift').forEach(card => {
            card.addEventListener('mouseenter', () => {
                // Potential for haptic-like visual feedback or sound
            });
        });
    </script>
</body></html>
