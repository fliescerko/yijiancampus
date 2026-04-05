package com.example.schoolhospitalsystem.controller;

import com.example.schoolhospitalsystem.model.PrescriptionItem;
import com.example.schoolhospitalsystem.service.PrescriptionItemService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/prescription-items")
public class PrescriptionItemController {

    @Autowired
    private PrescriptionItemService prescriptionItemService;

    @GetMapping("/appointment/{appointmentId}")
    public List<PrescriptionItem> getPrescriptionItemsByAppointmentId(@PathVariable Integer appointmentId) {
        return prescriptionItemService.getPrescriptionItemsByAppointmentId(appointmentId);
    }

    @GetMapping("/medicine/{medicineId}")
    public List<PrescriptionItem> getPrescriptionItemsByMedicineId(@PathVariable Integer medicineId) {
        return prescriptionItemService.getPrescriptionItemsByMedicineId(medicineId);
    }

    @GetMapping("/{itemId}")
    public ResponseEntity<PrescriptionItem> getPrescriptionItemById(@PathVariable Integer itemId) {
        return prescriptionItemService.getPrescriptionItemById(itemId)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<PrescriptionItem> createPrescriptionItem(@RequestBody PrescriptionItem prescriptionItem) {
        try {
            PrescriptionItem savedItem = prescriptionItemService.savePrescriptionItem(prescriptionItem);
            return ResponseEntity.ok(savedItem);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    @DeleteMapping("/{itemId}")
    public ResponseEntity<?> deletePrescriptionItem(@PathVariable Integer itemId) {
        try {
            prescriptionItemService.deletePrescriptionItem(itemId);
            return ResponseEntity.ok("处方项删除成功");
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("处方项删除失败");
        }
    }
}
