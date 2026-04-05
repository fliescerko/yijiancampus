package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Feedback;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FeedbackRepository extends JpaRepository<Feedback, Integer> {

    List<Feedback> findByUserId(String userId);
    
    List<Feedback> findByStatus(String status);
    
    List<Feedback> findByType(String type);
    
    @Query("SELECT COUNT(f) FROM Feedback f WHERE f.status = 'pending'")
    Long countPendingFeedback();
    
    @Query("SELECT COUNT(f) FROM Feedback f WHERE f.status = 'resolved'")
    Long countResolvedFeedback();
    
    @Query("SELECT f.type, COUNT(f) FROM Feedback f GROUP BY f.type")
    List<Object[]> countByType();
}