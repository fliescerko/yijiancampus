package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Admin;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface AdminRepository extends JpaRepository<Admin, String> {
    Optional<Admin> findByAdminId(String adminId);
    boolean existsByAdminId(String adminId);
    Optional<Admin> findByAdminIdAndPassword(String adminId, String password);
}