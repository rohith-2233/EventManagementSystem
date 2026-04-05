package com.mycompany.eventmanagement.util;

import java.util.regex.Pattern;

/**
 * Utility class for validating user input
 */
public class ValidationUtil {
    
    // Regular expression for validating email addresses
    private static final Pattern EMAIL_PATTERN = 
            Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    
    /**
     * Validates an event name
     * 
     * @param eventName Name to validate
     * @return true if the name is valid, false otherwise
     */
    public static boolean isValidEventName(String eventName) {
        return eventName != null && eventName.trim().length() >= 3 && eventName.trim().length() <= 100;
    }
    
    /**
     * Validates a location
     * 
     * @param location Location to validate
     * @return true if the location is valid, false otherwise
     */
    public static boolean isValidLocation(String location) {
        return location != null && location.trim().length() >= 3 && location.trim().length() <= 200;
    }
    
    /**
     * Validates a person's name
     * 
     * @param name Name to validate
     * @return true if the name is valid, false otherwise
     */
    public static boolean isValidName(String name) {
        return name != null && name.trim().length() >= 2 && name.trim().length() <= 100;
    }
    
    /**
     * Validates an email address
     * 
     * @param email Email to validate
     * @return true if the email is valid, false otherwise
     */
    public static boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return false;
        }
        return EMAIL_PATTERN.matcher(email).matches();
    }
    
    /**
     * Validates if a string can be parsed as an integer
     * 
     * @param str String to validate
     * @return true if the string is a valid integer, false otherwise
     */
    public static boolean isValidInteger(String str) {
        if (str == null || str.trim().isEmpty()) {
            return false;
        }
        try {
            Integer.parseInt(str);
            return true;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    /**
     * Escapes HTML to prevent XSS attacks
     * 
     * @param input The input string to escape
     * @return The escaped string
     */
    public static String escapeHtml(String input) {
        if (input == null) {
            return "";
        }
        return input
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#x27;");
    }
}
