package com.example.lab4.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Đổi URL, username, password theo máy của bạn.
 * SQL Server connection string mẫu:
 * jdbc:sqlserver://localhost:1433;databaseName=Lab4DB;encrypt=true;trustServerCertificate=true
 */
public final class DBContext {

    private static final String URL =
            "jdbc:sqlserver://localhost:1433;databaseName=Lab4DB;encrypt=true;trustServerCertificate=true";
    private static final String USER = "sa";
    private static final String PASSWORD = "hieu150807";

    static {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("Cannot load SQL Server JDBC Driver: " + e.getMessage());
        }
    }

    private DBContext() {
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
