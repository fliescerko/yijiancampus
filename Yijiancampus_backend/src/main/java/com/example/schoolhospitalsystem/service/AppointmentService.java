package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.Appointment;
import com.example.schoolhospitalsystem.model.Schedule;
import com.example.schoolhospitalsystem.repository.AppointmentRepository;
import com.example.schoolhospitalsystem.repository.ScheduleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class AppointmentService {

    @Autowired
    private AppointmentRepository appointmentRepository;
    
    @Autowired
    private ScheduleRepository scheduleRepository;

    /**
     * 创建预约并减少排班号源
     * 在一个事务中同时完成预约创建和号源减少
     * @param appointment 预约信息
     * @return 创建的预约
     */
    @Transactional
    public Appointment createAppointmentWithQuotaDeduction(Appointment appointment) {
        // 1. 检查是否有排班信息
        if (appointment.getScheduleId() == null) {
            throw new RuntimeException("预约必须关联排班信息才能进行号源管理");
        }
        
        // 2. 查询排班信息
        Schedule schedule = scheduleRepository.findById(appointment.getScheduleId())
                .orElseThrow(() -> new RuntimeException("排班信息不存在，scheduleId: " + appointment.getScheduleId()));
        
        // 3. 检查剩余号源（使用动态计算）
        Integer bookedAppointments = appointmentRepository.countByScheduleIdAndStatus(schedule.getScheduleId(), Appointment.AppointmentStatus.pending);
        Integer remaining = schedule.getMaxAppointments() - bookedAppointments;
        
        if (remaining <= 0) {
            throw new RuntimeException("该排班已无剩余号源，无法预约");
        }
        
        // 4. 保存预约（不需要手动减少号源，由 ScheduleController 动态计算）
        appointment.setStatus(Appointment.AppointmentStatus.pending);
        Appointment savedAppointment = appointmentRepository.save(appointment);
        
        System.out.println("预约创建成功，appointmentId: " + savedAppointment.getAppointmentId() + 
                         ", 关联排班: " + schedule.getScheduleId() + 
                         ", 当前已预约数: " + (bookedAppointments + 1));
        
        return savedAppointment;
    }

    public Appointment saveAppointment(Appointment appointment) {
        return appointmentRepository.save(appointment);
    }

    public Appointment findById(Integer id) {
        return appointmentRepository.findById(id).orElse(null);
    }

    public void save(Appointment appointment) {
        appointmentRepository.save(appointment);
    }

    public List<Appointment> getAppointmentsByPatientId(String patientId) {
        return appointmentRepository.findByPatientId(patientId);
    }

    public List<Appointment> getAppointmentsByDoctorId(String doctorId) {
        return appointmentRepository.findByDoctorId(doctorId);
    }

    public List<Appointment> getAppointmentsByStatus(Appointment.AppointmentStatus status) {
        return appointmentRepository.findByStatus(status);
    }

    public List<Appointment> getAppointmentsBetweenDates(LocalDateTime start, LocalDateTime end) {
        return appointmentRepository.findByAppointmentTimeBetween(start, end);
    }
    
    // 获取医生未来且状态为 pending 的预约（业务推荐）
    public List<Appointment> getUpcomingPendingAppointmentsByDoctorId(String doctorId) {
        // 只查询状态为 available 的排班对应的预约
        return appointmentRepository.findByDoctorIdAndAppointmentTimeAfterAndStatus(
            doctorId, LocalDateTime.now(), Appointment.AppointmentStatus.pending);
    }
    
    // 获取医生未来所有预约（不限制状态）
    public List<Appointment> getUpcomingAppointmentsByDoctorId(String doctorId) {
        return appointmentRepository.findByDoctorIdAndAppointmentTimeAfter(doctorId, LocalDateTime.now());
    }
    
    // 获取医生历史预约（已完成、已取消、过期未处理的）
    public List<Appointment> getHistoricalAppointmentsByDoctorId(String doctorId) {
        return appointmentRepository.findByDoctorIdAndAppointmentTimeBefore(
            doctorId, LocalDateTime.now());
    }
    
    // 获取患者未来预约
    public List<Appointment> getUpcomingAppointmentsByPatientId(String patientId) {
        return appointmentRepository.findByPatientIdAndAppointmentTimeAfter(patientId, LocalDateTime.now());
    }

    @Transactional
    public Appointment updateAppointmentStatus(Integer appointmentId, Appointment.AppointmentStatus status) {
        Appointment appointment = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new RuntimeException("Appointment not found"));
        appointment.setStatus(status);
        return appointmentRepository.save(appointment);
    }

    @Transactional
    public void deleteAppointment(Integer appointmentId) {
        appointmentRepository.deleteById(appointmentId);
    }

    /**
     * 取消预约并自动释放号源
     * 在一个事务中同时完成预约状态更新和排班号源释放
     * @param appointmentId 预约ID
     * @return 取消成功返回true，否则返回false
     */
    @Transactional
    public boolean cancelAppointmentWithQuotaRelease(Integer appointmentId) {
        // 1. 查询预约记录
        Appointment appointment = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new RuntimeException("预约不存在，appointmentId: " + appointmentId));
        
        // 2. 检查预约状态，只有pending状态的预约可以取消
        if (appointment.getStatus() != Appointment.AppointmentStatus.pending) {
            throw new RuntimeException("当前状态不允许取消预约，预约状态: " + appointment.getStatus());
        }
        
        // 3. 检查是否有对应的排班信息
        if (appointment.getScheduleId() == null) {
            throw new RuntimeException("该预约没有关联的排班信息，无法释放号源");
        }
        
        // 4. 查询对应的排班信息
        Schedule schedule = scheduleRepository.findById(appointment.getScheduleId())
                .orElseThrow(() -> new RuntimeException("排班信息不存在，scheduleId: " + appointment.getScheduleId()));
        
        // 5. 更新预约状态为已取消
        appointment.setStatus(Appointment.AppointmentStatus.cancelled);
        appointmentRepository.save(appointment);
        
        // 6. 号源会自动释放（因为 cancelled 状态的预约不计入剩余号源计算）
        System.out.println("预约取消成功，appointmentId: " + appointmentId + 
                         ", 关联排班: " + schedule.getScheduleId() + 
                         ", 医生: " + appointment.getDoctorId() + 
                         ", 号源已自动释放");
        
        return true;
    }
}