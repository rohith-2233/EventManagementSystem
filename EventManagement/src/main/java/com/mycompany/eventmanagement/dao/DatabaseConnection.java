package com.mycompany.eventmanagement.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

/**
 * This class provides database connection functionality.
 * It supports both direct connection and connection pooling.
 */
public class DatabaseConnection {
    
    private static final String DB_URL = "jdbc:mysql://localhost:3306/event_management?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = ""; // Set your password here
    private static final String JNDI_LOOKUP = "java:comp/env/jdbc/eventmanagement";
    
    /**
     * Gets a database connection using connection pooling from JNDI resource.
     * Falls back to direct connection if JNDI connection fails.
     * 
     * @return Connection object
     * @throws SQLException if connection fails
     */
    public static Connection getConnection() throws SQLException {
        Connection connection = null;
        
        try {
            // Try to use connection pooling first
            Context initContext = new InitialContext();
            DataSource ds = (DataSource) initContext.lookup(JNDI_LOOKUP);
            connection = ds.getConnection();
        } catch (NamingException | SQLException e) {
            // Fall back to direct connection if connection pooling fails
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                connection = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            } catch (ClassNotFoundException ex) {
                throw new SQLException("MySQL JDBC Driver not found", ex);
            }
        }
        
        if (connection == null) {
            throw new SQLException("Failed to establish database connection");
        }
        
        return connection;
    }
    
    /**
     * Closes the database connection safely
     * 
     * @param connection The connection to close
     */
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                System.err.println("Error closing database connection: " + e.getMessage());
            }
        }
    }
}
