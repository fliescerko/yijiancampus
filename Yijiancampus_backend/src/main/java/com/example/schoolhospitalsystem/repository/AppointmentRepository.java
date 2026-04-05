package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface AppointmentRepository extends JpaRepository<Appointment, Integer> {
    List<Appointment> findByPatientId(String patientId);
    List<Appointment> findByDoctorId(String doctorId);
    List<Appointment> findByPatientIdAndStatus(String patientId, Appointment.AppointmentStatus status);
    List<Appointment> findByDoctorIdAndStatus(String doctorId, Appointment.AppointmentStatus status);
    List<Appointment> findByAppointmentTimeBetween(LocalDateTime start, LocalDateTime end);
    List<Appointment> findByStatus(Appointment.AppointmentStatus status);
    Integer countByPatientId(String patientId);
    Integer countByDoctorId(String doctorId);
    Integer countByScheduleId(Integer scheduleId);
    
    // 统计指定排班下 pending 状态的预约数量
    Integer countByScheduleIdAndStatus(Integer scheduleId, Appointment.AppointmentStatus status);
    
    // 统计指定排班下 pending 状态的预约数量（便捷方法）
    default Integer countByScheduleIdAndStatusPending(Integer scheduleId) {
        return countByScheduleIdAndStatus(scheduleId, Appointment.AppointmentStatus.pending);
    }
    
    // 获取医生未来且状态为 pending 的预约
    List<Appointment> findByDoctorIdAndAppointmentTimeAfterAndStatus(
        String doctorId, 
        LocalDateTime appointmentTime, 
        Appointment.AppointmentStatus status
    );
    
    // 获取医生未来所有预约（不限制状态）
    List<Appointment> findByDoctorIdAndAppointmentTimeAfter(
        String doctorId, 
        LocalDateTime appointmentTime
    );
    
    // 获取医生历史预约
    List<Appointment> findByDoctorIdAndAppointmentTimeBefore(
        String doctorId, 
        LocalDateTime appointmentTime
    );
    
    // 获取患者未来预约
    List<Appointment> findByPatientIdAndAppointmentTimeAfter(
        String patientId, 
        LocalDateTime appointmentTime
    );
}
