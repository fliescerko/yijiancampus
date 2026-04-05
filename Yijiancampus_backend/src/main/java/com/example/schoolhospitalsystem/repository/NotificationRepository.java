package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Notification;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface NotificationRepository extends JpaRepository<Notification, Integer> {
    List<Notification> findByUserId(String userId);
    List<Notification> findByType(String type);
    List<Notification> findByUserIdAndType(String userId, String type);
    List<Notification> findByIsRead(Boolean isRead);
    List<Notification> findByUserIdAndIsRead(String userId, Boolean isRead);
    List<Notification> findAllByOrderByCreatedAtDesc();
}