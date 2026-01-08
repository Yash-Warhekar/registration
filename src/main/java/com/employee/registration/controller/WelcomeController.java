package com.employee.registration.controller;

import com.employee.registration.dao.EmployeeDAO;
import com.employee.registration.entity.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class WelcomeController {

    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @GetMapping("/welcome")
    public String showWelcome(HttpSession session, Model model) {
        String user = (String) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login";
        }
        List<Employee> employees = employeeDAO.getAllEmployees();
        model.addAttribute("userName", user);
        model.addAttribute("employees", employees);
        return "welcome";
    }
}
