import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class AlterPhone {
    public static void main(String[] args) {
        try {
            Class.forName("org.postgresql.Driver");
            Connection conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/Restruarant", "postgres", "root");
            Statement stmt = conn.createStatement();
            stmt.executeUpdate("ALTER TABLE users ALTER COLUMN phone TYPE varchar(20)");
            System.out.println("Table altered successfully.");
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
