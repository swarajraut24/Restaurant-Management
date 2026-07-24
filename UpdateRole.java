import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class UpdateRole {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/Restruarant";
        String user = "postgres";
        String password = "root";
        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            String sql = "UPDATE users SET role = 'ADMIN' WHERE username = 'sandy'";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                int affected = pstmt.executeUpdate();
                System.out.println("Updated " + affected + " rows for user sandy.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
