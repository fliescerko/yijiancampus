// NotificationType.java（独立枚举类）
package com.example.schoolhospitalsystem.model;

public enum NotificationType {
    appointment, medical, system;

    // 根据小写字符串匹配枚举
    public static NotificationType fromValue(String value) {
        if (value == null) return null;
        return valueOf(value.toLowerCase()); // 直接使用 valueOf，因为名称已匹配
    }
}