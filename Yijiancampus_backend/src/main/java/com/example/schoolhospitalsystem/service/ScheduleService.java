package com.example.schoolhospitalsystem.service;

import com.example.schoolhospitalsystem.model.Schedule;
import com.example.schoolhospitalsystem.repository.ScheduleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class ScheduleService {

    @Autowired
    private ScheduleRepository scheduleRepository;

    public List<Schedule> getUpcomingSchedulesByDoctorId(String doctorId) {
        return scheduleRepository.findByDoctorIdAndDateAfter(doctorId, LocalDate.now());
    }

    public List<Schedule> getSchedulesByDoctorId(String doctorId) {
        return scheduleRepository.findByDoctorId(doctorId);
    }

    public List<Schedule> getSchedulesByDoctorIdAndDateRange(String doctorId, LocalDate startDate, LocalDate endDate) {
        return scheduleRepository.findByDoctorIdAndDateBetween(doctorId, startDate, endDate);
    }

    public List<Schedule> getAllSchedules() {
        return scheduleRepository.findAll();
    }

    public List<Schedule> getUpcomingSchedules() {
        LocalDate today = LocalDate.now();
        return scheduleRepository.findByDateGreaterThanEqual(today);
    }

    public List<Schedule> getAvailableSchedules() {
        return scheduleRepository.findByStatus(Schedule.ScheduleStatus.available);
    }

    public Optional<Schedule> getScheduleById(Integer scheduleId) {
        return scheduleRepository.findById(scheduleId);
    }

    public Schedule saveSchedule(Schedule schedule) {
        return scheduleRepository.save(schedule);
    }

    public void deleteSchedule(Integer scheduleId) {
        scheduleRepository.deleteById(scheduleId);
    }
}
