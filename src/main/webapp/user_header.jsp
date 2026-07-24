<%@ page import="com.project.Entities.User" %>
<%@ page import="com.project.Entities.Address" %>
<%@ page import="com.project.dao.AddressDao" %>
<%@ page import="java.util.List" %>
<%
    User sessionUser = (User) session.getAttribute("Currentuser");
    List<Address> userAddresses = null;
    if (sessionUser != null) {
        AddressDao aDao = new AddressDao();
        userAddresses = aDao.getAddressesByUser(sessionUser);
    }
%>
<style>
    .header-nav { display: flex; align-items: center; justify-content: space-between; padding: 20px 40px; background: #fff; box-shadow: 0 2px 10px rgba(0,0,0,0.05); position: sticky; top: 0; z-index: 100; }
    .header-logo { font-size: 24px; font-weight: 800; color: #e74c3c; text-decoration: none; }
    .header-search { display: flex; align-items: center; background: #f1f5f9; padding: 10px 20px; border-radius: 50px; width: 400px; }
    .header-search input { border: none; background: transparent; width: 100%; outline: none; font-size: 15px; margin-left: 10px; }
    .header-actions { display: flex; align-items: center; gap: 20px; }
    .header-icon { width: 45px; height: 45px; border-radius: 50%; background: #f8fafc; display: flex; align-items: center; justify-content: center; cursor: pointer; color: #475569; transition: 0.3s; }
    .header-icon:hover { background: #e2e8f0; color: #e74c3c; }
    
    /* Profile Slide Panel */
    .profile-panel { position: fixed; top: 0; right: -400px; width: 400px; height: 100vh; background: #fff; box-shadow: -5px 0 25px rgba(0,0,0,0.1); z-index: 1000; transition: right 0.3s ease; padding: 30px; display: flex; flex-direction: column; }
    .profile-panel.active { right: 0; }
    .panel-close { align-self: flex-end; cursor: pointer; font-size: 24px; color: #64748b; }
    .panel-user-info { text-align: center; margin-top: 20px; margin-bottom: 30px; }
    .panel-avatar { width: 80px; height: 80px; border-radius: 50%; background: linear-gradient(135deg, #e74c3c, #f39c12); color: #fff; display: flex; align-items: center; justify-content: center; font-size: 32px; font-weight: 700; margin: 0 auto 15px; }
    .panel-username { font-size: 20px; font-weight: 700; color: #1e293b; }
    .panel-email { font-size: 14px; color: #64748b; }
    
    .panel-section { margin-bottom: 25px; }
    .panel-section-title { font-size: 14px; font-weight: 700; color: #94a3b8; text-transform: uppercase; margin-bottom: 15px; letter-spacing: 1px; }
    .address-card { border: 1px solid #e2e8f0; padding: 15px; border-radius: 12px; margin-bottom: 10px; }
    .address-line { font-size: 14px; color: #334155; margin-bottom: 5px; }
    .add-address-btn { display: block; text-align: center; padding: 12px; border: 1px dashed #cbd5e1; border-radius: 12px; color: #3b82f6; text-decoration: none; font-weight: 600; transition: 0.3s; }
    .add-address-btn:hover { background: #eff6ff; }
    
    .logout-btn-nav { margin-top: auto; display: block; width: 100%; text-align: center; padding: 15px; background: #fee2e2; color: #ef4444; border-radius: 12px; text-decoration: none; font-weight: 700; transition: 0.3s; }
    .logout-btn-nav:hover { background: #fecaca; }
    .overlay { position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.4); z-index: 999; display: none; }
    .overlay.active { display: block; }
</style>

<div class="header-nav">
    <a href="UserHome" class="header-logo">Bitesync</a>
    
    <div class="header-search">
        <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" style="color:#94a3b8"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path></svg>
        <form action="UserHome" method="GET" style="width: 100%;">
            <input type="text" name="search" placeholder="Search for restaurants...">
        </form>
    </div>
    
    <div class="header-actions">
        <a href="dine_in.jsp" style="text-decoration: none; color: #1e293b; font-weight: 600; margin-right: 15px;">Dine-in</a>
        <a href="checkout.jsp" class="header-icon" title="Cart">
            <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z"></path></svg>
        </a>
        <div class="header-icon" onclick="toggleProfile()" title="Profile">
            <svg width="22" height="22" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path></svg>
        </div>
    </div>
</div>

<div class="overlay" id="profileOverlay" onclick="toggleProfile()"></div>

<div class="profile-panel" id="profilePanel">
    <div class="panel-close" onclick="toggleProfile()">✕</div>
    
    <% if(sessionUser != null) { %>
    <div class="panel-user-info">
        <div class="panel-avatar">
            <%= sessionUser.getUsername().substring(0, 1).toUpperCase() %>
        </div>
        <div class="panel-username"><%= sessionUser.getUsername() %></div>
        <div class="panel-email"><%= sessionUser.getEmailId() %></div>
    </div>
    
    <div class="panel-section">
        <div class="panel-section-title">Saved Addresses</div>
        <% if (userAddresses != null && !userAddresses.isEmpty()) { 
            for (Address addr : userAddresses) { %>
            <div class="address-card">
                <div class="address-line"><strong><%= addr.getFlatNo() %>, <%= addr.getBuildingName() %></strong></div>
                <div class="address-line"><%= addr.getAddressLine() %></div>
                <div class="address-line">Pincode: <%= addr.getPincode() %></div>
            </div>
        <%  } 
        } else { %>
            <div style="font-size: 13px; color: #94a3b8; margin-bottom: 10px; text-align: center;">No addresses saved yet.</div>
        <% } %>
        
        <a href="address_form.jsp" class="add-address-btn">+ Add New Address</a>
    </div>
    
    <form action="Logoutservlet" method="POST" style="margin-top:auto;">
        <button type="submit" class="logout-btn-nav" style="border:none; cursor:pointer; font-family:inherit;">Logout</button>
    </form>
    <% } %>
</div>

<script>
    function toggleProfile() {
        document.getElementById('profilePanel').classList.toggle('active');
        document.getElementById('profileOverlay').classList.toggle('active');
    }
</script>
