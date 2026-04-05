package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.Feedback;
import com.example.schoolhospitalsystem.repository.FeedbackRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class FeedbackService {

    @Autowired
    private FeedbackRepository feedbackRepository;

    public List<Feedback> findAll() {
        return feedbackRepository.findAll();
    }

    public Feedback findById(Integer feedbackId) {
        return feedbackRepository.findById(feedbackId).orElse(null);
    }

    public List<Feedback> findByUserId(String userId) {
        return feedbackRepository.findByUserId(userId);
    }

    public Feedback save(Feedback feedback) {
        return feedbackRepository.save(feedback);
    }

    public void deleteById(Integer feedbackId) {
        feedbackRepository.deleteById(feedbackId);
    }

    public Map<String, Object> getFeedbackStats() {
        Map<String, Object> stats = new HashMap<>();
        
        Long pendingCount = feedbackRepository.countPendingFeedback();
        Long resolvedCount = feedbackRepository.countResolvedFeedback();
        List<Object[]> typeCounts = feedbackRepository.countByType();
        
        stats.put("pendingCount", pendingCount != null ? pendingCount : 0);
        stats.put("resolvedCount", resolvedCount != null ? resolvedCount : 0);
        stats.put("totalCount", (pendingCount != null ? pendingCount : 0) + (resolvedCount != null ? resolvedCount : 0));
        
        Map<String, Long> typeStats = new HashMap<>();
        if (typeCounts != null) {
            for (Object[] result : typeCounts) {
                typeStats.put((String) result[0], (Long) result[1]);
            }
        }
        stats.put("typeStats", typeStats);
        
        return stats;
    }
}