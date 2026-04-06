package org.example.session02.service;

import org.example.session02.modal.Employee;
import org.springframework.stereotype.Service;
import java.util.*;

@Service
public class EmployeeService {
    private List<Employee> employees = new ArrayList<>();

    public EmployeeService() {
        employees.add(new Employee("NV001", "Nguyễn Thị Lan", "Kế toán", 15000000, new Date(), "Đang làm"));
        employees.add(new Employee("NV002", "Trần Văn Hùng", "Kỹ thuật", 25000000, new Date(), "Đang làm"));
        employees.add(new Employee("NV003", "Lê Minh Đức", "Kinh doanh", 18500000, new Date(), "Nghỉ phép"));
        employees.add(new Employee("NV004", "Phạm Thu Hương", "Kỹ thuật", 22000000, new Date(), "Đang làm"));
        employees.add(new Employee("NV005", "Hoàng Văn Nam", "Kế toán", 12000000, new Date(), "Thử việc"));
    }

    public List<Employee> getAll() { return employees; }

    public Employee findByCode(String code) {
        return employees.stream().filter(e -> e.getCode().equals(code)).findFirst().orElse(null);
    }

    public double calculateTechSalary() {
        return employees.stream()
                .filter(e -> "Kỹ thuật".equals(e.getDepartment()))
                .mapToDouble(Employee::getSalary).sum();
    }
}