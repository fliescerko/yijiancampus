package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.dto.UserResponse;
import com.example.schoolhospitalsystem.model.User;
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
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

@RestController
@RequestMapping("/api/users")
public class UserController {
    private static final Logger log = LoggerFactory.getLogger(UserController.class);
    
    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> request) {
        try {
            // 支持 userId 和 schoolId 两种字段名
            String userId = request.get("userId");
            if (userId == null || userId.trim().isEmpty()) {
                userId = request.get("schoolId");
            }
            String password = request.get("password");
            
            log.info("Login attempt - UserID: {}", userId);

            UserResponse user = userService.login(userId, password);

            if (user != null) {
                return ResponseEntity.ok(user);
            } else {
                log.warn("Login failed for UserID: {}", userId);
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body(Collections.singletonMap("error", "用户名或密码错误"));
            }
        } catch (Exception e) {
            log.error("Login exception", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Collections.singletonMap("error", "服务器内部错误"));
        }
    }

    @PutMapping("/{userId}")
    public ResponseEntity<?> updateUserInfo(
            @PathVariable String userId,
            @RequestBody User updatedUser
    ) {
        try {
            User existingUser = userService.findById(userId);
            if (existingUser == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Collections.singletonMap("error", "用户不存在"));
            }

            if (updatedUser.getPassword() != null && !updatedUser.getPassword().isEmpty()) {
                // 密码需要加密存储
                existingUser.setPassword(sha256(updatedUser.getPassword()));
            }
            if (updatedUser.getPhone() != null) {
                existingUser.setPhone(updatedUser.getPhone());
            }

            User savedUser = userService.updateUser(existingUser);
            return ResponseEntity.ok(savedUser);

        } catch (Exception e) {
            log.error("更新用户信息失败", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Collections.singletonMap("error", "服务器内部错误"));
        }
    }

    @GetMapping("/{userId}")
    public ResponseEntity<?> getUserById(@PathVariable String userId) {
        try {
            log.info("Fetching user with ID: {}", userId);

            User user = userService.findById(userId);

            if (user == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Collections.singletonMap("error", "用户不存在"));
            }

            Map<String, Object> response = new HashMap<>();
            response.put("userId", user.getUserId());
            response.put("name", user.getName());
            response.put("role", user.getRole());
            response.put("gender", user.getGender());

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            log.error("获取用户信息失败", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Collections.singletonMap("error", "服务器内部错误"));
        }
    }

    @GetMapping("/bySchoolId/{schoolId}")
    public ResponseEntity<?> getUserBySchoolId(@PathVariable String schoolId) {
        try {
            log.info("Fetching user by schoolId: {}", schoolId);

            // 使用 userId 查询（因为 userId 就是学号/工号格式）
            User user = userService.findById(schoolId);

            if (user == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Collections.singletonMap("error", "用户不存在"));
            }

            Map<String, Object> response = new HashMap<>();
            response.put("userId", user.getUserId());
            response.put("schoolId", user.getUserId());  // 使用 userId 作为 schoolId
            response.put("name", user.getName());
            response.put("role", user.getRole().name());
            response.put("gender", user.getGender() != null ? user.getGender().name() : null);
            response.put("phone", user.getPhone());
            response.put("birthday", user.getBirthday() != null ? user.getBirthday().toString() : null);
            response.put("createdAt", user.getCreateTime() != null ? user.getCreateTime().toString() : null);

            return ResponseEntity.ok(response);

        } catch (Exception e) {
            log.error("根据学号/工号获取用户信息失败", e);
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