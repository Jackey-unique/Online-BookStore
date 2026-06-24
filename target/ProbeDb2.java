import java.sql.*;
import java.util.Properties;
public class ProbeDb2 {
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
      long t1 = System.currentTimeMillis();
      try (Connection conn = DriverManager.getConnection("jdbc:mysql://192.168.13.130:3306/bookstore", p)) {
        long t2 = System.currentTimeMillis();
        try (Statement st = conn.createStatement(); ResultSet rs = st.executeQuery("select 1")) {
          rs.next();
          System.out.println("CONNECTED_MS=" + (t2 - t1));
          System.out.println("OK=" + rs.getInt(1));
        }
      }
    } catch (Exception e) {
      e.printStackTrace();
      System.exit(1);
    }
  }
}
