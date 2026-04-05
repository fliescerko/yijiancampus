package com.example.schoolhospitalsystem.repository;

import com.example.schoolhospitalsystem.model.Schedule;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface ScheduleRepository extends JpaRepository<Schedule, Integer> {
    List<Schedule> findByDoctorId(String doctorId);
    List<Schedule> findByDoctorIdAndDateAfter(String doctorId, LocalDate date);
    List<Schedule> findByDoctorIdAndDateBetween(String doctorId, LocalDate startDate, LocalDate endDate);
    List<Schedule> findByStatus(Schedule.ScheduleStatus status);
    List<Schedule> findByDateGreaterThanEqual(LocalDate date);
}
