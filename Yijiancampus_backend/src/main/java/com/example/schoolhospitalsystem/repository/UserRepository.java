package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, String> {
    Optional<User> findByUserId(String userId);
    boolean existsByUserId(String userId);
    List<User> findByUserIdIn(List<String> userIds);
    List<User> findByRole(User.UserRole role);
    Optional<User> findByUserIdAndPassword(String userId, String password);
}
