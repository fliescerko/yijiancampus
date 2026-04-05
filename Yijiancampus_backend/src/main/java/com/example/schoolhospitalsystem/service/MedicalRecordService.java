package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.MedicalRecord;
import com.example.schoolhospitalsystem.repository.MedicalRecordRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class MedicalRecordService {

    @Autowired
    private MedicalRecordRepository medicalRecordRepository;

    /**
     * 通过患者 user_id 查询病历（联合查询 appointment 表）
     */
    public List<MedicalRecord> getMedicalRecordsByPatientId(String patientId) {
        return medicalRecordRepository.findByPatientId(patientId);
    }

    /**
     * 通过医生 doctor_id 查询病历（联合查询 appointment 表）
     */
    public List<MedicalRecord> getMedicalRecordsByDoctorId(String doctorId) {
        return medicalRecordRepository.findByDoctorId(doctorId);
    }

    public MedicalRecord saveMedicalRecord(MedicalRecord medicalRecord) {
        return medicalRecordRepository.save(medicalRecord);
    }

    public Optional<MedicalRecord> getMedicalRecordById(Integer id) {
        return medicalRecordRepository.findById(id);
    }

    public List<MedicalRecord> getAllMedicalRecords() {
        return medicalRecordRepository.findAll();
    }

    public void deleteMedicalRecord(Integer id) {
        medicalRecordRepository.deleteById(id);
    }

    public List<MedicalRecord> getMedicalRecordsByDiagnosis(String diagnosis) {
        return medicalRecordRepository.findByDiagnosisContaining(diagnosis);
    }
}