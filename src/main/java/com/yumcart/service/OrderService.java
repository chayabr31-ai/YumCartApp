package com.yumcart.service;

import com.yumcart.model.*;
import com.yumcart.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class OrderService {
    
    @Autowired
    private OrderRepository orderRepository;
    
    @Autowired
    private CartService cartService;
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private RestaurantRepository restaurantRepository;
    
    @Autowired
    private MenuItemRepository menuItemRepository;
    
    public Order createOrderFromCart(Long userId, Long restaurantId, String deliveryAddress, String paymentMethod) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        Restaurant restaurant = restaurantRepository.findById(restaurantId)
                .orElseThrow(() -> new RuntimeException("Restaurant not found"));
        
        Cart cart = cartService.getOrCreateCart(userId);
        if (cart.getCartItems().isEmpty()) {
            throw new RuntimeException("Cart is empty");
        }
        
        Order order = new Order(user, restaurant, deliveryAddress, paymentMethod);
        order = orderRepository.save(order);
        
        // Convert cart items to order items
        for (CartItem cartItem : cart.getCartItems()) {
            MenuItem menuItem = cartItem.getMenuItem();
            if (!menuItem.getRestaurant().getId().equals(restaurantId)) {
                throw new RuntimeException("Cart contains items from different restaurants");
            }
            if (!menuItem.isAvailable()) {
                throw new RuntimeException("Menu item " + menuItem.getName() + " is not available");
            }
            
            OrderItem orderItem = new OrderItem(order, menuItem, cartItem.getQuantity());
            order.getOrderItems().add(orderItem);
        }
        
        order.calculateTotal();
        order.setStatus("CONFIRMED");
        order.setPaymentStatus("PAID");
        order = orderRepository.save(order);
        
        // Clear cart after order is created
        cartService.clearCart(userId);
        
        return order;
    }
    
    public Optional<Order> findById(Long id) {
        return orderRepository.findById(id);
    }
    
    public Optional<Order> findByOrderNumber(String orderNumber) {
        return orderRepository.findByOrderNumber(orderNumber);
    }
    
    public List<Order> getOrdersByUser(Long userId) {
        return orderRepository.findByUserId(userId);
    }
    
    public List<Order> getOrdersByRestaurant(Long restaurantId) {
        return orderRepository.findByRestaurantId(restaurantId);
    }
    
    public List<Order> getOrdersByStatus(String status) {
        return orderRepository.findByStatus(status);
    }
    
    public Order updateOrderStatus(Long orderId, String status) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));
        order.setStatus(status);
        
        if ("DELIVERED".equals(status)) {
            order.setDeliveredAt(java.time.LocalDateTime.now());
        }
        
        return orderRepository.save(order);
    }
    
    public Order updatePaymentStatus(Long orderId, String paymentStatus) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));
        order.setPaymentStatus(paymentStatus);
        return orderRepository.save(order);
    }
    
    public void cancelOrder(Long orderId) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));
        
        if (!"PENDING".equals(order.getStatus()) && !"CONFIRMED".equals(order.getStatus())) {
            throw new RuntimeException("Cannot cancel order in current status: " + order.getStatus());
        }
        
        order.setStatus("CANCELLED");
        orderRepository.save(order);
    }
}
