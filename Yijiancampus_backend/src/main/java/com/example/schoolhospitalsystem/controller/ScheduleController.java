package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.model.Doctor;
import com.example.schoolhospitalsystem.model.Schedule;
import com.example.schoolhospitalsystem.model.User;
import com.example.schoolhospitalsystem.repository.AppointmentRepository;
import com.example.schoolhospitalsystem.service.DoctorService;
import com.example.schoolhospitalsystem.service.ScheduleService;
import com.example.schoolhospitalsystem.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/schedules")
public class ScheduleController {

    @Autowired
    private ScheduleService scheduleService;
    
    @Autowired
    private AppointmentRepository appointmentRepository;
    
    @Autowired
    private DoctorService doctorService;
    
    @Autowired
    private UserService userService;
    
    // 计算排班的剩余号源 - 使用动态计算，不依赖数据库字段
    private void calculateRemainingAppointments(Schedule schedule) {
        if (schedule != null && schedule.getMaxAppointments() != null) {
            // 统计该排班下的有效预约数量（pending 状态的预约）
            Integer bookedAppointments = appointmentRepository.countByScheduleIdAndStatusPending(schedule.getScheduleId());
            Integer remaining = schedule.getMaxAppointments() - bookedAppointments;
            
            // 确保剩余号源不会超过最大号源，也不会小于 0
            if (remaining > schedule.getMaxAppointments()) {
                remaining = schedule.getMaxAppointments();
            }
            if (remaining < 0) {
                remaining = 0;
            }
            
            schedule.setRemainingAppointments(remaining);
        }
    }
    
    // 批量计算剩余号源
    private void calculateRemainingAppointments(List<Schedule> schedules) {
        if (schedules != null) {
            for (Schedule schedule : schedules) {
                calculateRemainingAppointments(schedule);
            }
        }
    }

    @GetMapping
    public List<Schedule> getAllSchedules() {
        List<Schedule> schedules = scheduleService.getAllSchedules();
        calculateRemainingAppointments(schedules);
        
        // 为每个排班加载医生信息
        for (Schedule schedule : schedules) {
            if (schedule.getDoctorId() != null) {
                try {
                    // 先尝试通过 doctorId 查找 Doctor 对象
                    Doctor doctor = doctorService.getDoctorById(schedule.getDoctorId()).orElse(null);
                    if (doctor != null) {
                        schedule.setDoctorName(doctor.getName());
                        System.out.println("找到医生：" + doctor.getName() + " for schedule: " + schedule.getScheduleId());
                    } else {
                        // 如果找不到 Doctor，尝试查找 User
                        User user = userService.findById(schedule.getDoctorId());
                        if (user != null) {
                            schedule.setDoctorName(user.getName());
                            System.out.println("找到用户作为医生：" + user.getName() + " for schedule: " + schedule.getScheduleId());
                        } else {
                            System.out.println("未找到医生信息，doctorId: " + schedule.getDoctorId());
                        }
                    }
                } catch (Exception e) {
                    System.out.println("加载医生信息失败：" + e.getMessage());
                }
            }
        }
        
        return schedules;
    }

    @GetMapping("/upcoming")
    public List<Schedule> getUpcomingSchedules() {
        List<Schedule> schedules = scheduleService.getUpcomingSchedules();
        calculateRemainingAppointments(schedules);
        
        // 为每个排班加载医生信息
        for (Schedule schedule : schedules) {
            if (schedule.getDoctorId() != null) {
                try {
                    // 先尝试通过 doctorId 查找 Doctor 对象
                    Doctor doctor = doctorService.getDoctorById(schedule.getDoctorId()).orElse(null);
                    if (doctor != null) {
                        schedule.setDoctorName(doctor.getName());
                        System.out.println("找到医生：" + doctor.getName() + " for schedule: " + schedule.getScheduleId());
                    } else {
                        // 如果找不到 Doctor，尝试查找 User
                        User user = userService.findById(schedule.getDoctorId());
                        if (user != null) {
                            schedule.setDoctorName(user.getName());
                            System.out.println("找到用户作为医生：" + user.getName() + " for schedule: " + schedule.getScheduleId());
                        } else {
                            System.out.println("未找到医生信息，doctorId: " + schedule.getDoctorId());
                        }
                    }
                } catch (Exception e) {
                    System.out.println("加载医生信息失败：" + e.getMessage());
                }
            }
        }
        
        return schedules;
    }

    @GetMapping("/doctor/{doctorId}/upcoming")
    public List<Schedule> getUpcomingSchedulesByDoctorId(@PathVariable String doctorId) {
        System.out.println("=== 开始查询医生 " + doctorId + " 的未来排班 ===");
        List<Schedule> schedules = scheduleService.getUpcomingSchedulesByDoctorId(doctorId);
        System.out.println("找到 " + schedules.size() + " 条未来排班");
        calculateRemainingAppointments(schedules);
        return schedules;
    }

    @GetMapping("/doctor/{doctorId}")
    public List<Schedule> getSchedulesByDoctorId(@PathVariable String doctorId) {
        List<Schedule> schedules = scheduleService.getSchedulesByDoctorId(doctorId);
        calculateRemainingAppointments(schedules);
        return schedules;
    }

    @GetMapping("/doctor/{doctorId}/range")
    public List<Schedule> getSchedulesByDoctorIdAndDateRange(
            @PathVariable String doctorId,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate startDate,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate endDate) {
        List<Schedule> schedules = scheduleService.getSchedulesByDoctorIdAndDateRange(doctorId, startDate, endDate);
        calculateRemainingAppointments(schedules);
        return schedules;
    }

    @GetMapping("/available")
    public List<Schedule> getAvailableSchedules() {
        List<Schedule> schedules = scheduleService.getAvailableSchedules();
        calculateRemainingAppointments(schedules);
        return schedules;
    }

    @GetMapping("/{scheduleId}")
    public ResponseEntity<Schedule> getScheduleById(@PathVariable Integer scheduleId) {
        return scheduleService.getScheduleById(scheduleId)
                .map(schedule -> {
                    calculateRemainingAppointments(schedule);
                    return ResponseEntity.ok(schedule);
                })
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Schedule> createSchedule(@RequestBody Schedule schedule) {
        try {
            Schedule savedSchedule = scheduleService.saveSchedule(schedule);
            return ResponseEntity.ok(savedSchedule);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    @PutMapping("/{scheduleId}")
    public ResponseEntity<Schedule> updateSchedule(
            @PathVariable Integer scheduleId,
            @RequestBody Schedule schedule) {
        try {
            if (!scheduleService.getScheduleById(scheduleId).isPresent()) {
                return ResponseEntity.notFound().build();
            }
            schedule.setScheduleId(scheduleId);
            Schedule savedSchedule = scheduleService.saveSchedule(schedule);
            return ResponseEntity.ok(savedSchedule);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    @DeleteMapping("/{scheduleId}")
    public ResponseEntity<?> deleteSchedule(@PathVariable Integer scheduleId) {
        try {
            scheduleService.deleteSchedule(scheduleId);
            return ResponseEntity.ok("排班删除成功");
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("排班删除失败");
        }
    }
}
