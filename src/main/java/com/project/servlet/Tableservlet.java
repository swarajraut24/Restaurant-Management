package com.project.servlet;

import java.io.IOException;
import java.util.List;

import com.project.Entities.Cartitem;
import com.project.Entities.RestaurantTable;
import com.project.dao.Tabledao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Tableservlet")
public class Tableservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private Tabledao Tabledaoinstance = new Tabledao();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false);
		
		if (session == null || session.getAttribute("Currentuser") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		List<Cartitem> Cartlist = (List<Cartitem>) session.getAttribute("Cart");
		
		if (Cartlist == null || Cartlist.isEmpty()) {
			response.sendRedirect("view_menu.jsp?error=empty_cart");
			return;
		}

		try {
			int Targetrestaurantid = 0;
			
			for (Cartitem Item : Cartlist) {
				if (Item.getMenuitem() != null && Item.getMenuitem().getRestaurant() != null) {
					Targetrestaurantid = Item.getMenuitem().getRestaurant().getRestaurantId();
					break;
				}
			}

			if (Targetrestaurantid > 0) {
				List<RestaurantTable> Freetables = Tabledaoinstance.getFreeTablesByRestaurant(Targetrestaurantid);
				request.setAttribute("AvailableTablesList", Freetables);
			}

			request.getRequestDispatcher("checkout.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("view_cart.jsp?error=table_lookup_failed");
		}
	}
}