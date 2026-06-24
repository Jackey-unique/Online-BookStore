package com.bookstore.util;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

public final class RemoteDatabaseResetter {
    private RemoteDatabaseResetter() {
    }

    public static void main(String[] args) {
        executeScript("reset-schema.sql");
        System.out.println("Remote MySQL database 'bookstore' has been reset successfully.");
    }

    public static void executeScript(String resourceName) {
        try (Connection connection = DBUtil.getConnection();
             Statement statement = connection.createStatement()) {
            String sql = readResource(resourceName);
            for (String part : sql.split(";")) {
                String trimmed = part.trim();
                if (!trimmed.isEmpty()) {
                    statement.execute(trimmed);
                }
            }
        } catch (SQLException | IOException e) {
            throw new RuntimeException("Failed to execute script: " + resourceName, e);
        }
    }

    private static String readResource(String fileName) throws IOException {
        try (InputStream inputStream = RemoteDatabaseResetter.class.getClassLoader().getResourceAsStream(fileName)) {
            if (inputStream == null) {
                throw new IllegalStateException(fileName + " not found");
            }
            StringBuilder builder = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    builder.append(line).append('\n');
                }
            }
            return builder.toString();
        }
    }
}
