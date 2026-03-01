package com.yumcart.controller;

import com.yumcart.model.Cart;
import com.yumcart.service.CartService;
import com.yumcart.service.CustomUserDetailsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/cart")
public class CartController {
    
    @Autowired
    private CartService cartService;
    
    @Autowired
    private CustomUserDetailsService userDetailsService;
    
    private Long getCurrentUserId() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String username = auth.getName();
        return userDetailsService.getUserByUsername(username).getId();
    }
    
    @GetMapping
    public String viewCart(Model model) {
        Long userId = getCurrentUserId();
        Cart cart = cartService.getOrCreateCart(userId);
        model.addAttribute("cart", cart);
        return "cart";
    }
    
    @PostMapping("/add")
    public String addToCart(@RequestParam Long menuItemId, 
                           @RequestParam(defaultValue = "1") Integer quantity) {
        Long userId = getCurrentUserId();
        cartService.addItemToCart(userId, menuItemId, quantity);
        return "redirect:/cart";
    }
    
    @PostMapping("/update/{cartItemId}")
    public String updateCartItem(@PathVariable Long cartItemId, 
                                 @RequestParam Integer quantity) {
        Long userId = getCurrentUserId();
        cartService.updateCartItemQuantity(userId, cartItemId, quantity);
        return "redirect:/cart";
    }
    
    @PostMapping("/remove/{cartItemId}")
    public String removeFromCart(@PathVariable Long cartItemId) {
        Long userId = getCurrentUserId();
        cartService.removeItemFromCart(userId, cartItemId);
        return "redirect:/cart";
    }
}
