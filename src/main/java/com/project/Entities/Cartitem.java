package com.project.Entities;

public class Cartitem {
  
	private MenuItem Menuitem;
	private int quantity;
	
	@Override
	public String toString() {
		return "Cartitem [Menuitem=" + Menuitem + ", quantity=" + quantity + "]";
	}
	
	public Cartitem() {
	}
	
	public Cartitem(MenuItem menuitem, int quantity) {
		super();
		Menuitem = menuitem;
		this.quantity = quantity;
	}
	public MenuItem getMenuitem() {
		return Menuitem;
	}
	public void setMenuitem(MenuItem menuitem) {
		Menuitem = menuitem;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	
	
}
