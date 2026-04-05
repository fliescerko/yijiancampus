package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.MedicalRecord;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface MedicalRecordRepository extends JpaRepository<MedicalRecord, Integer> {
    Optional<MedicalRecord> findByAppointmentId(Integer appointmentId);
    List<MedicalRecord> findByCreatedBy(String createdBy);
    List<MedicalRecord> findByDiagnosisContaining(String diagnosis);
    
    /**
     * 通过患者 user_id 查询病历（联合查询 appointment 表）
     */
    @Query(value = "SELECT mr.* FROM medical_records mr " +
            "INNER JOIN appointments a ON mr.appointment_id = a.appointment_id " +
            "WHERE a.patient_id = :patientId", nativeQuery = true)
    List<MedicalRecord> findByPatientId(@Param("patientId") String patientId);
    
    /**
     * 通过医生 doctor_id 查询病历（联合查询 appointment 表）
     */
    @Query(value = "SELECT mr.* FROM medical_records mr " +
            "INNER JOIN appointments a ON mr.appointment_id = a.appointment_id " +
            "WHERE a.doctor_id = :doctorId", nativeQuery = true)
    List<MedicalRecord> findByDoctorId(@Param("doctorId") String doctorId);
}

