package com.example.schoolhospitalsystem.dto;

import com.example.schoolhospitalsystem.model.Appointment;
import com.example.schoolhospitalsystem.model.MedicalRecord;
import com.example.schoolhospitalsystem.model.User;
import lombok.Data;

import java.util.List;

@Data
public class DoctorAppointmentViewDTO {
    private Appointment appointment;      // 预约信息
    private User patient;               // 患者信息
    private List<MedicalRecord> medicalRecords;  // 患者历史病历

    // 构造函数
    public DoctorAppointmentViewDTO(Appointment appointment, User patient, List<MedicalRecord> medicalRecords) {
        this.appointment = appointment;
        this.patient = patient;
        this.medicalRecords = medicalRecords;
    }
}