package com.employee.registration.controller;

import com.employee.registration.dao.EmployeeDAO;
import com.employee.registration.entity.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.text.SimpleDateFormat;
import java.util.Date;

@Controller
public class RegistrationController {

    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @GetMapping("/register")
    public String showRegisterForm() {
        return "register";
    }

    @PostMapping("/saveEmployee")
    public String saveEmployee(@RequestParam String name,
        @RequestParam String dob,
        @RequestParam String gender,
        @RequestParam String address,
        @RequestParam String city,
        @RequestParam String state,
        @RequestParam String loginId,
        @RequestParam String password,
        Model model) {
        
    	try {
            Date date = new SimpleDateFormat("yyyy-MM-dd").parse(dob);
            Employee emp = new Employee(name, date, gender, address, city, state, loginId, password);
            employeeDAO.saveEmployee(emp);
            model.addAttribute("message", "Registration successful! Please login.");
        } catch (Exception e) {
            model.addAttribute("error", "Registration failed: " + e.getMessage());
        }
        return "register";
    }
}
