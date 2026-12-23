
package com.musafir.cafe.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DB {

    private static final String LOCAL_URL =
            "jdbc:mysql://localhost:3306/musafir_cafe";

    private static final String CLOUD_URL =
            "jdbc:mysql://8bj-mkg-zzs.seemi.net:20006/mysqldb?sslMode=REQUIRED";

    private static final String LOCAL_USER = "root";

    private static String getEnv(String key) {
        return System.getenv(key);
    }

    public static Connection getConnection() throws SQLException {

        String cloudMode = getEnv("DB_MODE");

        String url;
        String username;
        String password;

        if ("CLOUD".equalsIgnoreCase(cloudMode)) {
            url = CLOUD_URL;
            username = getEnv("DB_USER");
            password = getEnv("DB_PASSWORD");
        } else {
            url = LOCAL_URL;
            username = LOCAL_USER;
            password = getEnv("LOCAL_DB_PASSWORD");
        }

        if (username == null || password == null) {
            throw new SQLException(
                "Database environment variables are missing."
            );
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found.", e);
        }

        return DriverManager.getConnection(url, username, password);
    }
}
