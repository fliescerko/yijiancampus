package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.dto.UserResponse;
import com.example.schoolhospitalsystem.model.Admin;
import com.example.schoolhospitalsystem.model.Doctor;
import com.example.schoolhospitalsystem.model.User;
import com.example.schoolhospitalsystem.service.AdminService;
import com.example.schoolhospitalsystem.service.DoctorService;
import com.example.schoolhospitalsystem.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

@RestController
@RequestMapping("/api/admin")
public class AdminController {
    private static final Logger log = LoggerFactory.getLogger(AdminController.class);

    @Autowired
    private UserService userService;

    @Autowired
    private AdminService adminService;

    @Autowired
    private DoctorService doctorService;

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> request) {
        try {
            String adminId = request.get("adminId");
            String password = request.get("password");

            log.info("Admin login attempt - AdminID: {}", adminId);

            // 使用统一的 login 方法，通过 adminId 前缀判断是管理员
            UserResponse user = userService.login(adminId, password);

            if (user != null) {
                log.info("Admin login successful for AdminID: {}", adminId);
                return ResponseEntity.ok(user);
            } else {
                log.warn("Admin login failed for AdminID: {}", adminId);
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Collections.singletonMap("error", "管理员用户名或密码错误"));
            }
        } catch (Exception e) {
            log.error("Admin login exception", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Collections.singletonMap("error", "服务器内部错误"));
        }
    }

    @PutMapping("/{adminId}")
    public ResponseEntity<?> updateAdminInfo(
            @PathVariable String adminId,
            @RequestBody Admin updatedAdmin
    ) {
        try {
            Optional<Admin> optionalAdmin = adminService.findById(adminId);
            if (!optionalAdmin.isPresent()) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Collections.singletonMap("error", "管理员不存在"));
            }

            Admin existingAdmin = optionalAdmin.get();
            
            // 更新允许的字段
            if (updatedAdmin.getName() != null) {
                existingAdmin.setName(updatedAdmin.getName());
            }
            if (updatedAdmin.getPhone() != null) {
                existingAdmin.setPhone(updatedAdmin.getPhone());
            }
            if (updatedAdmin.getBirthday() != null) {
                existingAdmin.setBirthday(updatedAdmin.getBirthday());
            }
            if (updatedAdmin.getGender() != null) {
                existingAdmin.setGender(updatedAdmin.getGender());
            }
            if (updatedAdmin.getPassword() != null && !updatedAdmin.getPassword().isEmpty()) {
                existingAdmin.setPassword(sha256(updatedAdmin.getPassword()));
            }

            Admin savedAdmin = adminService.save(existingAdmin);
            return ResponseEntity.ok(savedAdmin);

        } catch (Exception e) {
            log.error("更新管理员信息失败", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Collections.singletonMap("error", "服务器内部错误"));
        }
    }

    /**
     * 重置用户密码（统一接口，支持所有角色）
     */
    @PostMapping("/users/{userId}/reset-password")
    public ResponseEntity<?> resetUserPassword(
            @PathVariable String userId,
            @RequestBody Map<String, String> request
    ) {
        try {
            String newPassword = request.get("newPassword");
            
            if (newPassword == null || newPassword.trim().isEmpty()) {
                return ResponseEntity.badRequest()
                        .body(Collections.singletonMap("error", "新密码不能为空"));
            }

            // 密码需要加密存储
            String encryptedPassword = sha256(newPassword);

            // 尝试在 user 表中查找
            User user = userService.findById(userId);
            if (user != null) {
                user.setPassword(encryptedPassword);
                userService.updateUser(user);
                
                Map<String, Object> response = new HashMap<>();
                response.put("success", true);
                response.put("message", "用户密码重置成功");
                return ResponseEntity.ok(response);
            }

            // 如果 user 表中没有，尝试在 doctor 表中查找
            Optional<Doctor> optionalDoctor = doctorService.getDoctorById(userId);
            if (optionalDoctor.isPresent()) {
                Doctor doctor = optionalDoctor.get();
                doctor.setPassword(encryptedPassword);
                doctorService.save(doctor);
                
                Map<String, Object> response = new HashMap<>();
                response.put("success", true);
                response.put("message", "医生密码重置成功");
                return ResponseEntity.ok(response);
            }

            // 如果 admin 表中没有，尝试在 admin 表中查找
            Optional<Admin> optionalAdmin = adminService.findById(userId);
            if (optionalAdmin.isPresent()) {
                Admin admin = optionalAdmin.get();
                admin.setPassword(encryptedPassword);
                adminService.save(admin);
                
                Map<String, Object> response = new HashMap<>();
                response.put("success", true);
                response.put("message", "管理员密码重置成功");
                return ResponseEntity.ok(response);
            }

            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Collections.singletonMap("error", "用户不存在"));

        } catch (Exception e) {
            log.error("重置用户密码失败", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Collections.singletonMap("error", "服务器内部错误"));
        }
    }

    /**
     * SHA-256 加密
     */
    private String sha256(String input) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] encodedhash = digest.digest(input.getBytes());
            StringBuilder hexString = new StringBuilder(2 * encodedhash.length);
            for (byte b : encodedhash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString().toLowerCase();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 algorithm not found", e);
        }
    }
}
