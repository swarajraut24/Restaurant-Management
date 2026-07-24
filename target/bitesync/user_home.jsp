<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.project.Entities.Restaurant" %>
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

    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
    String searchQuery = request.getParameter("search");
    if (searchQuery == null) {
        searchQuery = "";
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
<title>Bite Sync | Experience the Art of Flavor</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@600;700;800&amp;family=Be+Vietnam+Pro:wght@400;600&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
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
        }
        .sauce-shadow {
            box-shadow: 0 10px 30px -10px rgba(92, 64, 51, 0.15);
        }
        .bento-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 20px 40px -15px rgba(173, 9, 22, 0.1);
        }
        .no-scrollbar::-webkit-scrollbar {
            display: none;
        }
        .no-scrollbar {
            -ms-overflow-style: none;
            scrollbar-width: none;
        }
    </style>
</head>
<body class="bg-background text-on-surface font-body-md antialiased">
<!-- TopAppBar -->
<header class="fixed top-0 w-full z-50 shadow-sm bg-surface">
<div class="flex justify-between items-center px-gutter w-full h-16 md:h-20 max-w-screen-2xl mx-auto">
<div class="flex items-center gap-8">
<a class="font-headline-lg text-headline-lg font-bold text-primary" href="UserHome">Bite Sync</a>
<nav class="hidden md:flex gap-6">
<a class="font-title-md text-primary border-b-2 border-primary transition-colors" href="UserHome">Home</a>
<a class="font-title-md text-on-surface-variant hover:text-primary transition-colors" href="#">Menu</a>
<a class="font-title-md text-on-surface-variant hover:text-primary transition-colors" href="OrderHistory">Orders</a>
<a class="font-title-md text-on-surface-variant hover:text-primary transition-colors" href="profile.jsp">Profile</a>
</nav>
</div>
<div class="flex items-center gap-4">
<form action="UserHome" method="GET" class="hidden lg:flex items-center bg-surface-container-low rounded-full px-4 py-2 border border-outline-variant w-80">
<span class="material-symbols-outlined text-on-surface-variant mr-2">search</span>
<input name="search" value="<%= searchQuery %>" class="bg-transparent border-none focus:ring-0 text-body-md w-full placeholder-on-surface-variant/60 outline-none" placeholder="Search for your cravings..." type="text"/>
</form>
<a href="checkout.jsp" class="p-2 text-on-surface-variant hover:bg-surface-variant rounded-full transition-colors relative block">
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
<main class="pt-20 md:pt-28 pb-24 md:pb-12 max-w-screen-2xl mx-auto px-gutter overflow-x-hidden">
<!-- Hero Section -->
<section class="relative rounded-3xl overflow-hidden mb-section-gap">
<div class="absolute inset-0 z-0">
<div class="absolute inset-0 bg-gradient-to-r from-background via-background/80 to-transparent"></div>
</div>
<div class="relative z-10 px-8 py-16 md:py-24 max-w-2xl">
<span class="inline-block py-1 px-3 bg-secondary-container text-on-secondary-container rounded-full text-label-sm mb-4">
                    AUTHENTIC &amp; ARTISANAL
                </span>
<h1 class="font-display-xl text-display-xl text-on-surface mb-6 leading-tight">
                    Where Every <span class="text-primary italic">Flavor</span> Tells a Story.
                </h1>
<p class="font-body-lg text-body-lg text-on-surface-variant mb-8 max-w-lg">
                    Experience tactile modernism in dining. From sizzling burgers to artisanal coffee, we serve curated culinary experiences right to your door.
                </p>
<!-- Search for Mobile -->
<div class="flex flex-col md:flex-row gap-4 lg:hidden">
<form action="UserHome" method="GET" class="flex flex-1 items-center bg-white rounded-2xl p-1 shadow-lg sauce-shadow">
<div class="flex flex-1 items-center px-4">
<span class="material-symbols-outlined text-outline">search</span>
<input name="search" value="<%= searchQuery %>" class="w-full border-none focus:ring-0 text-body-md py-3 placeholder-outline-variant outline-none" placeholder="Search restaurants..." type="text"/>
</div>
<button type="submit" class="bg-primary text-on-primary px-8 py-3 rounded-xl font-bold hover:bg-primary-container transition-all flex items-center gap-2">
                            Explore <span class="material-symbols-outlined text-[18px]">arrow_forward</span>
</button>
</form>
</div>
</div>
</section>
<!-- Category Bento Grid -->
<section class="mb-section-gap">
<div class="flex justify-between items-end mb-8">
<div>
<h2 class="font-headline-lg text-headline-lg text-on-surface">Crave by Category</h2>
<p class="text-on-surface-variant font-body-md">Hand-picked selections for your mood</p>
</div>
<button class="text-primary font-bold flex items-center gap-1 hover:underline">
                    View all <span class="material-symbols-outlined text-[18px]">chevron_right</span>
</button>
</div>
<div class="grid grid-cols-2 md:grid-cols-4 gap-4 md:gap-6 h-auto md:h-[500px]">
<!-- Pizza - Feature -->
<a href="CategoryMenu?category=pizza" class="col-span-2 row-span-2 group relative overflow-hidden rounded-3xl sauce-shadow bento-card transition-all duration-300 block">
<img alt="Pizza" class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBuTJI15-qaKOKALjqxQ4UCL8bhk81MaXZVTgdPeNmtYY8J-QDpjd1LnE7eX2bkkeYUhfjPvbbXv0hLkuZYS_0q57JkwLHyRaO4sBTQLLW-ClVJbkHdyaCkss-9AN43kgUL78HgQlX73xSJDV7u3XvTwwXYLNJD1zeuMGdQVnv7r3OYFOyZIxk5R1272V4TcwaK15KgSq5CtRbceRgpu18Bthp13B1uiPmpTr_47_R85W5TOmwGHQ42YjzIOM6FcWg7Snw"/>
<div class="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent"></div>
<div class="absolute bottom-0 p-6">
<h3 class="font-headline-lg text-white mb-2">Artisanal Pizza</h3>
<p class="text-white/80 font-body-md mb-4">Wood-fired perfection with fresh mozzarella.</p>
<span class="bg-white/20 backdrop-blur-md text-white px-4 py-2 rounded-full text-label-sm">45+ Varieties</span>
</div>
</a>
<!-- Burger -->
<a href="CategoryMenu?category=burger" class="group relative overflow-hidden rounded-3xl sauce-shadow bento-card transition-all duration-300 block">
<img alt="Burgers" class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="https://lh3.googleusercontent.com/aida-public/AB6AXuCVn3LMuSa0rcicfOW5AaOo2lDOvXA3C0KQi_GlrKRIDFCCoMDzKKBtemFN1KcKEAR6UIxIW42gXkZFaWmxSSk6GUMfR911iHMVQFtciMDpHdR0AU0d3KqqLWVvpkPxCGIYOW3O1RAx0CzWSEkn3gQtaOThSnuky7jSSQPZQleT9dPlDPz5vqR7Pl0ECt-JXxTocIsymE0SfYRrvUe5omoJvhsSM_1cjIllvfi6F6SLjYM37CrvB79eqij0ECRe1cFsyMw"/>
<div class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent"></div>
<h4 class="absolute bottom-4 left-6 font-title-md text-white">Burgers</h4>
</a>
<!-- Coffee -->
<a href="CategoryMenu?category=coffee" class="group relative overflow-hidden rounded-3xl sauce-shadow bento-card transition-all duration-300 block">
<img alt="Coffee" class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="https://lh3.googleusercontent.com/aida-public/AB6AXuC7GVVGh0IZ9DJXBtWRCFChI15Pdp5zHk5PgSa_SPdAN7YxErvvnn26OocJJuD5kly6hLBqN5M9YqSX1DAz3Zv7SWIZvKSfXKuRTA8_NmvJg_nMN4ousnEIy4o8uQkQJyuHP1VIjMgawMlb9xdA__2GZhhcHZioEWRfwLv2S3CwhMuxZDuuJYK4SE3XWonI4CmofBFuvDNOGgSYxqgrRemaAh8HsQSsnEk5NsMcbwSle3TTHRU51xsTuBZyMKovm0XgMHE"/>
<div class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent"></div>
<h4 class="absolute bottom-4 left-6 font-title-md text-white">Coffee</h4>
</a>
<!-- Pasta -->
<a href="CategoryMenu?category=pasta" class="group relative overflow-hidden rounded-3xl sauce-shadow bento-card transition-all duration-300 block">
<img alt="Pasta" class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="https://lh3.googleusercontent.com/aida-public/AB6AXuC1BRnA3ZT7BUfJ04k2G8yFeW7CR5a8OtvvBBm28fERmUSDYy5rt2srqzqjEXxcR0a5iyO3pNVH9S22JFf1mB33Ms15fKrind1uNt6nM4kSmF8u82RIzUdobH7BfuxPh1ECWJK-gxAnuqzFYCovZswWFy_tJv3b3_ExT8UbcWArqeYt4hUtXzzCShivRYhAZYM1n6jmagOxuPunUl_ksht2vzaS4mcAP_KBiVr2ipaT88HvMaISik-xCtt5zO-ctSgBEdQ"/>
<div class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent"></div>
<h4 class="absolute bottom-4 left-6 font-title-md text-white">Pasta</h4>
</a>
<!-- Biryani -->
<a href="CategoryMenu?category=biryani" class="group relative overflow-hidden rounded-3xl sauce-shadow bento-card transition-all duration-300 block">
<img alt="Biryani" class="absolute inset-0 w-full h-full object-cover transition-transform duration-500 group-hover:scale-110" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBBkuD4by1AKyUT1MSrbIIrphldFLwC38-xlz8SQfcw4c__Mr51SH1UGDScL-JEVdfUDNIyTFlv-ujJgmLp9KmIpAgqbFIMlqXB816ah3b-6qDu7tK6vBRBTrKfox07UW3t7hpYRlS66QjdjptlVzwHEUKERoavfka5rSef5BUSeBYe_n41gHLSt8APDeBM_-lpsdlUBVX5PswcXGHq-tB10N_3XboT9gWpFR1BtvaoN8TlUjO1sXXwVJ3bDMJ6Lco8KqI"/>
<div class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent"></div>
<h4 class="absolute bottom-4 left-6 font-title-md text-white">Biryani</h4>
</a>
</div>
<!-- More Categories Horizontal Scroll -->
<div class="flex gap-4 mt-8 overflow-x-auto no-scrollbar pb-4">
<a href="CategoryMenu?category=dosa" class="flex-none w-48 group cursor-pointer block">
<div class="aspect-square rounded-2xl overflow-hidden mb-3 border border-outline-variant shadow-sm transition-transform group-hover:scale-95">
<img alt="Dosa" class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuDmsuIDFgA8vX7-omVojZsp8DvZvZcAdqxyR22hMLuh9bVM-HNta86L0IdZHPcWc8QgbTcl_hsPTOdNyjzGQhYlZdNJ6JQU9uBEUaVpaJnT8SO7YVNBlnozQumkiVTgbZqH_huw2lUk3DzFml29JR-iPo8Cb8TbocK40L_mZuTapGYG5KQDjQsMUHQsP4s6aCyO2CR4qV17LEl2MZ0j3Nr_BfaDOE3sLVJDX68dUzQpvOwjDhvd3rFttZ1UDAV-P-60VN0"/>
</div>
<p class="font-title-md text-center">Dosa</p>
</a>
<a href="CategoryMenu?category=ice+cream" class="flex-none w-48 group cursor-pointer block">
<div class="aspect-square rounded-2xl overflow-hidden mb-3 border border-outline-variant shadow-sm transition-transform group-hover:scale-95">
<img alt="Ice Cream" class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBSTM9xbpXvKZ7mw33vk5jw_ByqanPo56X-Ri32o999FWR6euOXlU8Vc-TOwSfI3FAcpEM8WobqbmbJv14h9vjhJanDGiz3q5U31ZSoRMRmSiycJqahVNjKfyTorAQqyavJrA-xhxXz5FQGOP3pLcgM4HDHcFn6HdgVmqUQy4Jxa6o1z-aaN3tayAuhnSvQqXO32-b0fFmjqEE7_KoPCaxP_hKL1GPYvtcOCW9FHAvSx2dEDJo797zZk4wZy_wWuGSuPgg"/>
</div>
<p class="font-title-md text-center">Ice Cream</p>
</a>
<a href="CategoryMenu?category=sandwich" class="flex-none w-48 group cursor-pointer block">
<div class="aspect-square rounded-2xl overflow-hidden mb-3 border border-outline-variant shadow-sm transition-transform group-hover:scale-95">
<img alt="Sandwiches" class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuCZzNucCPzYZHsvYDwj_TvLTAQ4qInu6appeb8Ie8Uzj6PNNFIAW88YUZpTc2b-migKS0-lPYlfo68igi0bG0gU6PvbngfT9-e3h0SD4AxX2nPvvZv684sB2B_5FoYRJxsFCSb7seG8_5ChQfmzhlhmdbOsDHVfZZKFktjqoIdLYyJz4xUwDd_GfwL2Af3kWXiMvB1KwWPVMNLSKFliNycCJZSJhD8kPEuib4vxBxeOXVP9p7Zzv3rpCKUNs6jFYwT-DhY"/>
</div>
<p class="font-title-md text-center">Sandwiches</p>
</a>
</div>
</section>
<!-- Featured Restaurants -->
<section class="mb-section-gap" id="restaurants-section">
<div class="flex flex-col md:flex-row justify-between items-start md:items-center mb-8 gap-4">
<div>
<% if (searchQuery != null && !searchQuery.isEmpty()) { %>
    <h2 class="font-headline-lg text-headline-lg text-on-surface">Search Results</h2>
    <p class="text-on-surface-variant font-body-md">Found results for "<%= searchQuery %>"</p>
<% } else { %>
    <h2 class="font-headline-lg text-headline-lg text-on-surface">Featured Destinations</h2>
    <p class="text-on-surface-variant font-body-md">The highest rated kitchens in your vicinity</p>
<% } %>
</div>
<div class="flex gap-2">
<button class="bg-surface-container px-4 py-2 rounded-full border border-outline-variant text-label-sm font-bold flex items-center gap-1 hover:bg-surface-variant transition-colors">
<span class="material-symbols-outlined text-[18px]">tune</span> Filter
                    </button>
<button class="bg-surface-container px-4 py-2 rounded-full border border-outline-variant text-label-sm font-bold flex items-center gap-1 hover:bg-surface-variant transition-colors">
<span class="material-symbols-outlined text-[18px]">star</span> Top Rated
                    </button>
</div>
</div>
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
<%
    if (restaurants != null && !restaurants.isEmpty()) {
        for (Restaurant restaurant : restaurants) {
            String imgUrl = (restaurant.getImageName() != null && !restaurant.getImageName().isEmpty()) 
                            ? "images/restaurants/" + restaurant.getImageName() 
                            : "images/default_restaurant.jpg";
%>
<!-- Restaurant Card -->
<a href="RestaurantMenu?id=<%= restaurant.getRestaurantId() %>" class="bg-white rounded-[32px] overflow-hidden border border-outline-variant/30 sauce-shadow hover:shadow-xl transition-all group block">
<div class="relative h-56">
<img class="w-full h-full object-cover" src="<%= imgUrl %>" onerror="this.src='images/default_restaurant.jpg'"/>
<div class="absolute top-4 right-4 bg-white/90 backdrop-blur-md px-3 py-1 rounded-full flex items-center gap-1 shadow-sm">
<span class="material-symbols-outlined text-secondary text-[16px]" style="font-variation-settings: 'FILL' 1;">star</span>
<span class="font-bold text-label-sm"><%= restaurant.getRating() %></span>
</div>
<div class="absolute bottom-4 left-4 flex gap-2">
<% if (restaurant.isPureVeg()) { %>
<span class="bg-basil-green text-white px-3 py-1 rounded-lg text-[12px] font-bold">Pure Veg</span>
<% } %>
<span class="bg-primary text-white px-3 py-1 rounded-lg text-[12px] font-bold"><%= restaurant.getCuisine() != null ? restaurant.getCuisine() : "Featured" %></span>
</div>
</div>
<div class="p-6">
<div class="flex justify-between items-start mb-2">
<h3 class="font-headline-lg-mobile text-on-surface group-hover:text-primary transition-colors"><%= restaurant.getName() %></h3>
<span class="text-on-surface-variant text-label-sm">Min: Rs. <%= String.format("%.0f", restaurant.getMinimumOrderAmount()) %></span>
</div>
<p class="text-on-surface-variant font-body-md mb-4 truncate"><%= restaurant.getDescription() != null ? restaurant.getDescription() : "Delicious food at your doorstep" %></p>
<div class="flex items-center gap-6 border-t border-outline-variant pt-4">
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-outline text-[20px]">schedule</span>
<span class="font-bold text-label-sm"><%= restaurant.getOpeningTime() %> - <%= restaurant.getClosingTime() %></span>
</div>
<div class="flex items-center gap-2">
<span class="material-symbols-outlined text-outline text-[20px]">two_pager</span>
<span class="font-bold text-label-sm">Delivery: Rs. <%= String.format("%.2f", restaurant.getDeliveryCharge()) %></span>
</div>
</div>
</div>
</a>
<%
        }
    } else {
%>
    <div class="col-span-full text-center py-12 text-on-surface-variant font-body-md border border-outline-variant rounded-xl border-dashed">
        No restaurants found matching your criteria. Try another search.
    </div>
<%
    }
%>
</div>
</section>
<!-- Newsletter / App Promo Section -->
<section class="bg-primary-container rounded-[40px] p-8 md:p-16 flex flex-col md:flex-row items-center gap-12 overflow-hidden relative mb-12">
<div class="absolute -right-20 -bottom-20 opacity-10 rotate-12">
<span class="material-symbols-outlined text-[300px] text-white">restaurant</span>
</div>
<div class="flex-1 z-10">
<h2 class="font-display-xl text-white mb-6">Hungry for Perks?</h2>
<p class="text-on-primary-container font-body-lg mb-8 max-w-md">Join our premium dining club. Get early access to seasonal menus and exclusive 0-fee delivery on all artisanal orders.</p>
<div class="flex flex-col sm:flex-row gap-4 max-w-lg">
<input class="flex-1 rounded-2xl border-none focus:ring-0 py-4 px-6 text-body-md shadow-lg outline-none" placeholder="Enter your email" type="email"/>
<button class="bg-on-primary-container text-primary font-bold px-8 py-4 rounded-2xl hover:bg-white transition-all whitespace-nowrap">
                        Join the Table
                    </button>
</div>
</div>
<div class="flex-1 flex justify-center z-10">
<div class="relative w-64 md:w-80 h-[500px] bg-charcoal-text rounded-[3rem] border-[8px] border-on-surface/10 overflow-hidden shadow-2xl rotate-3 hover:rotate-0 transition-transform duration-500">
<img class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuCuUTXw_KtET8A-3inevZrjILV9og0auUIBlco00cDqF6vXmIN9zfQkDnNhqfv2g2eokmtYbmvlgsc8z3Ep0B4j9_g7A3wWKm786zkEHr3bT89eQc1Ha-0DUuq6FKahquf8RLB8ID-IhWOuGHY0pkT2E2mKVfI3kO6F29RKq5GhBB3SRlsYuxRduH6Z3G_eL_V1ZE6WTieQOQwEByoiC4NXVpPjIrVHWEc9XDWodqeAa_U9EXOGrgcVRg"/>
</div>
</div>
</section>
</main>
<!-- BottomNavBar (Mobile Only) -->
<nav class="fixed bottom-0 left-0 w-full flex justify-around items-center px-4 py-2 pb-safe md:hidden bg-surface-container-low dark:bg-inverse-surface shadow-[0_-4px_12px_rgba(92,64,51,0.08)] z-50 rounded-t-xl">
<a class="flex flex-col items-center justify-center bg-primary-container text-on-primary-container rounded-full px-4 py-1 scale-95 transition-transform duration-150" href="UserHome">
<span class="material-symbols-outlined" style="font-variation-settings: 'FILL' 1;">home</span>
<span class="font-label-sm text-label-sm">Home</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="#">
<span class="material-symbols-outlined">restaurant_menu</span>
<span class="font-label-sm text-label-sm">Menu</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="OrderHistory">
<span class="material-symbols-outlined">receipt_long</span>
<span class="font-label-sm text-label-sm">Orders</span>
</a>
<a class="flex flex-col items-center justify-center text-on-surface-variant" href="#">
<span class="material-symbols-outlined">person</span>
<span class="font-label-sm text-label-sm">Profile</span>
</a>
</nav>
<!-- Floating Action Button -->
<button class="hidden md:flex fixed bottom-8 right-8 bg-primary text-on-primary p-5 rounded-3xl shadow-2xl hover:scale-105 active:scale-95 transition-all z-40 group items-center gap-3">
<span class="material-symbols-outlined text-[28px]" style="font-variation-settings: 'FILL' 1;">fastfood</span>
<span class="max-w-0 overflow-hidden group-hover:max-w-xs transition-all duration-300 font-bold whitespace-nowrap">View Cart</span>
</button>
<script>
        // Micro-interactions and subtle scroll effects
        window.addEventListener('scroll', () => {
            const header = document.querySelector('header');
            if (window.scrollY > 50) {
                header.classList.add('shadow-md');
                header.classList.remove('shadow-sm');
            } else {
                header.classList.remove('shadow-md');
                header.classList.add('shadow-sm');
            }
        });
    </script>
</body></html>
