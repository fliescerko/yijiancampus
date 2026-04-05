package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Medicine;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface MedicineRepository extends JpaRepository<Medicine, Integer> {
    Optional<Medicine> findByMedicinesId(Integer medicinesId);
    List<Medicine> findByNameContaining(String name);
    List<Medicine> findByStockGreaterThan(Integer stock);
    List<Medicine> findByStockLessThanEqual(Integer stock);
}