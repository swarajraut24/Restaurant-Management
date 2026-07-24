package com.project.servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

import com.project.Entities.MenuItem;
import com.project.Entities.Restaurant;
import com.project.Entities.User;
import com.project.dao.MenuItemDAO;
import com.project.dao.Restaurantdao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/Menuservlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 1024 * 1024 * 5,
        maxRequestSize = 1024 * 1024 * 20
)
public class Menuservlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private MenuItemDAO menuitem = new MenuItemDAO();

    private Restaurantdao restaurantdao = new Restaurantdao();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("Currentuser") == null) {

            response.sendRedirect("Login.jsp");

            return;
        }

        User Loggedinuser = (User) session.getAttribute("Currentuser");

        if (!"ADMIN".equalsIgnoreCase(Loggedinuser.getRole())) {

            response.sendRedirect("dashboard.jsp?error=access_denied");

            return;
        }

        String Restaurantidparameter = request.getParameter("restaurantId");

        String Itemname = request.getParameter("itemname");

        String Priceparameter = request.getParameter("price");

        String Category = request.getParameter("category");

        String Description = request.getParameter("description");

        String Preparationtimeparameter =
                request.getParameter("preparationTime");

        String Discountparameter =
                request.getParameter("discountPercentage");

        String Isvegparameter = request.getParameter("isVeg");

        Part Imagepart = request.getPart("image");

        if (Restaurantidparameter == null
                || Itemname == null
                || Priceparameter == null
                || Category == null
                || Itemname.trim().isEmpty()
                || Priceparameter.trim().isEmpty()) {

            response.sendRedirect("add_item.jsp?error=empty_fields");

            return;
        }

        try {
        	
            double Pricevalue = Double.parseDouble(Priceparameter);

            int Restaurantid = Integer.parseInt(Restaurantidparameter);

            int Preparationtime = Integer.parseInt(Preparationtimeparameter);

            double Discountpercentage = Double.parseDouble(Discountparameter);

            boolean Isveg = Boolean.parseBoolean(Isvegparameter);

            Restaurant Restaurantinstance = restaurantdao.getRestaurantById(Restaurantid);

            if (Restaurantinstance == null) {
                response.sendRedirect("add_item.jsp?error=restaurant_not_found");
                return;
            }

            String Imagename = null;

            if (Imagepart != null && Imagepart.getSize() > 0) {

                Imagename = Paths.get(Imagepart.getSubmittedFileName()).getFileName().toString();

                String Uploadpath = getServletContext().getRealPath("") +
                        File.separator + "images" +
                        File.separator + "menu";

                File Uploadfolder = new File(Uploadpath);

                if (!Uploadfolder.exists()) {
                    Uploadfolder.mkdirs();
                }

                Imagepart.write(Uploadpath + File.separator + Imagename);
            }

            MenuItem Newitem = new MenuItem();

            Newitem.setName(Itemname);

            Newitem.setPrice(Pricevalue);

            Newitem.setCategory(Category);

            Newitem.setDescription(Description);

            Newitem.setPreparationTime(Preparationtime);

            Newitem.setDiscountPercentage(Discountpercentage);

            Newitem.setVeg(Isveg);

            Newitem.setAvailable(true);

            Newitem.setRestaurant(Restaurantinstance);

            Newitem.setImageName(Imagename);

            boolean Isitemsaved = menuitem.saveMenuItem(Newitem);

            if (Isitemsaved) {

                response.sendRedirect("RestaurantMenu?id=" + Restaurantid + "&status=item_added");

            } else {

                response.sendRedirect("add_item.jsp?id=" + Restaurantid + "&error=db_insertion_failed");

            
        }
    }

    catch (NumberFormatException E) {

        response.sendRedirect(
                "add_item.jsp?id="
                + Restaurantidparameter
                + "&error=invalid_input");

    }

    catch (IOException E) {

        E.printStackTrace();

        response.sendRedirect(
                "add_item.jsp?id="
                + Restaurantidparameter
                + "&error=image_upload_failed");

    }

    catch (Exception E) {

        E.printStackTrace();

        response.sendRedirect(
                "add_item.jsp?id="
                + Restaurantidparameter
                + "&error=processing_error");

    }

}

}
        