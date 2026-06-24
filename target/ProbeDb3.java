import java.sql.*;
import java.util.Properties;
public class ProbeDb3 {
  public static void main(String[] args) {
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Properties p = new Properties();
      p.setProperty("user", "jackey-remote");
      p.setProperty("password", "050126yby");
      p.setProperty("connectTimeout", "5000");
      p.setProperty("socketTimeout", "5000");
      p.setProperty("sslMode", "DISABLED");
      p.setProperty("allowPublicKeyRetrieval", "true");
      p.setProperty("useUnicode", "true");
      p.setProperty("characterEncoding", "UTF-8");
      try (Connection conn = DriverManager.getConnection("jdbc:mysql://192.168.13.130:3306/bookstore", p);
           Statement st = conn.createStatement();
           ResultSet rs = st.executeQuery("select count(*) from categories")) {
        rs.next();
        System.out.println("CATEGORIES=" + rs.getInt(1));
      }
    } catch (Exception e) {
      e.printStackTrace();
      System.exit(1);
    }
  }
}
