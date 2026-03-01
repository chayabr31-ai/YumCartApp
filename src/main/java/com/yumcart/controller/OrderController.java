package com.yumcart.controller;

import com.yumcart.model.Order;
import com.yumcart.service.OrderService;
import com.yumcart.service.CustomUserDetailsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/orders")
public class OrderController {
    
    @Autowired
    private OrderService orderService;
    
    @Autowired
    private CustomUserDetailsService userDetailsService;
    
    private Long getCurrentUserId() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String username = auth.getName();
        return userDetailsService.getUserByUsername(username).getId();
    }
    
    @GetMapping
    public String viewOrders(Model model) {
        Long userId = getCurrentUserId();
        List<Order> orders = orderService.getOrdersByUser(userId);
        model.addAttribute("orders", orders);
        return "orders";
    }
    
    @GetMapping("/{id}")
    public String viewOrder(@PathVariable Long id, Model model) {
        Optional<Order> orderOpt = orderService.findById(id);
        if (orderOpt.isEmpty()) {
            return "redirect:/orders";
        }
        model.addAttribute("order", orderOpt.get());
        return "order-detail";
    }
    
    @PostMapping("/create")
    public String createOrder(@RequestParam Long restaurantId,
                             @RequestParam String deliveryAddress,
                             @RequestParam String paymentMethod) {
        Long userId = getCurrentUserId();
        Order order = orderService.createOrderFromCart(userId, restaurantId, deliveryAddress, paymentMethod);
        return "redirect:/orders/" + order.getId();
    }
    
    @PostMapping("/{id}/cancel")
    public String cancelOrder(@PathVariable Long id) {
        try {
            orderService.cancelOrder(id);
        } catch (RuntimeException e) {
            // Handle error
        }
        return "redirect:/orders";
    }
}
