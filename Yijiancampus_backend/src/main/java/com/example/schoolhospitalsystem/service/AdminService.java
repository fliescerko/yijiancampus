package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.Admin;
import com.example.schoolhospitalsystem.repository.AdminRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class AdminService {
    
    @Autowired
    private AdminRepository adminRepository;
    
    public Optional<Admin> findById(String adminId) {
        return adminRepository.findByAdminId(adminId);
    }
    
    public Admin save(Admin admin) {
        return adminRepository.save(admin);
    }
}
