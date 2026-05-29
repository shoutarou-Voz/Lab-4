package com.example.lab4.util;

import java.util.Map;
import java.util.regex.Pattern;

public final class ValidationUtils {

    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");

    // Số điện thoại Việt Nam (tham khảo): 0 hoặc +84, đầu số 03/05/07/08/09, đủ 10 số
    private static final Pattern VIETNAMESE_PHONE_PATTERN =
            Pattern.compile("^(?:\\+84|0)(?:3|5|7|8|9)\\d{8}$");

    private ValidationUtils() {
    }

    public static boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    public static boolean isValidEmail(String email) {
        return !isBlank(email) && EMAIL_PATTERN.matcher(email.trim()).matches();
    }

    public static boolean isValidVietnamesePhone(String phone) {
        return !isBlank(phone) && VIETNAMESE_PHONE_PATTERN.matcher(phone.trim()).matches();
    }

    public static Integer parseAge(String ageRaw, Map<String, String> errors) {
        if (isBlank(ageRaw)) {
            return null; // tuổi là tùy chọn
        }
        try {
            int age = Integer.parseInt(ageRaw.trim());
            if (age < 18 || age > 60) {
                errors.put("age", "Tuổi phải nằm trong khoảng từ 18 đến 60.");
                return null;
            }
            return age;
        } catch (NumberFormatException ex) {
            errors.put("age", "Tuổi phải là một con số hợp lệ.");
            return null;
        }
    }
}
