package com.yumcart.controller;

import com.yumcart.model.MenuItem;
import com.yumcart.model.Restaurant;
import com.yumcart.service.MenuItemService;
import com.yumcart.service.RestaurantService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/restaurants")
public class RestaurantController {
    
    @Autowired
    private RestaurantService restaurantService;
    
    @Autowired
    private MenuItemService menuItemService;
    
    @GetMapping("/{id}")
    public String viewRestaurant(@PathVariable Long id, Model model) {
        Optional<Restaurant> restaurantOpt = restaurantService.findById(id);
        if (restaurantOpt.isEmpty()) {
            return "redirect:/home";
        }
        
        Restaurant restaurant = restaurantOpt.get();
        List<MenuItem> menuItems = menuItemService.getAvailableMenuItemsByRestaurant(id);
        
        model.addAttribute("restaurant", restaurant);
        model.addAttribute("menuItems", menuItems);
        return "restaurant-detail";
    }
}
