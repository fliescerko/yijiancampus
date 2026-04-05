package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.model.Payment;
import com.example.schoolhospitalsystem.repository.PaymentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.*;

/**
 * 缴费管理控制器（仅对学生和教师开放）
 */
@RestController
@RequestMapping("/api/payments")
@CrossOrigin(origins = "*")
public class PaymentController {

    @Autowired
    private PaymentRepository paymentRepository;

    /**
     * 检查用户角色是否允许访问缴费功能
     * 只有学生（student）和教师（teacher）可以使用
     */
    private boolean isAllowedRole(String role) {
        return "student".equals(role) || "teacher".equals(role);
    }

    /**
     * 验证用户角色，如果不允许则抛出异常
     */
    private void validateUserRole(String role) throws Exception {
        if (role == null || role.isEmpty()) {
            throw new Exception("用户角色为空");
        }
        if (!isAllowedRole(role)) {
            throw new Exception("权限不足：只有学生和教师可以使用缴费功能（当前角色：" + role + "）");
        }
    }

    /**
     * 获取患者的所有缴费记录
     */
    @GetMapping("/patient/{patientId}")
    public ResponseEntity<?> getPaymentsByPatient(
            @PathVariable String patientId,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            List<Payment> payments = paymentRepository.findByPatientIdOrderByCreateTimeDesc(patientId);
            return ResponseEntity.ok(new ApiResponse(true, "查询成功", payments));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "查询失败：" + e.getMessage(), null));
        }
    }

    /**
     * 获取患者的未缴费记录
     */
    @GetMapping("/patient/{patientId}/unpaid")
    public ResponseEntity<?> getUnpaidPayments(
            @PathVariable String patientId,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            List<Payment> payments = paymentRepository.findByPatientIdAndStatusOrderByCreateTimeDesc(
                    patientId, Payment.PaymentStatus.unpaid);
            
            // 计算未缴费总额
            Double totalUnpaid = paymentRepository.sumUnpaidAmountByPatientId(patientId);
            if (totalUnpaid == null) totalUnpaid = 0.0;
            
            Map<String, Object> result = new HashMap<>();
            result.put("payments", payments);
            result.put("totalUnpaid", totalUnpaid);
            result.put("count", payments.size());
            
            return ResponseEntity.ok(new ApiResponse(true, "查询成功", result));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "查询失败: " + e.getMessage(), null));
        }
    }

    /**
     * 获取缴费详情
     */
    @GetMapping("/{paymentId}")
    public ResponseEntity<?> getPaymentById(
            @PathVariable Integer paymentId,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            Optional<Payment> payment = paymentRepository.findById(paymentId);
            if (payment.isPresent()) {
                return ResponseEntity.ok(new ApiResponse(true, "查询成功", payment.get()));
            } else {
                return ResponseEntity.notFound().build();
            }
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "查询失败: " + e.getMessage(), null));
        }
    }

    /**
     * 创建缴费记录
     */
    @PostMapping
    public ResponseEntity<?> createPayment(
            @RequestBody Payment payment,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            payment.setStatus(Payment.PaymentStatus.unpaid);
            payment.setCreateTime(LocalDateTime.now());
            payment.calculateTotalAmount();
            
            Payment saved = paymentRepository.save(payment);
            return ResponseEntity.ok(new ApiResponse(true, "创建成功", saved));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "创建失败: " + e.getMessage(), null));
        }
    }

    /**
     * 单条缴费
     */
    @PostMapping("/{paymentId}/pay")
    public ResponseEntity<?> payPayment(
            @PathVariable Integer paymentId,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            Optional<Payment> optional = paymentRepository.findById(paymentId);
            if (!optional.isPresent()) {
                return ResponseEntity.notFound().build();
            }
            
            Payment payment = optional.get();
            if (payment.getStatus() == Payment.PaymentStatus.paid) {
                return ResponseEntity.badRequest().body(new ApiResponse(false, "该记录已缴费", null));
            }
            
            payment.markAsPaid();
            Payment saved = paymentRepository.save(payment);
            return ResponseEntity.ok(new ApiResponse(true, "缴费成功", saved));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "缴费失败: " + e.getMessage(), null));
        }
    }

    /**
     * 批量缴费
     */
    @PostMapping("/batch-pay")
    public ResponseEntity<?> batchPay(
            @RequestBody BatchPayRequest request,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            if (request.getPaymentIds() == null || request.getPaymentIds().isEmpty()) {
                return ResponseEntity.badRequest().body(new ApiResponse(false, "请选择要缴费的记录", null));
            }
            
            int updated = paymentRepository.batchPayByIds(request.getPaymentIds());
            return ResponseEntity.ok(new ApiResponse(true, "成功缴费 " + updated + " 条记录", updated));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "缴费失败: " + e.getMessage(), null));
        }
    }

    /**
     * 取消缴费记录
     */
    @PostMapping("/{paymentId}/cancel")
    public ResponseEntity<?> cancelPayment(
            @PathVariable Integer paymentId,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            Optional<Payment> optional = paymentRepository.findById(paymentId);
            if (!optional.isPresent()) {
                return ResponseEntity.notFound().build();
            }
            
            Payment payment = optional.get();
            if (payment.getStatus() == Payment.PaymentStatus.paid) {
                return ResponseEntity.badRequest().body(new ApiResponse(false, "已缴费记录不能取消", null));
            }
            
            payment.setStatus(Payment.PaymentStatus.cancelled);
            Payment saved = paymentRepository.save(payment);
            return ResponseEntity.ok(new ApiResponse(true, "取消成功", saved));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "取消失败: " + e.getMessage(), null));
        }
    }

    /**
     * 获取缴费统计
     */
    @GetMapping("/patient/{patientId}/statistics")
    public ResponseEntity<?> getPaymentStatistics(
            @PathVariable String patientId,
            @RequestParam(value = "role", required = false) String role) {
        try {
            // 验证用户角色
            validateUserRole(role);
            
            long unpaidCount = paymentRepository.countByPatientIdAndStatus(patientId, Payment.PaymentStatus.unpaid);
            long paidCount = paymentRepository.countByPatientIdAndStatus(patientId, Payment.PaymentStatus.paid);
            Double totalUnpaid = paymentRepository.sumUnpaidAmountByPatientId(patientId);
            
            if (totalUnpaid == null) totalUnpaid = 0.0;
            
            Map<String, Object> stats = new HashMap<>();
            stats.put("unpaidCount", unpaidCount);
            stats.put("paidCount", paidCount);
            stats.put("totalUnpaid", totalUnpaid);
            
            return ResponseEntity.ok(new ApiResponse(true, "查询成功", stats));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(new ApiResponse(false, "查询失败: " + e.getMessage(), null));
        }
    }

    // 请求/响应类
    public static class BatchPayRequest {
        private List<Integer> paymentIds;

        public List<Integer> getPaymentIds() {
            return paymentIds;
        }

        public void setPaymentIds(List<Integer> paymentIds) {
            this.paymentIds = paymentIds;
        }
    }

    public static class ApiResponse {
        private boolean success;
        private String message;
        private Object data;

        public ApiResponse(boolean success, String message, Object data) {
            this.success = success;
            this.message = message;
            this.data = data;
        }

        public boolean isSuccess() {
            return success;
        }

        public void setSuccess(boolean success) {
            this.success = success;
        }

        public String getMessage() {
            return message;
        }

        public void setMessage(String message) {
            this.message = message;
        }

        public Object getData() {
            return data;
        }

        public void setData(Object data) {
            this.data = data;
        }
    }
}
