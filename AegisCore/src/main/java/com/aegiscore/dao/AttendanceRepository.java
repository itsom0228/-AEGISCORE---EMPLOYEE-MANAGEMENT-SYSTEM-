package com.aegiscore.dao;

import com.aegiscore.entity.Attendance;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Repository
public interface AttendanceRepository extends JpaRepository<Attendance, Long> {
    Optional<Attendance> findByEmployeeIdAndPunchDate(Long employeeId, LocalDate punchDate);
    List<Attendance> findByEmployeeIdOrderByPunchDateDesc(Long employeeId);
}
