package com.aegiscore.security;

import com.aegiscore.entity.Employee;
import com.aegiscore.dao.AdminRepository;
import com.aegiscore.dao.EmployeeRepository;
import com.aegiscore.dao.SuperAdminRepository;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collection;
import java.util.Collections;

/**
 * Custom UserDetailsService that loads employee data from MySQL
 * for Spring Security authentication.
 */
@Service
public class CustomUserDetailsService implements UserDetailsService {

    private final EmployeeRepository employeeRepository;
    private final AdminRepository adminRepository;
    private final SuperAdminRepository superAdminRepository;

    public CustomUserDetailsService(EmployeeRepository employeeRepository, AdminRepository adminRepository, SuperAdminRepository superAdminRepository) {
        this.employeeRepository = employeeRepository;
        this.adminRepository = adminRepository;
        this.superAdminRepository = superAdminRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        // First check if the user is a Super Admin
        java.util.Optional<com.aegiscore.entity.SuperAdmin> superAdminOpt = superAdminRepository.findByEmail(email);
        if (superAdminOpt.isPresent()) {
            com.aegiscore.entity.SuperAdmin superAdmin = superAdminOpt.get();
            return new User(
                    superAdmin.getEmail(),
                    superAdmin.getPassword(),
                    true, true, true, true,
                    Collections.singletonList(new SimpleGrantedAuthority("ROLE_SUPERADMIN"))
            );
        }

        // Then check if the user is an Admin
        java.util.Optional<com.aegiscore.entity.Admin> adminOpt = adminRepository.findByEmail(email);
        if (adminOpt.isPresent()) {
            com.aegiscore.entity.Admin admin = adminOpt.get();
            return new User(
                    admin.getEmail(),
                    admin.getPassword(),
                    true, true, true, true,
                    Collections.singletonList(new SimpleGrantedAuthority("ROLE_ADMIN"))
            );
        }

        // If not Admin, check Employee
        Employee employee = employeeRepository.findByEmail(email)
                .orElseThrow(() -> new UsernameNotFoundException(
                        "User not found with email: " + email));

        return new User(
                employee.getEmail(),
                employee.getPassword(),
                Boolean.TRUE.equals(employee.getIsApproved()), // enabled
                true, // accountNonExpired
                true, // credentialsNonExpired
                true, // accountNonLocked
                Collections.singletonList(new SimpleGrantedAuthority("ROLE_EMPLOYEE"))
        );
    }
}
