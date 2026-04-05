package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.Doctor;
import com.example.schoolhospitalsystem.repository.DoctorRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DoctorService {

    private static final Logger logger = LoggerFactory.getLogger(DoctorService.class);

    @Autowired
    private DoctorRepository doctorRepository;

    public List<Doctor> getAllDoctors() {
        return doctorRepository.findAll();
    }

    public Optional<Doctor> getDoctorById(String doctorId) {
        return doctorRepository.findByDoctorId(doctorId);
    }

    public List<Doctor> getDoctorsByDepartment(String department) {
        logger.info("DoctorService.getDoctorsByDepartment 调用 - 科室：{}", department);
        // 通过科室名称查询医生（联合查询 department 表）
        List<Doctor> doctors = doctorRepository.findByDepartmentName(department);
        logger.info("查询结果：{} 名医生", doctors.size());
        return doctors;
    }

    public List<Doctor> getAllDoctorsWithDepartment() {
        // 查询所有有科室的医生
        return doctorRepository.findAllWithDepartment();
    }

    public List<Doctor> findAll() {
        return doctorRepository.findAll();
    }

    public Doctor findById(String doctorId) {
        Optional<Doctor> doctor = doctorRepository.findByDoctorId(doctorId);
        return doctor.orElse(null);
    }

    public Doctor save(Doctor doctor) {
        return doctorRepository.save(doctor);
    }

    public void deleteById(String doctorId) {
        doctorRepository.deleteById(doctorId);
    }

    // 获取医生所在科室
    public String getDoctorDepartment(String doctorId) {
        try {
            List<String> departments = doctorRepository.findDepartmentNamesByDoctorId(doctorId);
            if (departments != null && !departments.isEmpty()) {
                return String.join(", ", departments);
            }
        } catch (Exception e) {
            logger.error("获取医生科室失败：{}", e.getMessage());
        }
        return "";
    }
}