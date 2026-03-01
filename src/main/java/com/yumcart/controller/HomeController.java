package com.yumcart.controller;

import com.yumcart.model.Restaurant;
import com.yumcart.service.RestaurantService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class HomeController {
    
    @Autowired
    private RestaurantService restaurantService;
    
    @GetMapping("/")
    public String home(Model model) {
        List<Restaurant> restaurants = restaurantService.getAllActiveRestaurants();
        model.addAttribute("restaurants", restaurants);
        return "index";
    }
    
    @GetMapping("/home")
    public String homePage(Model model) {
        List<Restaurant> restaurants = restaurantService.getAllActiveRestaurants();
        model.addAttribute("restaurants", restaurants);
        return "index";
    }
    
    @GetMapping("/search")
    public String search(@RequestParam(required = false) String query,
                        @RequestParam(required = false) String cuisineType,
                        Model model) {
        List<Restaurant> restaurants;
        
        if (query != null && !query.isEmpty()) {
            restaurants = restaurantService.searchRestaurants(query);
        } else if (cuisineType != null && !cuisineType.isEmpty()) {
            restaurants = restaurantService.getRestaurantsByCuisineType(cuisineType);
        } else {
            restaurants = restaurantService.getAllActiveRestaurants();
        }
        
        model.addAttribute("restaurants", restaurants);
        model.addAttribute("query", query);
        model.addAttribute("cuisineType", cuisineType);
        return "index";
    }
}
