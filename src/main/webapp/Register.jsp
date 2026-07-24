<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Redirect if already logged in
    if (session.getAttribute("Currentuser") != null) {
        response.sendRedirect("UserHome");
        return;
    }

    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");
    
    // Support URL error parameters from Registerservlet
    String errorParam = request.getParameter("error");
    if ("empty_fields".equals(errorParam)) {
        message = "Please fill in all required fields.";
        messageType = "error";
    } else if ("username_exists".equals(errorParam)) {
        message = "Username is already taken.";
        messageType = "error";
    } else if ("email_exists".equals(errorParam)) {
        message = "Email is already registered.";
        messageType = "error";
    } else if ("registration_failed".equals(errorParam)) {
        message = "Registration failed. Please try again.";
        messageType = "error";
    }

    if (message != null && session.getAttribute("message") != null) {
        session.removeAttribute("message");
        session.removeAttribute("messageType");
    }
%>
<!DOCTYPE html>
<html class="light" lang="en">
<head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Partner with Bite Sync | Restaurant Registration</title>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&amp;family=Be+Vietnam+Pro:wght@400;500;600&amp;display=swap" rel="stylesheet"/>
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
        .form-focus-ring:focus {
            outline: none;
            border-color: #ad0916;
            box-shadow: 0 0 0 3px rgba(173, 9, 22, 0.1);
        }
        .step-transition {
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }
    </style>
</head>
<body class="bg-cream-surface text-on-surface selection:bg-primary-fixed selection:text-on-primary-fixed">
<!-- TopNavBar (The Anchor) -->
<nav class="fixed top-0 w-full z-50 flex justify-between items-center px-6 md:px-16 h-16 bg-surface shadow-sm transition-all" id="main-nav">
<div class="flex items-center gap-2">
<span class="font-display-xl text-display-xl font-extrabold text-primary md:text-[28px] md:leading-tight">Bite Sync</span>
</div>
<div class="hidden md:flex items-center gap-8">
<a class="text-on-surface-variant hover:text-primary transition-colors font-title-md text-[16px]" href="#">How it Works</a>
<a class="text-on-surface-variant hover:text-primary transition-colors font-title-md text-[16px]" href="#">Pricing</a>
<a class="text-primary font-bold border-b-2 border-primary font-title-md text-[16px]" href="Register.jsp">Partner Registration</a>
</div>
<div class="flex items-center gap-4">
<span class="material-symbols-outlined text-on-surface-variant cursor-pointer hover:bg-surface-container-low p-2 rounded-full transition-colors">help_outline</span>
<a href="Login.jsp" class="bg-primary text-on-primary px-6 py-2 rounded-full font-label-sm hover:bg-primary-container transition-all active:scale-95">Login</a>
</div>
</nav>
<main class="pt-32 pb-24 min-h-screen flex items-center justify-center relative overflow-hidden">
<!-- Atmospheric Background Element -->
<div class="absolute top-0 right-0 -translate-y-1/4 translate-x-1/4 w-[600px] h-[600px] bg-primary opacity-[0.03] rounded-full blur-[100px] pointer-events-none"></div>
<div class="absolute bottom-0 left-0 translate-y-1/4 -translate-x-1/4 w-[500px] h-[500px] bg-secondary opacity-[0.04] rounded-full blur-[80px] pointer-events-none"></div>
<div class="container mx-auto px-margin-mobile md:px-margin-desktop grid grid-cols-1 lg:grid-cols-2 gap-16 items-center">
<!-- Left Side: Value Prop -->
<div class="hidden lg:block space-y-8">
<h1 class="font-display-xl text-display-xl text-on-surface max-w-lg">
                    Bring your <span class="text-primary">culinary vision</span> to every doorstep.
                </h1>
<p class="font-body-lg text-body-lg text-on-surface-variant max-w-md">
                    Join the most premium network of artisanal restaurants. We don't just deliver food; we deliver the experience of your kitchen.
                </p>
<div class="space-y-6 pt-4">
<div class="flex items-start gap-4">
<div class="w-12 h-12 rounded-xl bg-surface-container flex items-center justify-center text-primary">
<span class="material-symbols-outlined">trending_up</span>
</div>
<div>
<h3 class="font-title-md text-title-md">Grow Your Revenue</h3>
<p class="font-body-md text-body-md text-on-surface-variant">Access a wider audience of gourmet food lovers in your city.</p>
</div>
</div>
<div class="flex items-start gap-4">
<div class="w-12 h-12 rounded-xl bg-surface-container flex items-center justify-center text-primary">
<span class="material-symbols-outlined">insights</span>
</div>
<div>
<h3 class="font-title-md text-title-md">Smart Analytics</h3>
<p class="font-body-md text-body-md text-on-surface-variant">Real-time data to help you optimize your menu and operations.</p>
</div>
</div>
</div>
<div class="relative mt-12 w-full h-64 rounded-3xl overflow-hidden sauce-shadow">
<div class="w-full h-full bg-cover bg-center" data-alt="A high-end, close-up shot of a professional chef artfully plating a vibrant, modern dish in a warm, amber-lit kitchen. The atmosphere is sophisticated and tactile, emphasizing textures of fresh herbs and glazed ceramic plates. The color palette features deep earth browns, rich primary reds, and organic greens, reflecting a premium artisanal culinary environment." style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuDNgOO8dyulDYKY5Lf6najVX-r8Me9My1fxkbIle90IenKQvmFIqihERviQTLUZjQyUq7VNMAXMZXVZnFL50G7pZamKrKS6Qg-MUmLhMb_suUf0hbhm_tgp5bEBITwlaL83mvg8v6mjSDoEW7_uqprFtmhNps95hjmoj2HIeYahYPXkWs5FtRRLMNE7LAUE9tL5hi1GeiQm4NQy8XXqW3Frf5bmeC4FEOyQiep7to31bvoP2OijcEqtgw')"></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent flex items-end p-8">
<p class="text-white font-label-sm italic">"Bite Sync transformed how we reach our neighborhood foodies." — Chef Marco</p>
</div>
</div>
</div>
<!-- Right Side: The Form -->
<div class="bg-surface-container-lowest p-8 md:p-12 rounded-[32px] sauce-shadow border border-outline-variant/30 relative">
<div class="mb-8">
<h2 class="font-headline-lg text-headline-lg text-on-surface mb-2">Partner with Us</h2>
<p class="font-body-md text-body-md text-on-surface-variant">Tell us about your restaurant to start your journey.</p>
</div>

<% if (message != null) { %>
    <div class="p-4 mb-4 text-sm rounded-lg <%= "error".equals(messageType) ? "bg-red-50 text-red-800" : "bg-green-50 text-green-800" %>" role="alert">
        <span class="font-medium"><%= message %></span>
    </div>
<% } %>

<form class="space-y-6" id="registration-form" action="Registerservlet" method="POST">
<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant ml-1">First Name</label>
<div class="relative">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-on-surface-variant text-[20px]">person</span>
<input class="w-full pl-12 pr-4 py-3 bg-surface-bright border border-outline-variant rounded-xl font-body-md form-focus-ring transition-all" name="firstname" placeholder="Julianne" required="" type="text"/>
</div>
</div>
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant ml-1">Last Name</label>
<div class="relative">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-on-surface-variant text-[20px]">person</span>
<input class="w-full pl-12 pr-4 py-3 bg-surface-bright border border-outline-variant rounded-xl font-body-md form-focus-ring transition-all" name="lastname" placeholder="Smith" required="" type="text"/>
</div>
</div>
</div>

<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant ml-1">Username</label>
<div class="relative">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-on-surface-variant text-[20px]">account_circle</span>
<input class="w-full pl-12 pr-4 py-3 bg-surface-bright border border-outline-variant rounded-xl font-body-md form-focus-ring transition-all" name="username" placeholder="julianne.s" required="" type="text"/>
</div>
</div>
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant ml-1">Phone Number</label>
<div class="relative">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-outline">phone</span>
<input class="w-full pl-12 pr-4 py-3 bg-surface-bright border border-outline-variant rounded-xl font-body-md form-focus-ring transition-all" name="phoneno" placeholder="e.g. 9876543210" required="" type="tel" pattern="\d{10}" minlength="10" maxlength="10" title="Please enter exactly 10 digits without spaces or country codes" oninput="this.value = this.value.replace(/[^0-9]/g, '');"/>
</div>
</div>
</div>

<div class="grid grid-cols-1 md:grid-cols-2 gap-6">
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant ml-1">Contact Email</label>
<div class="relative">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-on-surface-variant text-[20px]">mail</span>
<input class="w-full pl-12 pr-4 py-3 bg-surface-bright border border-outline-variant rounded-xl font-body-md form-focus-ring transition-all" name="email" placeholder="hello@restaurant.com" required="" type="email"/>
</div>
</div>
<div class="space-y-2">
<label class="font-label-sm text-label-sm text-on-surface-variant ml-1">Password</label>
<div class="relative">
<span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-on-surface-variant text-[20px]">lock</span>
<input class="w-full pl-12 pr-4 py-3 bg-surface-bright border border-outline-variant rounded-xl font-body-md form-focus-ring transition-all" name="password" placeholder="••••••••" required="" type="password"/>
</div>
</div>
</div>

<!-- Hidden inputs required by servlet -->
<input type="hidden" name="role" value="RESTAURANT_OWNER">
<input type="hidden" name="otpchannel" value="EMAIL">

<div class="pt-4">
<button class="w-full bg-primary text-on-primary py-4 rounded-full font-title-md text-title-md hover:bg-primary-container hover:shadow-lg active:scale-[0.98] transition-all flex items-center justify-center gap-2 group" type="submit">
                            Start Your Journey
                            <span class="material-symbols-outlined group-hover:translate-x-1 transition-transform">arrow_forward</span>
</button>
</div>
<p class="text-center font-label-sm text-[12px] text-on-surface-variant px-4">
                        By clicking "Start Your Journey", you agree to our <a class="text-primary underline" href="#">Terms of Service</a> and <a class="text-primary underline" href="#">Privacy Policy</a>.
                    </p>
</form>
</div>
</div>
</main>
<!-- Trust Badges Section -->
<section class="bg-surface py-16 border-t border-outline-variant/20">
<div class="container mx-auto px-margin-mobile md:px-margin-desktop">
<p class="text-center font-label-sm text-on-surface-variant uppercase tracking-widest mb-10">Trusted by the finest kitchens</p>
<div class="flex flex-wrap justify-center items-center gap-12 opacity-40 grayscale hover:grayscale-0 transition-all duration-700">
<div class="flex items-center gap-2 font-display-xl text-[24px] font-bold text-earth-brown">LUXE DINING</div>
<div class="flex items-center gap-2 font-display-xl text-[24px] font-bold text-earth-brown">BISTRO PRO</div>
<div class="flex items-center gap-2 font-display-xl text-[24px] font-bold text-earth-brown">URBAN EATS</div>
<div class="flex items-center gap-2 font-display-xl text-[24px] font-bold text-earth-brown">ROOTS &amp; CO</div>
<div class="flex items-center gap-2 font-display-xl text-[24px] font-bold text-earth-brown">THE PANTRY</div>
</div>
</div>
</section>
<!-- Simple Footer -->
<footer class="bg-inverse-surface text-on-primary-container py-12 px-margin-mobile md:px-margin-desktop">
<div class="container mx-auto flex flex-col md:flex-row justify-between items-center gap-8">
<div class="flex flex-col items-center md:items-start gap-2">
<span class="font-display-xl text-[24px] font-extrabold text-white">Bite Sync</span>
<p class="font-body-md text-[14px] text-outline-variant">© 2024 Bite Sync Partner Network. All rights reserved.</p>
</div>
<div class="flex gap-8 font-label-sm">
<a class="hover:text-primary-fixed-dim transition-colors" href="#">Privacy</a>
<a class="hover:text-primary-fixed-dim transition-colors" href="#">Legal</a>
<a class="hover:text-primary-fixed-dim transition-colors" href="#">Support</a>
<a class="hover:text-primary-fixed-dim transition-colors" href="#">Contact</a>
</div>
</div>
</footer>
<script>
        // Form Submission Interaction
        const form = document.getElementById('registration-form');

        form.addEventListener('submit', (e) => {
            // Add a "loading" state to button just before it actually submits
            const btn = form.querySelector('button[type="submit"]');
            const originalContent = btn.innerHTML;
            // Don't disable the button or preventDefault, otherwise the form won't actually POST to Java!
            btn.innerHTML = `<span class="animate-spin material-symbols-outlined">sync</span> Processing...`;
        });

        // Sticky Navbar Effect
        window.addEventListener('scroll', () => {
            const nav = document.getElementById('main-nav');
            if (window.scrollY > 20) {
                nav.classList.add('h-14', 'bg-surface/90', 'backdrop-blur-md');
                nav.classList.remove('h-16', 'bg-surface');
            } else {
                nav.classList.add('h-16', 'bg-surface');
                nav.classList.remove('h-14', 'bg-surface/90', 'backdrop-blur-md');
            }
        });

        // Micro-interaction for inputs
        const inputs = document.querySelectorAll('input, select');
        inputs.forEach(input => {
            input.addEventListener('focus', () => {
                input.parentElement.querySelector('.material-symbols-outlined').style.color = '#ad0916';
            });
            input.addEventListener('blur', () => {
                input.parentElement.querySelector('.material-symbols-outlined').style.color = '';
            });
        });
    </script>
</body>
</html>
