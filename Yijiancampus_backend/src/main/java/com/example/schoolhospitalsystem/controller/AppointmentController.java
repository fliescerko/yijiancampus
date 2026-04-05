package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.dto.DoctorAppointmentViewDTO;
import com.example.schoolhospitalsystem.model.Appointment;
import com.example.schoolhospitalsystem.model.MedicalRecord;
import com.example.schoolhospitalsystem.model.Schedule;
import com.example.schoolhospitalsystem.model.User;
import com.example.schoolhospitalsystem.service.AppointmentService;
import com.example.schoolhospitalsystem.service.ScheduleService;
import com.example.schoolhospitalsystem.service.NotificationService;
import com.example.schoolhospitalsystem.service.DoctorService;
import com.example.schoolhospitalsystem.service.UserService;
import com.example.schoolhospitalsystem.model.Doctor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/appointments")
public class AppointmentController {

    private final AppointmentService appointmentService;
    private final ScheduleService scheduleService;
    private final NotificationService notificationService;
    private final DoctorService doctorService;
    private final UserService userService;

    public AppointmentController(AppointmentService appointmentService, ScheduleService scheduleService, NotificationService notificationService, DoctorService doctorService, UserService userService) {
        this.appointmentService = appointmentService;
        this.scheduleService = scheduleService;
        this.notificationService = notificationService;
        this.doctorService = doctorService;
        this.userService = userService;
    }

    // 填充医生信息到预约列表中
    private void enrichAppointmentsWithDoctorInfo(List<Appointment> appointments) {
        for (Appointment appointment : appointments) {
            if (appointment.getDoctorId() != null) {
                try {
                    Doctor doctor = doctorService.getDoctorById(appointment.getDoctorId())
                            .orElse(null);
                    if (doctor != null) {
                        appointment.setDoctorName(doctor.getName());
                        appointment.setDoctorTitle(doctor.getTitle());
                        // 获取科室信息（从 department 表查询）
                        String department = doctorService.getDoctorDepartment(appointment.getDoctorId());
                        appointment.setDepartment(department);
                    } else {
                        appointment.setDoctorName("未知医生");
                        appointment.setDoctorTitle("");
                        appointment.setDepartment("");
                    }
                } catch (Exception e) {
                    System.out.println("获取医生信息失败：" + e.getMessage());
                    appointment.setDoctorName("未知医生");
                    appointment.setDoctorTitle("");
                    appointment.setDepartment("");
                }
            }
        }
    }

    @PostMapping("/create")
    public ResponseEntity<Appointment> createAppointment(@RequestBody Appointment appointment) {
        // 支持两种方式创建预约：
        // 1. 直接提供 doctorId 和 appointmentTime
        // 2. 提供 scheduleId，从排班信息中获取 doctorId 和 appointmentTime
        
        System.out.println("=== 接收到预约创建请求 ===");
        System.out.println("patientId: " + appointment.getPatientId());
        System.out.println("scheduleId: " + appointment.getScheduleId());
        
        if (appointment.getPatientId() == null) {
            System.out.println("错误：patientId 为 null");
            return ResponseEntity.badRequest().body(null);
        }
        
        // 如果提供了 scheduleId，从排班信息中获取 doctorId 和 appointmentTime
        if (appointment.getScheduleId() != null) {
            try {
                System.out.println("查询排班信息，scheduleId: " + appointment.getScheduleId());
                com.example.schoolhospitalsystem.model.Schedule schedule = 
                    scheduleService.getScheduleById(appointment.getScheduleId())
                        .orElse(null);
                if (schedule != null) {
                    System.out.println("排班信息找到：doctorId=" + schedule.getDoctorId() + ", date=" + schedule.getDate() + ", startTime=" + schedule.getStartTime());
                    appointment.setDoctorId(schedule.getDoctorId());
                    // 组合日期和时间 - 使用 LocalDateTime.of() 方法
                    java.time.LocalDateTime appointmentTime = 
                        java.time.LocalDateTime.of(
                            schedule.getDate(),
                            schedule.getStartTime()
                        );
                    appointment.setAppointmentTime(appointmentTime);
                } else {
                    System.out.println("错误：找不到排班信息，scheduleId: " + appointment.getScheduleId());
                    return ResponseEntity.badRequest().body(null);
                }
            } catch (Exception e) {
                System.out.println("错误：查询排班信息失败 - " + e.getMessage());
                e.printStackTrace();
                return ResponseEntity.badRequest().body(null);
            }
        }
        
        if (appointment.getDoctorId() == null || appointment.getAppointmentTime() == null) {
            System.out.println("错误：doctorId 或 appointmentTime 为 null");
            return ResponseEntity.badRequest().body(null);
        }
        
        try {
            // 使用事务性的预约创建方法，自动减少号源
            Appointment savedAppointment;
            if (appointment.getScheduleId() != null) {
                savedAppointment = appointmentService.createAppointmentWithQuotaDeduction(appointment);
            } else {
                // 如果没有排班信息，使用普通保存方法
                appointment.setStatus(Appointment.AppointmentStatus.pending);
                savedAppointment = appointmentService.saveAppointment(appointment);
            }
            
            // 创建预约成功通知给患者
            try {
                String title = "预约成功通知";
                String content = "您已成功预约 " + savedAppointment.getAppointmentTime().toLocalDate() + 
                               " " + savedAppointment.getAppointmentTime().toLocalTime().withSecond(0).withNano(0) + 
                               " 的门诊号，请按时就诊。";
                notificationService.createNotification(
                    savedAppointment.getPatientId(),
                    title,
                    content,
                    "appointment"
                );
                System.out.println("预约成功通知已创建，患者 ID: " + savedAppointment.getPatientId());
            } catch (Exception e) {
                System.out.println("创建患者通知失败：" + e.getMessage());
                e.printStackTrace();
            }
            
            // 创建预约成功通知给医生
            try {
                String doctorTitle = "新预约通知";
                // 获取患者姓名
                String patientName = "";
                try {
                    com.example.schoolhospitalsystem.model.User patient = userService.findById(savedAppointment.getPatientId());
                    if (patient != null) {
                        patientName = patient.getName();
                    } else {
                        patientName = savedAppointment.getPatientId(); // 如果找不到用户，使用 ID
                    }
                } catch (Exception e) {
                    patientName = savedAppointment.getPatientId(); // 如果出错，使用 ID
                }
                String doctorContent = "患者 " + patientName + " 已预约您的 " + 
                                      savedAppointment.getAppointmentTime().toLocalDate() + " " + 
                                      savedAppointment.getAppointmentTime().toLocalTime().withSecond(0).withNano(0) + 
                                      " 的门诊号。";
                notificationService.createNotification(
                    savedAppointment.getDoctorId(),
                    doctorTitle,
                    doctorContent,
                    "appointment"
                );
                System.out.println("医生预约通知已创建，医生 ID: " + savedAppointment.getDoctorId());
            } catch (Exception e) {
                System.out.println("创建医生通知失败：" + e.getMessage());
                e.printStackTrace();
            }
            
            return ResponseEntity.ok(savedAppointment);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(null);
        }
    }

    @GetMapping("/patient/{patientId}/upcoming")
    public List<Appointment> getUpcomingAppointmentsByPatientId(@PathVariable String patientId) {
        System.out.println("=== 开始查询患者 " + patientId + " 的未来预约 ===");
        List<Appointment> appointments = appointmentService.getUpcomingAppointmentsByPatientId(patientId);
        System.out.println("找到 " + appointments.size() + " 条未来预约");
        enrichAppointmentsWithDoctorInfo(appointments);
        return appointments;
    }

    @GetMapping("/user/{userId}/upcoming")
    public List<Appointment> getUpcomingAppointmentsByUserId(@PathVariable String userId) {
        // userId 就是 patientId
        return getUpcomingAppointmentsByPatientId(userId);
    }

    @GetMapping("/doctor/{doctorId}")
    public List<DoctorAppointmentViewDTO> getAppointmentsByDoctorId(@PathVariable String doctorId) {
        System.out.println("=== 开始查询医生 " + doctorId + " 的预约 ===");
        List<Appointment> appointments = appointmentService.getAppointmentsByDoctorId(doctorId);
        System.out.println("找到 " + appointments.size() + " 条预约");
        
        // 转换为 DoctorAppointmentViewDTO，填充患者信息
        List<DoctorAppointmentViewDTO> dtoList = new ArrayList<>();
        for (Appointment appointment : appointments) {
            try {
                System.out.println("处理预约 ID: " + appointment.getAppointmentId() + ", 患者 ID: " + appointment.getPatientId());
                
                // 获取患者信息
                User patient = null;
                if (appointment.getPatientId() != null) {
                    try {
                        patient = userService.findById(appointment.getPatientId());
                        if (patient != null) {
                            System.out.println("找到患者：" + patient.getName());
                        } else {
                            System.out.println("未找到患者，ID: " + appointment.getPatientId());
                        }
                    } catch (Exception e) {
                        System.out.println("查询患者信息失败：" + e.getMessage());
                        e.printStackTrace();
                    }
                }
                
                // 获取患者历史病历（可选）
                List<MedicalRecord> medicalRecords = new ArrayList<>();
                
                // 创建 DTO
                DoctorAppointmentViewDTO dto = new DoctorAppointmentViewDTO(appointment, patient, medicalRecords);
                dtoList.add(dto);
                System.out.println("成功创建 DTO");
            } catch (Exception e) {
                System.out.println("构建预约 DTO 失败：" + e.getMessage());
                e.printStackTrace();
                // 即使失败也继续处理其他预约
            }
        }
        
        System.out.println("=== 返回 " + dtoList.size() + " 条 DTO ===");
        return dtoList;
    }
    
    // 新的 API：获取医生未来且状态为 pending 的预约（推荐使用）
    @GetMapping("/doctor/{doctorId}/upcoming-pending")
    public List<DoctorAppointmentViewDTO> getUpcomingPendingAppointmentsByDoctorId(@PathVariable String doctorId) {
        System.out.println("=== 开始查询医生 " + doctorId + " 的未来待处理预约 ===");
        List<Appointment> appointments = appointmentService.getUpcomingPendingAppointmentsByDoctorId(doctorId);
        System.out.println("找到 " + appointments.size() + " 条未来待处理预约");
        
        return convertToDoctorAppointmentViewDTO(appointments);
    }
    
    // 新的 API：获取医生未来所有预约
    @GetMapping("/doctor/{doctorId}/upcoming")
    public List<DoctorAppointmentViewDTO> getUpcomingAppointmentsByDoctorId(@PathVariable String doctorId) {
        System.out.println("=== 开始查询医生 " + doctorId + " 的未来预约 ===");
        List<Appointment> appointments = appointmentService.getUpcomingAppointmentsByDoctorId(doctorId);
        System.out.println("找到 " + appointments.size() + " 条未来预约");
        
        return convertToDoctorAppointmentViewDTO(appointments);
    }
    
    // 新的 API：获取医生历史预约
    @GetMapping("/doctor/{doctorId}/historical")
    public List<DoctorAppointmentViewDTO> getHistoricalAppointmentsByDoctorId(@PathVariable String doctorId) {
        System.out.println("=== 开始查询医生 " + doctorId + " 的历史预约 ===");
        List<Appointment> appointments = appointmentService.getHistoricalAppointmentsByDoctorId(doctorId);
        System.out.println("找到 " + appointments.size() + " 条历史预约");
        
        return convertToDoctorAppointmentViewDTO(appointments);
    }
    
    // 通用的转换方法
    private List<DoctorAppointmentViewDTO> convertToDoctorAppointmentViewDTO(List<Appointment> appointments) {
        List<DoctorAppointmentViewDTO> dtoList = new ArrayList<>();
        for (Appointment appointment : appointments) {
            try {
                System.out.println("处理预约 ID: " + appointment.getAppointmentId() + ", 患者 ID: " + appointment.getPatientId());
                
                // 获取患者信息
                User patient = null;
                if (appointment.getPatientId() != null) {
                    try {
                        patient = userService.findById(appointment.getPatientId());
                        if (patient != null) {
                            System.out.println("找到患者：" + patient.getName());
                        } else {
                            System.out.println("未找到患者，ID: " + appointment.getPatientId());
                        }
                    } catch (Exception e) {
                        System.out.println("查询患者信息失败：" + e.getMessage());
                        e.printStackTrace();
                    }
                }
                
                // 获取患者历史病历（可选）
                List<MedicalRecord> medicalRecords = new ArrayList<>();
                
                // 创建 DTO
                DoctorAppointmentViewDTO dto = new DoctorAppointmentViewDTO(appointment, patient, medicalRecords);
                dtoList.add(dto);
                System.out.println("成功创建 DTO");
            } catch (Exception e) {
                System.out.println("构建预约 DTO 失败：" + e.getMessage());
                e.printStackTrace();
            }
        }
        
        System.out.println("=== 返回 " + dtoList.size() + " 条 DTO ===");
        return dtoList;
    }
    
    // 调试接口：查看医生所有预约（不限制时间）
    @GetMapping("/doctor/{doctorId}/debug")
    public List<DoctorAppointmentViewDTO> getDebugAppointmentsByDoctorId(@PathVariable String doctorId) {
        System.out.println("=== 调试查询医生 " + doctorId + " 的所有预约 ===");
        List<Appointment> appointments = appointmentService.getAppointmentsByDoctorId(doctorId);
        System.out.println("找到 " + appointments.size() + " 条预约");
        
        // 输出详细信息
        for (Appointment appointment : appointments) {
            System.out.println("预约ID: " + appointment.getAppointmentId() + 
                ", 患者ID: " + appointment.getPatientId() + 
                ", 时间: " + appointment.getAppointmentTime() + 
                ", 状态: " + appointment.getStatus() + 
                ", 排班ID: " + appointment.getScheduleId());
                
            // 如果有关联的排班，输出排班状态
            if (appointment.getSchedule() != null) {
                System.out.println("  排班状态: " + appointment.getSchedule().getStatus());
            }
        }
        
        return convertToDoctorAppointmentViewDTO(appointments);
    }
    
    // 调试接口：查看医生排班信息
    @GetMapping("/schedules/doctor/{doctorId}/debug")
    public List<Schedule> getDebugSchedulesByDoctorId(@PathVariable String doctorId) {
        System.out.println("=== 调试查询医生 " + doctorId + " 的排班 ===");
        List<Schedule> schedules = scheduleService.getSchedulesByDoctorId(doctorId);
        System.out.println("找到 " + schedules.size() + " 条排班");
        
        for (Schedule schedule : schedules) {
            System.out.println("排班ID: " + schedule.getScheduleId() + 
                ", 日期: " + schedule.getDate() + 
                ", 时间: " + schedule.getStartTime() + "-" + schedule.getEndTime() + 
                ", 状态: " + schedule.getStatus());
        }
        
        return schedules;
    }
    
    // 创建测试预约数据
    @PostMapping("/test/create")
    public ResponseEntity<String> createTestAppointment() {
        try {
            System.out.println("=== 开始创建测试预约 ===");
            
            // 创建测试预约
            Appointment appointment = new Appointment();
            appointment.setPatientId("S20260001"); // 使用存在的学生ID
            appointment.setDoctorId("D20260001");
            appointment.setScheduleId(1060); // 使用您提供的排班ID
            appointment.setAppointmentTime(java.time.LocalDateTime.of(
                java.time.LocalDate.of(2026, 4, 6), // 2026-04-06
                java.time.LocalTime.of(9, 0, 0)    // 09:00:00
            ));
            appointment.setStatus(Appointment.AppointmentStatus.pending);
            appointment.setCreatedAt(java.time.LocalDateTime.now());
            
            Appointment savedAppointment = appointmentService.saveAppointment(appointment);
            
            System.out.println("测试预约创建成功，ID: " + savedAppointment.getAppointmentId());
            return ResponseEntity.ok("测试预约创建成功，ID: " + savedAppointment.getAppointmentId());
            
        } catch (Exception e) {
            System.out.println("创建测试预约失败：" + e.getMessage());
            e.printStackTrace();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body("创建测试预约失败：" + e.getMessage());
        }
    }
    
    // 内部类：用于返回带 Schedule 信息的 DTO
    public static class AppointmentWithScheduleDTO {
        private Appointment appointment;
        private Schedule schedule;
        
        public AppointmentWithScheduleDTO(Appointment appointment, Schedule schedule) {
            this.appointment = appointment;
            this.schedule = schedule;
        }
        
        public Appointment getAppointment() { return appointment; }
        public void setAppointment(Appointment appointment) { this.appointment = appointment; }
        public Schedule getSchedule() { return schedule; }
        public void setSchedule(Schedule schedule) { this.schedule = schedule; }
    }

    @PutMapping("/{appointmentId}/cancel")
    public ResponseEntity<?> cancelAppointment(@PathVariable Integer appointmentId) {
        System.out.println("=== 收到取消预约请求，appointmentId: " + appointmentId + " ===");
        
        try {
            // 使用事务性的取消预约方法，自动释放号源
            boolean success = appointmentService.cancelAppointmentWithQuotaRelease(appointmentId);
            
            if (success) {
                System.out.println("预约取消成功，appointmentId: " + appointmentId);
                
                // 创建取消预约通知
                try {
                    Appointment appointment = appointmentService.findById(appointmentId);
                    if (appointment != null) {
                        String title = "预约取消通知";
                        String content = "您已成功取消 " + appointment.getAppointmentTime().toLocalDate() + 
                                       " " + appointment.getAppointmentTime().toLocalTime().withSecond(0).withNano(0) + 
                                       " 的门诊预约，号源已释放。";
                        notificationService.createNotification(
                            appointment.getPatientId(),
                            title,
                            content,
                            "appointment"
                        );
                        System.out.println("预约取消通知已创建，患者 ID: " + appointment.getPatientId());
                    }
                } catch (Exception e) {
                    System.out.println("创建取消通知失败：" + e.getMessage());
                    // 通知创建失败不影响预约取消成功
                }
                
                return ResponseEntity.ok("预约取消成功，号源已释放");
            } else {
                return ResponseEntity.badRequest().body("取消预约失败");
            }
        } catch (RuntimeException e) {
            System.out.println("取消预约失败：" + e.getMessage());
            return ResponseEntity.badRequest().body(e.getMessage());
        } catch (Exception e) {
            System.out.println("取消预约发生未知错误：" + e.getMessage());
            e.printStackTrace();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("取消预约失败");
        }
    }

    @PutMapping("/{appointmentId}/status")
    public ResponseEntity<?> updateAppointmentStatus(
            @PathVariable Integer appointmentId,
            @RequestBody Map<String, String> request) {

        Appointment appointment = appointmentService.findById(appointmentId);
        if (appointment == null) {
            return ResponseEntity.notFound().build();
        }

        if (!"pending".equals(appointment.getStatus().name())) {
            return ResponseEntity.badRequest().body("只有 pending 状态的预约可以修改");
        }

        try {
            Appointment.AppointmentStatus newStatus = Appointment.AppointmentStatus.valueOf(request.get("status"));
            appointmentService.updateAppointmentStatus(appointmentId, newStatus);
            return ResponseEntity.ok("状态更新成功");
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("状态更新失败");
        }
    }

    @GetMapping("/status/{status}")
    public List<Appointment> getAppointmentsByStatus(@PathVariable String status) {
        try {
            Appointment.AppointmentStatus appointmentStatus = Appointment.AppointmentStatus.valueOf(status);
            return appointmentService.getAppointmentsByStatus(appointmentStatus);
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("Invalid appointment status: " + status);
        }
    }
}