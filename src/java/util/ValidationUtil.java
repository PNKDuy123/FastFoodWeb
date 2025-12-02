package util;

import java.util.regex.Pattern;

public class ValidationUtil {
    
    // Email regex pattern
    private static final String EMAIL_PATTERN = 
        "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
    
    // Phone regex pattern (Việt Nam)
    private static final String PHONE_PATTERN = 
        "^(0|\\+84)(\\s|\\.)?((3[2-9])|(5[689])|(7[06-9])|(8[1-689])|(9[0-46-9]))(\\d)(\\s|\\.)?(\\d{3})(\\s|\\.)?(\\d{3})$";
    
    // Username pattern (chỉ chữ cái, số, gạch dưới, 3-20 ký tự)
    private static final String USERNAME_PATTERN = "^[a-zA-Z0-9_]{3,20}$";
    
    // Password pattern (ít nhất 6 ký tự)
    private static final String PASSWORD_PATTERN = "^.{6,}$";
    
    /**
     * Kiểm tra chuỗi không rỗng
     */
    public static boolean isNotEmpty(String... values) {
        for (String value : values) {
            if (value == null || value.trim().isEmpty()) {
                return false;
            }
        }
        return true;
    }
    
    /**
     * Kiểm tra email hợp lệ
     */
    public static boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return false;
        }
        return Pattern.matches(EMAIL_PATTERN, email);
    }
    
    /**
     * Kiểm tra số điện thoại hợp lệ
     */
    public static boolean isValidPhone(String phone) {
        if (phone == null || phone.trim().isEmpty()) {
            return false;
        }
        // Loại bỏ khoảng trắng và dấu chấm
        phone = phone.replaceAll("[\\s.-]", "");
        return Pattern.matches(PHONE_PATTERN, phone);
    }
    
    /**
     * Kiểm tra username hợp lệ
     */
    public static boolean isValidUsername(String username) {
        if (username == null || username.trim().isEmpty()) {
            return false;
        }
        return Pattern.matches(USERNAME_PATTERN, username);
    }
    
    /**
     * Kiểm tra password hợp lệ
     */
    public static boolean isValidPassword(String password) {
        if (password == null || password.isEmpty()) {
            return false;
        }
        return Pattern.matches(PASSWORD_PATTERN, password);
    }
    
    /**
     * Kiểm tra số nguyên dương
     */
    public static boolean isPositiveInteger(String value) {
        try {
            int num = Integer.parseInt(value);
            return num > 0;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    /**
     * Kiểm tra số thực dương
     */
    public static boolean isPositiveDouble(String value) {
        try {
            double num = Double.parseDouble(value);
            return num > 0;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    /**
     * Làm sạch chuỗi HTML (chống XSS)
     */
    public static String sanitizeHtml(String input) {
        if (input == null) {
            return null;
        }
        return input.replaceAll("<", "&lt;")
                    .replaceAll(">", "&gt;")
                    .replaceAll("\"", "&quot;")
                    .replaceAll("'", "&#x27;")
                    .replaceAll("/", "&#x2F;");
    }
    
    /**
     * Trim và làm sạch chuỗi
     */
    public static String cleanString(String input) {
        if (input == null) {
            return null;
        }
        return input.trim().replaceAll("\\s+", " ");
    }
    
    /**
     * Kiểm tra độ dài chuỗi
     */
    public static boolean isValidLength(String value, int minLength, int maxLength) {
        if (value == null) {
            return false;
        }
        int length = value.trim().length();
        return length >= minLength && length <= maxLength;
    }
}