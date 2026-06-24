package com.bookstore.util;

import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Proxy;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public final class DBUtil {
    private static final Properties PROPERTIES = new Properties();
    private static Connection sharedConnection;

    static {
        try (InputStream inputStream = DBUtil.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (inputStream == null) {
                throw new IllegalStateException("db.properties not found");
            }
            PROPERTIES.load(inputStream);
            Class.forName(PROPERTIES.getProperty("jdbc.driverClassName"));
        } catch (IOException | ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private DBUtil() {
    }

    public static synchronized Connection getConnection() throws SQLException {
        if (sharedConnection == null || sharedConnection.isClosed() || !sharedConnection.isValid(2)) {
            sharedConnection = DriverManager.getConnection(
                PROPERTIES.getProperty("jdbc.url"),
                PROPERTIES.getProperty("jdbc.username"),
                PROPERTIES.getProperty("jdbc.password")
            );
        }
        return closeShield(sharedConnection);
    }

    private static Connection closeShield(Connection connection) {
        return (Connection) Proxy.newProxyInstance(
            DBUtil.class.getClassLoader(),
            new Class<?>[] { Connection.class },
            (proxy, method, args) -> {
                if ("close".equals(method.getName())) {
                    return null;
                }
                try {
                    return method.invoke(connection, args);
                } catch (InvocationTargetException e) {
                    throw e.getTargetException();
                }
            }
        );
    }
}
