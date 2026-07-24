import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class CheckDB {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/Restruarant";
        try (Connection conn = DriverManager.getConnection(url, "postgres", "root");
             Statement stmt = conn.createStatement()) {
            
            System.out.println("Restaurants:");
            ResultSet rs = stmt.executeQuery("SELECT restaurantid, name FROM restaurants");
            while (rs.next()) {
                System.out.println("ID: " + rs.getInt("restaurantid") + " Name: " + rs.getString("name"));
            }
            
            System.out.println("\nMenu Items count per restaurant:");
            ResultSet rs2 = stmt.executeQuery("SELECT restaurant_id, count(*) FROM menu_items GROUP BY restaurant_id");
            while (rs2.next()) {
                System.out.println("RestID: " + rs2.getInt(1) + " Count: " + rs2.getInt(2));
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
}
