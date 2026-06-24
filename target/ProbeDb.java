import java.sql.*;
public class ProbeDb {
  public static void main(String[] args) {
    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      long t1 = System.currentTimeMillis();
      try (Connection conn = DriverManager.getConnection(
        "jdbc:mysql://192.168.13.130:3306/bookstore?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true&connectTimeout=5000&socketTimeout=5000",
        "jackey-remote",
        "050126yby"
      )) {
        long t2 = System.currentTimeMillis();
        try (Statement st = conn.createStatement(); ResultSet rs = st.executeQuery("select count(*) from books")) {
          rs.next();
          System.out.println("CONNECTED_MS=" + (t2 - t1));
          System.out.println("BOOKS=" + rs.getInt(1));
        }
      }
    } catch (Exception e) {
      e.printStackTrace();
      System.exit(1);
    }
  }
}
