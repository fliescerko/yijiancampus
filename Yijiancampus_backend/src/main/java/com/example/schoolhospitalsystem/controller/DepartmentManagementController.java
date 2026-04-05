package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.model.Department;
import com.example.schoolhospitalsystem.service.DepartmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin/departments")
public class DepartmentManagementController {

    @Autowired
    private DepartmentService departmentService;

    // 获取所有科室列表
    @GetMapping
    public ResponseEntity<List<Department>> getAllDepartments() {
        try {
            List<Department> departments = departmentService.findAll();
            return ResponseEntity.ok(departments);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    // 创建新科室
    @PostMapping
    public ResponseEntity<?> createDepartment(@RequestBody Department department) {
        try {
            // 检查科室名称是否已存在
            Department existingDept = departmentService.findByDeptName(department.getDeptName());
            if (existingDept != null) {
                return ResponseEntity.status(HttpStatus.CONFLICT)
                        .body(Map.of("error", "科室名称已存在"));
            }

            department.setCreateTime(LocalDateTime.now());
            Department savedDepartment = departmentService.save(department);
            return ResponseEntity.ok(savedDepartment);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "创建科室失败"));
        }
    }

    // 更新科室信息
    @PutMapping("/{deptId}")
    public ResponseEntity<?> updateDepartment(@PathVariable Integer deptId, @RequestBody Department department) {
        try {
            Department existingDept = departmentService.findById(deptId);
            if (existingDept == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("error", "科室不存在"));
            }

            // 检查科室名称是否与其他科室冲突
            Department deptWithSameName = departmentService.findByDeptName(department.getDeptName());
            if (deptWithSameName != null && !deptWithSameName.getDeptId().equals(deptId)) {
                return ResponseEntity.status(HttpStatus.CONFLICT)
                        .body(Map.of("error", "科室名称已存在"));
            }

            // 更新科室信息
            existingDept.setDeptName(department.getDeptName());
            existingDept.setIntro(department.getIntro());
            existingDept.setDoctorId(department.getDoctorId());

            Department updatedDepartment = departmentService.save(existingDept);
            return ResponseEntity.ok(updatedDepartment);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "更新科室信息失败"));
        }
    }

    // 删除科室（软删除，设置为停用状态）
    @DeleteMapping("/{deptId}")
    public ResponseEntity<?> deleteDepartment(@PathVariable Integer deptId) {
        try {
            Department department = departmentService.findById(deptId);
            if (department == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("error", "科室不存在"));
            }

            departmentService.deleteById(deptId);
            return ResponseEntity.ok(Map.of("message", "科室删除成功"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "删除科室失败"));
        }
    }

    // 获取活跃的科室列表（用于前端选择）
    @GetMapping("/active")
    public ResponseEntity<List<Department>> getActiveDepartments() {
        try {
            List<Department> departments = departmentService.findAll();
            return ResponseEntity.ok(departments);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
}