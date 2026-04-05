package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.model.Doctor;
import com.example.schoolhospitalsystem.service.DoctorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

@RestController
@RequestMapping("/api/admin/doctors")
public class DoctorManagementController {

    @Autowired
    private DoctorService doctorService;

    // 获取所有医生列表
    @GetMapping
    public ResponseEntity<List<Doctor>> getAllDoctors() {
        try {
            List<Doctor> doctors = doctorService.findAll();
            return ResponseEntity.ok(doctors);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    // 创建新医生账号
    @PostMapping
    public ResponseEntity<?> createDoctor(@RequestBody Doctor doctor) {
        try {
            // 检查医生ID是否已存在
            Doctor existingDoctor = doctorService.findById(doctor.getDoctorId());
            if (existingDoctor != null) {
                return ResponseEntity.status(HttpStatus.CONFLICT)
                        .body(Map.of("error", "医生ID已存在"));
            }

            // 设置默认密码（123456 的 SHA-256 加密）
            doctor.setPassword(sha256("123456"));
            doctor.setCreateTime(LocalDateTime.now());
            
            Doctor savedDoctor = doctorService.save(doctor);
            return ResponseEntity.ok(savedDoctor);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "创建医生账号失败"));
        }
    }

    // 重置医生密码
    @PutMapping("/{doctorId}/reset-password")
    public ResponseEntity<?> resetPassword(@PathVariable String doctorId) {
        try {
            Doctor doctor = doctorService.findById(doctorId);
            if (doctor == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("error", "医生不存在"));
            }

            // 重置为默认密码（123456 的 SHA-256 加密）
            doctor.setPassword(sha256("123456"));
            doctorService.save(doctor);

            return ResponseEntity.ok(Map.of("message", "密码重置成功"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "密码重置失败"));
        }
    }

    // 更新医生信息
    @PutMapping("/{doctorId}")
    public ResponseEntity<?> updateDoctor(@PathVariable String doctorId, @RequestBody Doctor doctor) {
        try {
            Doctor existingDoctor = doctorService.findById(doctorId);
            if (existingDoctor == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("error", "医生不存在"));
            }

            // 更新可修改的字段
            existingDoctor.setName(doctor.getName());
            existingDoctor.setTitle(doctor.getTitle());
            existingDoctor.setIntroduction(doctor.getIntroduction());
            existingDoctor.setPhone(doctor.getPhone());
            existingDoctor.setBirthday(doctor.getBirthday());
            existingDoctor.setGender(doctor.getGender());

            Doctor updatedDoctor = doctorService.save(existingDoctor);
            return ResponseEntity.ok(updatedDoctor);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "更新医生信息失败"));
        }
    }

    // 删除医生账号
    @DeleteMapping("/{doctorId}")
    public ResponseEntity<?> deleteDoctor(@PathVariable String doctorId) {
        try {
            Doctor doctor = doctorService.findById(doctorId);
            if (doctor == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("error", "医生不存在"));
            }

            doctorService.deleteById(doctorId);
            return ResponseEntity.ok(Map.of("message", "医生账号删除成功"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "删除医生账号失败"));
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