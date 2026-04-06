package org.example.session02.controller;

import jakarta.servlet.http.HttpSession;
import org.example.session02.modal.Employee;
import org.example.session02.service.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class HRController {
    @Autowired
    private EmployeeService empService;

    @GetMapping("/employees")
    public String list(HttpSession session, Model model) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";

        model.addAttribute("empList", empService.getAll());
        model.addAttribute("techTotal", empService.calculateTechSalary());
        return "hr/list";
    }

    @GetMapping("/employees/{code}")
    public String detail(@PathVariable String code, HttpSession session, Model model) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";

        Employee emp = empService.findByCode(code);
        if (emp == null) throw new RuntimeException("Nhân viên [" + code + "] không tồn tại!");

        model.addAttribute("employee", emp);
        return "hr/detail";
    }
}