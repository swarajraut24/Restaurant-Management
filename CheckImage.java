import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class CheckImage {
    public static void main(String[] args) {
        try {
            Class.forName("org.postgresql.Driver");
            Connection conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/Restruarant", "postgres", "root");
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT restaurantid, name, image_name FROM restaurants");
            while (rs.next()) {
                System.out.println("ID: " + rs.getInt("restaurantid") + " Name: " + rs.getString("name") + " Image: " + rs.getString("image_name"));
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
