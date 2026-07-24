package com.project.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.hibernate.Session;

import com.project.Entities.Cartitem;
import com.project.Entities.CustomerOrder;
import com.project.Entities.OrderItem;
import com.project.Entities.Restaurant;
import com.project.Entities.RestaurantTable;
import com.project.Entities.User;
import com.project.dao.Orderdao;
import com.project.util.HibernateUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
 
@WebServlet("/Orderservlet")
public class Orderservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
 
	private Orderdao Orderdaoinstance = new Orderdao();
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		
		if (session == null || session.getAttribute("Currentuser") == null) {
			response.sendRedirect("login.jsp");
			return;
		}
		
		User Loggedinuser = (User) session.getAttribute("Currentuser");
		
		if (!"CUSTOMER".equalsIgnoreCase(Loggedinuser.getRole())) {
			response.sendRedirect("dashboard.jsp?error=unauthorized_role");
			return;
		}
		
		List<Cartitem> Cartlist = (List<Cartitem>) session.getAttribute("Cart");
		
		if (Cartlist == null || Cartlist.isEmpty()) {
			response.sendRedirect("view_menu.jsp?error=empty_cart");
			return;
		}
		
		try {
			double Subtotal = 0.0;
			Restaurant Selectedrestaurant = null;
			
			for (Cartitem Item : Cartlist) {
				if (Item.getMenuitem() != null) {
					Subtotal += (Item.getMenuitem().getPrice() * Item.getQuantity());
					
					if (Selectedrestaurant == null) {
						Selectedrestaurant = Item.getMenuitem().getRestaurant();
					}
				}
			}
			
			double Tax = Subtotal * 0.05;
			double Grandtotal = Subtotal + Tax;
			
			String Ordertype = request.getParameter("ordertype");
			if (Ordertype == null || Ordertype.trim().isEmpty()) {
				Ordertype = "DELIVERY";
			}
			
			String Paymentmode = request.getParameter("paymentmode");
			if (Paymentmode == null || Paymentmode.trim().isEmpty()) {
				Paymentmode = "COD";
			}
			
			CustomerOrder Neworder = new CustomerOrder();
			Neworder.setCustomer(Loggedinuser);
			Neworder.setRestaurant(Selectedrestaurant);
			Neworder.setOrderType(Ordertype);
			Neworder.setTotalAmount(Grandtotal);
			Neworder.setStatus("PLACED");
			Neworder.setPaymentMode(Paymentmode);
			Neworder.setPaymentStatus("UNPAID");

			
			String Tableidparam = request.getParameter("tableid");
			if (Tableidparam != null && !Tableidparam.trim().isEmpty()) {
				int Tableid = Integer.parseInt(Tableidparam);
				
				try (Session hibernatesession = HibernateUtil.getSessionFactory().openSession()) {
					RestaurantTable Targettable = hibernatesession.get(RestaurantTable.class, Tableid);
					if (Targettable != null) {
						Neworder.setRestaurantTable(Targettable);
					}
				}
			}
			
			List<OrderItem> Orderitemslist = new ArrayList<OrderItem>();
			
			for (Cartitem Clientitem : Cartlist) {
				OrderItem Childitem = new OrderItem();
				Childitem.setMenuItem(Clientitem.getMenuitem());
				Childitem.setQuantity(Clientitem.getQuantity());
				Childitem.setOrder(Neworder);
				
				Orderitemslist.add(Childitem);
			}
			
			boolean Isorderprocessed = Orderdaoinstance.placeOrder(Neworder, Orderitemslist);
			
			if (Isorderprocessed) {
				session.removeAttribute("Cart");
				response.sendRedirect("order_success.jsp?status=confirmed");
			} else {
				response.sendRedirect("checkout.jsp?error=transaction_failed");
			}
		
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("checkout.jsp?error=checkout_processing_error");
		}
	}

}