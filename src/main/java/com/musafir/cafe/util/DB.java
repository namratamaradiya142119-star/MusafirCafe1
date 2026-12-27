
package com.musafir.cafe.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DB {

    // LOCAL DATABASE
    private static final String LOCAL_URL =
            "jdbc:mysql://localhost:3306/musafir_cafe";

    private static final String LOCAL_USER = "root";

    // ENZONIC CLOUD DATABASE
    private static final String CLOUD_URL =
            "jdbc:mysql://musafir-cafe-qscc2z.db.enzonic.com:3306/main?sslMode=REQUIRED";

    private static String getEnv(String key) {
        return System.getenv(key);
    }

    public static Connection getConnection() throws SQLException {

        String cloudMode = getEnv("DB_MODE");

        String url;
        String username;
        String password;

        if ("CLOUD".equalsIgnoreCase(cloudMode)) {

            // CLOUD CONNECTION
            url = CLOUD_URL;
            username = getEnv("DB_USER");
            password = getEnv("namu180907.");

        } else {

            // LOCAL CONNECTION
            url = LOCAL_URL;
            username = LOCAL_USER;
            password = getEnv("Namu180907.");
        }

        // CHECK ENVIRONMENT VARIABLES
        if (username == null || username.trim().isEmpty()
                || password == null || password.isEmpty()) {

            throw new SQLException(
                    "Database environment variables are missing."
            );
        }

        // LOAD MYSQL JDBC DRIVER
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

        } catch (ClassNotFoundException e) {

            throw new SQLException(
                    "MySQL JDBC Driver not found.", e
            );
        }

        // ESTABLISH CONNECTION
        return DriverManager.getConnection(
                url, username, password
        );
    }
}
