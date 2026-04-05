package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Payment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * 缴费记录数据访问层
 */
@Repository
public interface PaymentRepository extends JpaRepository<Payment, Integer> {

    /**
     * 根据患者ID查询缴费记录
     */
    List<Payment> findByPatientIdOrderByCreateTimeDesc(String patientId);

    /**
     * 根据患者ID和状态查询缴费记录
     */
    List<Payment> findByPatientIdAndStatusOrderByCreateTimeDesc(String patientId, Payment.PaymentStatus status);

    /**
     * 根据病历ID查询缴费记录
     */
    List<Payment> findByRecordId(Integer recordId);

    /**
     * 统计患者的未缴费总金额
     */
    @Query("SELECT SUM(p.totalAmount) FROM Payment p WHERE p.patientId = :patientId AND p.status = 'unpaid'")
    Double sumUnpaidAmountByPatientId(@Param("patientId") String patientId);

    /**
     * 统计患者的未缴费记录数
     */
    long countByPatientIdAndStatus(String patientId, Payment.PaymentStatus status);

    /**
     * 批量更新缴费状态为已缴费
     */
    @Modifying
    @Query("UPDATE Payment p SET p.status = 'paid', p.payTime = CURRENT_TIMESTAMP WHERE p.paymentId IN :paymentIds")
    int batchPayByIds(@Param("paymentIds") List<Integer> paymentIds);

    /**
     * 查询所有未缴费记录
     */
    List<Payment> findByStatusOrderByCreateTimeDesc(Payment.PaymentStatus status);
}
