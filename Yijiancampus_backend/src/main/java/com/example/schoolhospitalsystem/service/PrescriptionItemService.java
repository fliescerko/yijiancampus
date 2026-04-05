package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.PrescriptionItem;
import com.example.schoolhospitalsystem.repository.PrescriptionItemRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PrescriptionItemService {

    @Autowired
    private PrescriptionItemRepository prescriptionItemRepository;

    public List<PrescriptionItem> getPrescriptionItemsByAppointmentId(Integer appointmentId) {
        return prescriptionItemRepository.findByAppointmentId(appointmentId);
    }

    public List<PrescriptionItem> getPrescriptionItemsByMedicineId(Integer medicineId) {
        return prescriptionItemRepository.findByMedicineId(medicineId);
    }

    public PrescriptionItem savePrescriptionItem(PrescriptionItem prescriptionItem) {
        return prescriptionItemRepository.save(prescriptionItem);
    }

    public Optional<PrescriptionItem> getPrescriptionItemById(Integer itemId) {
        return prescriptionItemRepository.findById(itemId);
    }

    public void deletePrescriptionItem(Integer itemId) {
        prescriptionItemRepository.deleteById(itemId);
    }
}
