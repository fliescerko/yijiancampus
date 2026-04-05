package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.Department;
import com.example.schoolhospitalsystem.repository.DepartmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DepartmentService {

    @Autowired
    private DepartmentRepository departmentRepository;

    public List<Department> findAll() {
        return departmentRepository.findAll();
    }

    public Department findById(Integer deptId) {
        Optional<Department> department = departmentRepository.findById(deptId);
        return department.orElse(null);
    }

    public Department findByDeptName(String deptName) {
        Optional<Department> department = departmentRepository.findByDeptName(deptName);
        return department.orElse(null);
    }

    public Department save(Department department) {
        return departmentRepository.save(department);
    }

    public void deleteById(Integer deptId) {
        departmentRepository.deleteById(deptId);
    }
}