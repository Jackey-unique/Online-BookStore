import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class MysqlSetup {
    public static void main(String[] args) throws Exception {
        String baseUrl = "jdbc:mysql://192.168.13.130:3306/?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true";
        String dbUrl = "jdbc:mysql://192.168.13.130:3306/bookstore?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true";
        String username = "jackey-remote";
        String password = "050126yby";

        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection connection = DriverManager.getConnection(baseUrl, username, password);
             Statement statement = connection.createStatement()) {
            statement.execute("create database if not exists bookstore character set utf8mb4 collate utf8mb4_unicode_ci");
            System.out.println("database=ok");
        }

        try (Connection connection = DriverManager.getConnection(dbUrl, username, password);
             Statement statement = connection.createStatement()) {
            try (ResultSet resultSet = statement.executeQuery("select database(), current_user(), version()")) {
                if (resultSet.next()) {
                    System.out.println("connected_db=" + resultSet.getString(1));
                    System.out.println("current_user=" + resultSet.getString(2));
                    System.out.println("version=" + resultSet.getString(3));
                }
            }
        }
    }
}
