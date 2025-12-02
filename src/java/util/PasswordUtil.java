package util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;

public class PasswordUtil {
    
    private static final String ALGORITHM = "SHA-256";
    private static final int SALT_LENGTH = 16;
    
    /**
     * Mã hóa mật khẩu bằng SHA-256
     * (Đơn giản cho mục đích học tập)
     */
    public static String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance(ALGORITHM);
            byte[] hashedBytes = md.digest(password.getBytes());
            return bytesToHex(hashedBytes);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Error hashing password", e);
        }
    }
    
    /**
     * Kiểm tra mật khẩu
     */
    public static boolean checkPassword(String plainPassword, String hashedPassword) {
        String hashedPlain = hashPassword(plainPassword);
        return hashedPlain.equals(hashedPassword);
    }
    
    /**
     * Mã hóa mật khẩu với Salt (bảo mật hơn)
     * Format: salt:hashedPassword
     */
    public static String hashPasswordWithSalt(String password) {
        try {
            // Tạo salt ngẫu nhiên
            SecureRandom random = new SecureRandom();
            byte[] salt = new byte[SALT_LENGTH];
            random.nextBytes(salt);
            
            // Hash password với salt
            MessageDigest md = MessageDigest.getInstance(ALGORITHM);
            md.update(salt);
            byte[] hashedBytes = md.digest(password.getBytes());
            
            // Kết hợp salt và hash
            String saltStr = Base64.getEncoder().encodeToString(salt);
            String hashStr = bytesToHex(hashedBytes);
            
            return saltStr + ":" + hashStr;
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Error hashing password with salt", e);
        }
    }
    
    /**
     * Kiểm tra mật khẩu với Salt
     */
    public static boolean checkPasswordWithSalt(String plainPassword, String storedPassword) {
        try {
            // Tách salt và hash
            String[] parts = storedPassword.split(":");
            if (parts.length != 2) {
                return false;
            }
            
            String saltStr = parts[0];
            String storedHash = parts[1];
            
            // Decode salt
            byte[] salt = Base64.getDecoder().decode(saltStr);
            
            // Hash password với salt
            MessageDigest md = MessageDigest.getInstance(ALGORITHM);
            md.update(salt);
            byte[] hashedBytes = md.digest(plainPassword.getBytes());
            String hashStr = bytesToHex(hashedBytes);
            
            return hashStr.equals(storedHash);
        } catch (Exception e) {
            return false;
        }
    }
    
    /**
     * Chuyển đổi byte array sang hex string
     */
    private static String bytesToHex(byte[] bytes) {
        StringBuilder result = new StringBuilder();
        for (byte b : bytes) {
            result.append(String.format("%02x", b));
        }
        return result.toString();
    }
    
    /**
     * Tạo mật khẩu ngẫu nhiên
     */
    public static String generateRandomPassword(int length) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*";
        SecureRandom random = new SecureRandom();
        StringBuilder password = new StringBuilder();
        
        for (int i = 0; i < length; i++) {
            int index = random.nextInt(chars.length());
            password.append(chars.charAt(index));
        }
        
        return password.toString();
    }
    
    /**
     * Kiểm tra độ mạnh của mật khẩu
     * Trả về: 0 (Yếu), 1 (Trung bình), 2 (Mạnh)
     */
    public static int checkPasswordStrength(String password) {
        if (password == null || password.length() < 6) {
            return 0; // Yếu
        }
        
        boolean hasUpperCase = password.matches(".*[A-Z].*");
        boolean hasLowerCase = password.matches(".*[a-z].*");
        boolean hasDigit = password.matches(".*\\d.*");
        boolean hasSpecial = password.matches(".*[!@#$%^&*()_+\\-=\\[\\]{};':\"\\\\|,.<>\\/?].*");
        boolean isLongEnough = password.length() >= 8;
        
        int strength = 0;
        if (hasUpperCase) strength++;
        if (hasLowerCase) strength++;
        if (hasDigit) strength++;
        if (hasSpecial) strength++;
        if (isLongEnough) strength++;
        
        if (strength >= 4) {
            return 2; // Mạnh
        } else if (strength >= 2) {
            return 1; // Trung bình
        } else {
            return 0; // Yếu
        }
    }
}