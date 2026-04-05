package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.dto.UserResponse;
import com.example.schoolhospitalsystem.model.*;
import com.example.schoolhospitalsystem.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Optional;

@Service
public class UserService {
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private AdminRepository adminRepository;
    @Autowired
    private DoctorRepository doctorRepository;

    private static final Logger log = LoggerFactory.getLogger(UserService.class);

    public UserResponse login(String userId, String password) {
        if (userId == null || userId.trim().isEmpty()) {
            log.warn("Login failed - UserID is null or empty");
            return null;
        }
        
        log.info("Login attempt - UserID: {}", userId);
        
        String trimmedUserId = userId.trim();
        UserResponse userResponse = null;

        // 根据用户 ID 前缀判断用户类型
        if (trimmedUserId.startsWith("D")) {
            // 医生用户：先查询医生表，再关联查询用户表
            userResponse = doctorLogin(trimmedUserId, password);
        } else if (trimmedUserId.startsWith("A")) {
            // 管理员用户：先查询管理员表，再关联查询用户表
            userResponse = adminLoginWithUser(trimmedUserId, password);
        } else {
            // 普通用户：直接查询用户表
            userResponse = regularUserLogin(trimmedUserId, password);
        }
        
        return userResponse;
    }

    /**
     * 医生登录：查询医生表
     */
    private UserResponse doctorLogin(String doctorId, String password) {
        log.info("Doctor login attempt - DoctorID: {}", doctorId);
        
        // 查询医生信息
        Optional<Doctor> doctorOptional = doctorRepository.findById(doctorId);
        
        if (doctorOptional.isPresent()) {
            Doctor doctor = doctorOptional.get();
            String encryptedPassword = sha256(password);
            
            // 比较医生表中的密码
            if (doctor.getPassword().equals(encryptedPassword)) {
                // 密码正确，查询用户表获取完整用户信息
                Optional<User> userOptional = userRepository.findByUserId(doctor.getDoctorId());
                
                if (userOptional.isPresent()) {
                    User user = userOptional.get();
                    UserResponse response = new UserResponse(user);
                    response.setRole("doctor"); // 设置角色为医生
                    response.setSchoolId(doctor.getDoctorId());
                    log.info("Doctor login successful for DoctorID: {}, UserID: {}", doctorId, user.getUserId());
                    return response;
                } else {
                    // 如果用户表没有对应记录，返回医生信息转换的用户对象
                    log.info("Doctor login successful for DoctorID: {} (user record not found)", doctorId);
                    return convertDoctorToUserResponse(doctor);
                }
            } else {
                log.warn("Doctor login failed for DoctorID: {} - Password mismatch", doctorId);
            }
        } else {
            log.warn("Doctor login failed for DoctorID: {} - Doctor not found", doctorId);
        }
        return null;
    }

    /**
     * 管理员登录：查询管理员表
     */
    private UserResponse adminLoginWithUser(String adminId, String password) {
        log.info("Admin login attempt - AdminID: {}", adminId);
        
        // 查询管理员信息
        Optional<Admin> adminOptional = adminRepository.findById(adminId);
        
        if (adminOptional.isPresent()) {
            Admin admin = adminOptional.get();
            String encryptedPassword = sha256(password);
            
            // 比较管理员表中的密码
            if (admin.getPassword().equals(encryptedPassword)) {
                // 密码正确，查询用户表获取完整用户信息
                Optional<User> userOptional = userRepository.findByUserId(admin.getAdminId());
                
                if (userOptional.isPresent()) {
                    User user = userOptional.get();
                    UserResponse response = new UserResponse(user);
                    response.setRole("admin"); // 设置角色为管理员
                    response.setSchoolId(admin.getAdminId());
                    log.info("Admin login successful for AdminID: {}, UserID: {}", adminId, user.getUserId());
                    return response;
                } else {
                    // 如果用户表没有对应记录，返回管理员信息转换的用户对象
                    log.info("Admin login successful for AdminID: {} (user record not found)", adminId);
                    return convertAdminToUserResponse(admin);
                }
            } else {
                log.warn("Admin login failed for AdminID: {} - Password mismatch", adminId);
            }
        } else {
            log.warn("Admin login failed for AdminID: {} - Admin not found", adminId);
        }
        return null;
    }

    /**
     * 普通用户登录：直接查询用户表
     */
    private UserResponse regularUserLogin(String userId, String password) {
        Optional<User> userOptional = userRepository.findByUserId(userId);

        if (userOptional.isPresent()) {
            User user = userOptional.get();
            String encryptedPassword = sha256(password);
            
            if (user.getPassword().equals(encryptedPassword)) {
                log.info("Login successful for user: {}", user.getUserId());
                UserResponse response = new UserResponse(user);
                // 根据 userId 前缀设置角色
                if (userId.startsWith("S")) {
                    response.setRole("student");
                } else if (userId.startsWith("T")) {
                    response.setRole("teacher");
                }
                return response;
            } else {
                log.warn("Login failed for UserID: {} - Password mismatch", userId);
            }
        } else {
            log.warn("Login failed for UserID: {} - User not found", userId);
        }
        return null;
    }

    /**
     * 将医生对象转换为 UserResponse 对象
     */
    private UserResponse convertDoctorToUserResponse(Doctor doctor) {
        UserResponse response = new UserResponse();
        response.setUserId(doctor.getDoctorId());
        response.setSchoolId(doctor.getDoctorId());
        response.setName(doctor.getName());
        response.setRole("doctor"); // 设置角色为医生
        response.setGender(doctor.getGender() != null ? doctor.getGender().name() : null);
        response.setPhone(doctor.getPhone());
        response.setBirthday(doctor.getBirthday());
        response.setCreatedAt(doctor.getCreateTime());
        return response;
    }

    /**
     * 将管理员对象转换为 UserResponse 对象
     */
    private UserResponse convertAdminToUserResponse(Admin admin) {
        UserResponse response = new UserResponse();
        response.setUserId(admin.getAdminId());
        response.setSchoolId(admin.getAdminId());
        response.setName(admin.getName());
        response.setRole("admin"); // 设置角色为管理员
        response.setGender(admin.getGender() != null ? admin.getGender().name() : null);
        response.setPhone(admin.getPhone());
        response.setBirthday(admin.getBirthday());
        response.setCreatedAt(admin.getCreateTime());
        return response;
    }

    /**
     * SHA2-256 加密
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

    public User findById(String userId) {
        return userRepository.findByUserId(userId).orElse(null);
    }

    public User updateUser(User user) {
        return userRepository.save(user);
    }

    public boolean existsByUserId(String userId) {
        return userRepository.existsByUserId(userId);
    }
}