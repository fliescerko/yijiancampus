package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.model.Feedback;
import com.example.schoolhospitalsystem.service.FeedbackService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/feedback")
public class FeedbackController {

    @Autowired
    private FeedbackService feedbackService;

    // 学生提交投诉建议
    @PostMapping
    public ResponseEntity<?> submitFeedback(@RequestBody Feedback feedback) {
        try {
            feedback.setCreateTime(LocalDateTime.now());
            feedback.setUpdateTime(LocalDateTime.now());
            feedback.setStatus("pending");

            Feedback savedFeedback = feedbackService.save(feedback);
            return ResponseEntity.ok(savedFeedback);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "提交反馈失败"));
        }
    }

    // 学生查看自己的投诉建议
    @GetMapping("/user/{userId}")
    public ResponseEntity<List<Feedback>> getUserFeedback(@PathVariable String userId) {
        try {
            List<Feedback> feedbackList = feedbackService.findByUserId(userId);
            return ResponseEntity.ok(feedbackList);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    // 管理员查看所有投诉建议
    @GetMapping("/admin")
    public ResponseEntity<List<Feedback>> getAllFeedback() {
        try {
            List<Feedback> feedbackList = feedbackService.findAll();
            return ResponseEntity.ok(feedbackList);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    // 管理员回复投诉建议
    @PutMapping("/{feedbackId}/reply")
    public ResponseEntity<?> replyFeedback(@PathVariable Integer feedbackId, @RequestBody Map<String, String> request) {
        try {
            Feedback feedback = feedbackService.findById(feedbackId);
            if (feedback == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("error", "反馈记录不存在"));
            }

            String reply = request.get("reply");
            String status = request.get("status");

            feedback.setAdminReply(reply);
            if (status != null) {
                feedback.setStatus(status);
            }
            feedback.setUpdateTime(LocalDateTime.now());

            Feedback updatedFeedback = feedbackService.save(feedback);
            return ResponseEntity.ok(updatedFeedback);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "回复反馈失败"));
        }
    }

    // 管理员更新反馈状态
    @PutMapping("/{feedbackId}/status")
    public ResponseEntity<?> updateFeedbackStatus(@PathVariable Integer feedbackId, @RequestBody Map<String, String> request) {
        try {
            Feedback feedback = feedbackService.findById(feedbackId);
            if (feedback == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("error", "反馈记录不存在"));
            }

            String status = request.get("status");
            feedback.setStatus(status);
            feedback.setUpdateTime(LocalDateTime.now());

            Feedback updatedFeedback = feedbackService.save(feedback);
            return ResponseEntity.ok(updatedFeedback);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "更新状态失败"));
        }
    }

    // 获取统计数据（用于管理员仪表板）
    @GetMapping("/stats")
    public ResponseEntity<Map<String, Object>> getFeedbackStats() {
        try {
            Map<String, Object> stats = feedbackService.getFeedbackStats();
            return ResponseEntity.ok(stats);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
}