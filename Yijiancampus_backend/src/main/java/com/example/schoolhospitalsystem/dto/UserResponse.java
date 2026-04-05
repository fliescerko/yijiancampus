package com.example.schoolhospitalsystem.dto;

import com.example.schoolhospitalsystem.model.User;
import com.fasterxml.jackson.annotation.JsonFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;

public class UserResponse {
    private String userId;
    private String schoolId;
    private String name;
    private String role; // 使用 String 而非枚举，方便返回 doctor/admin
    private String phone;
    private LocalDate birthday;
    private String gender;
    @JsonFormat(pattern = "yyyy-MM-dd'T'HH:mm:ss")
    private LocalDateTime createdAt;

    public UserResponse() {
    }

    public UserResponse(User user) {
        this.userId = user.getUserId();
        this.schoolId = user.getUserId(); // 默认使用 userId 作为 schoolId
        this.name = user.getName();
        this.role = user.getRole() != null ? user.getRole().name() : "student";
        this.phone = user.getPhone();
        this.birthday = user.getBirthday();
        this.gender = user.getGender() != null ? user.getGender().name() : null;
        this.createdAt = user.getCreateTime();
    }

    // Getters and Setters
    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getSchoolId() {
        return schoolId;
    }

    public void setSchoolId(String schoolId) {
        this.schoolId = schoolId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public LocalDate getBirthday() {
        return birthday;
    }

    public void setBirthday(LocalDate birthday) {
        this.birthday = birthday;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}
