package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Doctor;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DoctorRepository extends JpaRepository<Doctor, String> {
    Optional<Doctor> findByDoctorId(String doctorId);
    boolean existsByDoctorId(String doctorId);
    List<Doctor> findByDoctorIdIn(List<String> doctorIds);
    Optional<Doctor> findByDoctorIdAndPassword(String doctorId, String password);
    
    /**
     * 通过科室名称查询医生（联合查询 department 表）
     */
    @Query(value = "SELECT d.* FROM doctor d INNER JOIN department dept ON d.doctor_id = dept.doctor_id WHERE dept.dept_name = :deptName", nativeQuery = true)
    List<Doctor> findByDepartmentName(@Param("deptName") String deptName);
    
    /**
     * 查询所有有科室的医生
     */
    @Query(value = "SELECT DISTINCT d.* FROM doctor d INNER JOIN department dept ON d.doctor_id = dept.doctor_id", nativeQuery = true)
    List<Doctor> findAllWithDepartment();
    
    /**
     * 查询医生所在的科室名称列表
     */
    @Query(value = "SELECT dept.dept_name FROM department dept WHERE dept.doctor_id = :doctorId", nativeQuery = true)
    List<String> findDepartmentNamesByDoctorId(@Param("doctorId") String doctorId);
}
