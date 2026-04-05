package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.model.Doctor;
import com.example.schoolhospitalsystem.service.DoctorService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

@RestController
@RequestMapping("/api/doctors")
public class DoctorController {
    private static final Logger log = LoggerFactory.getLogger(DoctorController.class);

    @Autowired
    private DoctorService doctorService;

    @GetMapping
    public List<Doctor> getAllDoctors() {
        return doctorService.getAllDoctors();
    }

    @GetMapping("/{doctorId}")
    public ResponseEntity<Doctor> getDoctorById(@PathVariable String doctorId) {
        Optional<Doctor> doctor = doctorService.getDoctorById(doctorId);
        return doctor.map(ResponseEntity::ok).orElseGet(() -> ResponseEntity.notFound().build());
    }

    @GetMapping("/by-department")
    public List<Doctor> getDoctorsByDepartment(@RequestParam String department) {
        log.info("=== 接收到科室查询请求 ===");
        log.info("科室名称：{}", department);
        List<Doctor> doctors = doctorService.getDoctorsByDepartment(department);
        log.info("查询结果：找到 {} 名医生", doctors.size());
        if (doctors.isEmpty()) {
            log.warn("警告：科室 '{}' 未找到任何医生", department);
        }
        return doctors;
    }

    @PostMapping
    public ResponseEntity<Doctor> createDoctor(@RequestBody Doctor doctor) {
        try {
            Doctor savedDoctor = doctorService.save(doctor);
            return ResponseEntity.ok(savedDoctor);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    @DeleteMapping("/{doctorId}")
    public ResponseEntity<?> deleteDoctor(@PathVariable String doctorId) {
        try {
            doctorService.deleteById(doctorId);
            return ResponseEntity.ok("医生删除成功");
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("医生删除失败");
        }
    }

    @PutMapping("/{doctorId}")
    public ResponseEntity<?> updateDoctorInfo(
            @PathVariable String doctorId,
            @RequestBody Doctor updatedDoctor
    ) {
        try {
            Optional<Doctor> optionalDoctor = doctorService.getDoctorById(doctorId);
            if (!optionalDoctor.isPresent()) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Collections.singletonMap("error", "医生不存在"));
            }

            Doctor existingDoctor = optionalDoctor.get();
            
            // 更新允许的字段
            if (updatedDoctor.getName() != null) {
                existingDoctor.setName(updatedDoctor.getName());
            }
            if (updatedDoctor.getPhone() != null) {
                existingDoctor.setPhone(updatedDoctor.getPhone());
            }
            if (updatedDoctor.getBirthday() != null) {
                existingDoctor.setBirthday(updatedDoctor.getBirthday());
            }
            if (updatedDoctor.getGender() != null) {
                existingDoctor.setGender(updatedDoctor.getGender());
            }
            if (updatedDoctor.getPassword() != null && !updatedDoctor.getPassword().isEmpty()) {
                existingDoctor.setPassword(sha256(updatedDoctor.getPassword()));
            }

            Doctor savedDoctor = doctorService.save(existingDoctor);
            return ResponseEntity.ok(savedDoctor);

        } catch (Exception e) {
            log.error("更新医生信息失败", e);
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