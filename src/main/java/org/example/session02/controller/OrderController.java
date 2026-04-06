package org.example.session02.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpSession;
import org.example.session02.modal.Order;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import java.util.*;

@Controller
public class OrderController {

    @Autowired
    ServletContext application;

    @GetMapping("/orders")
    public String xemDonHang(HttpSession session, Model model) {
        if (session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }
        List<Order> list = new ArrayList<>();
        list.add(new Order("ORD01", "iPhone 15", 25000000, new Date()));
        list.add(new Order("ORD02", "Laptop Dell", 18000000, new Date()));
        model.addAttribute("orderList", list);

        synchronized (application) {
            Integer total = (Integer) application.getAttribute("totalViewCount");
            application.setAttribute("totalViewCount", (total == null) ? 1 : total + 1);
        }

        return "orders";
    }
}