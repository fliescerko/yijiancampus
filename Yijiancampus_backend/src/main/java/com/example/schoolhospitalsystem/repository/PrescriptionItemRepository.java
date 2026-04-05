package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.PrescriptionItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PrescriptionItemRepository extends JpaRepository<PrescriptionItem, Integer> {
    List<PrescriptionItem> findByAppointmentId(Integer appointmentId);
    List<PrescriptionItem> findByMedicineId(Integer medicineId);
}
