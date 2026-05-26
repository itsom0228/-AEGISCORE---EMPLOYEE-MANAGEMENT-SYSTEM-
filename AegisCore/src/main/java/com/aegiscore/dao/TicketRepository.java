package com.aegiscore.dao;

import com.aegiscore.entity.Ticket;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TicketRepository extends JpaRepository<Ticket, Long> {
    List<Ticket> findByEmployeeIdOrderByCreatedAtDesc(Long employeeId);
    List<Ticket> findByEmployeeDepartment(String department);
}
