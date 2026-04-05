package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.dto.UserResponse;
import com.example.schoolhospitalsystem.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
public class AdminController {
    private static final Logger log = LoggerFactory.getLogger(AdminController.class);

    @Autowired
    private UserService userService;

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
}
