package com.project.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.project.Entities.Cartitem;
import com.project.Entities.MenuItem;
import com.project.Entities.User; // 🌟 Make sure you import your User Entity class
import com.project.dao.MenuItemDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
 
@WebServlet("/Cartservlet")
public class Cartservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
 
	private MenuItemDAO Menuitemdaoinstance = new MenuItemDAO();
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(true);
		
		 
		User Loggedinuser = (User) session.getAttribute("Currentuser");
		if (Loggedinuser != null && !"CUSTOMER".equalsIgnoreCase(Loggedinuser.getRole())) {
			response.sendRedirect("dashboard.jsp?error=unauthorized_role");
			return; 
		}
		
		String Action = request.getParameter("action");
		String Itemidparameter = request.getParameter("itemid");
		
		if (Action == null || Itemidparameter == null) {
            response.sendRedirect("view_menu.jsp");
            return;
        }
		
		try {
			int Itemid = Integer.parseInt(Itemidparameter);
			
			List<Cartitem> Cartlist = (List<Cartitem>) session.getAttribute("Cart");
			
			if (Cartlist == null) {
				 Cartlist = new ArrayList<Cartitem>();
			}
			
	      //add item quantity
			if ("ADD".equalsIgnoreCase(Action)) {
				
                boolean Itemexists = false;

                for (Cartitem Existingitem : Cartlist) {
                    if (Existingitem.getMenuitem() != null && Existingitem.getMenuitem().getItemId() == Itemid) {
                        Existingitem.setQuantity(Existingitem.getQuantity() + 1);
                        Itemexists = true;
                        break;
                    }
                }
                
                if (!Itemexists) {
                    MenuItem Targetitem = Menuitemdaoinstance.getMenuItemById(Itemid);
                    if (Targetitem != null) {
                        Cartitem Newcartitem = new Cartitem();
                        Newcartitem.setMenuitem(Targetitem);
                        Newcartitem.setQuantity(1);
                        Cartlist.add(Newcartitem);
                    }
                }
			}
			 
			//remove entire item
			else if ("REMOVE".equalsIgnoreCase(Action)) {
				for (int i = 0; i < Cartlist.size(); i++) {
					Cartitem Currentitem = Cartlist.get(i);
					if (Currentitem.getMenuitem() != null && Currentitem.getMenuitem().getItemId() == Itemid) {
						Cartlist.remove(i);
						break;
					}
				}
			}
		 
			 //update the item quantity
			else if ("UPDATE".equalsIgnoreCase(Action)) {
				String Quantityparameter = request.getParameter("quantity");
				
				if (Quantityparameter != null) {
					int Newquantity = Integer.parseInt(Quantityparameter);
					
					for (Cartitem Existingitem : Cartlist) {
						if (Existingitem.getMenuitem() != null && Existingitem.getMenuitem().getItemId() == Itemid) {
							if (Newquantity > 0) {
								Existingitem.setQuantity(Newquantity);
							} else {
								Cartlist.remove(Existingitem);
							}
							break;
						}
					}
				}
			}
            
            session.setAttribute("Cart", Cartlist);
            String redirect = request.getParameter("redirect");
            if (redirect != null && !redirect.trim().isEmpty()) {
                response.sendRedirect(redirect);
            } else {
                response.sendRedirect("checkout.jsp");
            }
		
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("view_menu.jsp?error=cart_processing_error");
		}
	}
}