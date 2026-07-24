import com.project.dao.MenuItemDAO;
import com.project.Entities.MenuItem;
import java.util.List;

public class TestHibernate {
    public static void main(String[] args) {
        MenuItemDAO dao = new MenuItemDAO();
        List<MenuItem> items = dao.getMenubyrestaurant(6);
        System.out.println("Items for 6: " + (items != null ? items.size() : "null"));
    }
}
