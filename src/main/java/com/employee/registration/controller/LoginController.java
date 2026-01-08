package com.employee.registration.controller;

import com.employee.registration.dao.EmployeeDAO;
import com.employee.registration.entity.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @GetMapping("/login")
    public String showLoginForm() {
        return "login";
    }

    @PostMapping("/validateLogin")
    public String validateLogin(@RequestParam String loginId, @RequestParam String password,HttpSession session,Model model) {

        Employee emp = employeeDAO.findByLoginId(loginId);

        if (emp != null && emp.getPassword().equals(password)) {
            session.setAttribute("loggedInUser", emp.getName());
            return "redirect:/welcome";
        } else {
            model.addAttribute("error", "Invalid login ID or password");
            return "login";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
