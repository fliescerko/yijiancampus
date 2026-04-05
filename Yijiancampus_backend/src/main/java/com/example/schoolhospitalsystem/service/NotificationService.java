package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.Notification;
import com.example.schoolhospitalsystem.repository.NotificationRepository;
import jakarta.transaction.Transactional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;

@Service
public class NotificationService {
    private static final Logger logger = LoggerFactory.getLogger(NotificationService.class);

    @Autowired
    private NotificationRepository notificationRepository;

    public List<Notification> findVisibleNotifications(String userId, String role) {
        logger.info("Finding visible notifications for user: {}, role: {}", userId, role);

        if ("student".equals(role) || "teacher".equals(role)) {
            // final 类型的通知对所有用户可见
            List<Notification> finalNotifications = notificationRepository.findByType("final");
            // 特定用户的通知
            List<Notification> userNotifications = notificationRepository.findByUserId(userId);
            return Stream.concat(finalNotifications.stream(), userNotifications.stream())
                    .distinct()
                    .collect(Collectors.toList());
        } else if ("doctor".equals(role)) {
            // final 类型的通知对所有用户可见
            List<Notification> finalNotifications = notificationRepository.findByType("final");
            // 医生的特定通知
            List<Notification> userNotifications = notificationRepository.findByUserId(userId);
            return Stream.concat(finalNotifications.stream(), userNotifications.stream())
                    .distinct()
                    .collect(Collectors.toList());
        } else if ("admin".equals(role)) {
            // 管理员只查看全局的 final 通知
            return notificationRepository.findByType("final");
        } else {
            // 其他角色查看所有通知
            return notificationRepository.findAllByOrderByCreatedAtDesc();
        }
    }

    @Transactional
    public Notification createNotification(String userId, String title, String content, String type) {
        logger.info("Creating notification for user: {}", userId);

        Notification notification = new Notification();
        notification.setUserId(userId);
        notification.setTitle(title);
        notification.setContent(content);
        notification.setType(type);
        notification.setIsRead(false);
        notification.setCreatedAt(LocalDateTime.now());

        return notificationRepository.save(notification);
    }

    public Notification saveNotification(Notification notification) {
        logger.info("Saving notification: {}", notification);
        notification.setCreatedAt(LocalDateTime.now());
        return notificationRepository.save(notification);
    }

    public List<Notification> findAllNotifications() {
        return notificationRepository.findAllByOrderByCreatedAtDesc();
    }

    @Transactional
    public void deleteNotification(Integer id) {
        logger.info("Deleting notification with ID: {}", id);
        if (notificationRepository.existsById(id)) {
            notificationRepository.deleteById(id);
        } else {
            logger.warn("Notification with ID {} not found", id);
            throw new IllegalArgumentException("通知不存在");
        }
    }

    @Transactional
    public void markAsRead(Integer notificationId) {
        notificationRepository.findById(notificationId).ifPresent(notification -> {
            notification.setIsRead(true);
            notificationRepository.save(notification);
            logger.info("Marked notification {} as read", notificationId);
        });
    }

    public List<Notification> getUnreadNotifications(String userId) {
        return notificationRepository.findByUserIdAndIsRead(userId, false);
    }
}