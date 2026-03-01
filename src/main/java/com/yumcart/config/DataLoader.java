package com.yumcart.config;

import com.yumcart.model.MenuItem;
import com.yumcart.model.Restaurant;
import com.yumcart.model.User;
import com.yumcart.repository.RestaurantRepository;
import com.yumcart.repository.UserRepository;
import com.yumcart.service.MenuItemService;
import com.yumcart.service.RestaurantService;
import com.yumcart.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;

/**
 * Loads initial sample data into the database when the application starts
 * (only if no restaurants exist).
 */
@Component
public class DataLoader implements ApplicationRunner {

    @Autowired
    private UserRepository userRepository;
    @Autowired
    private UserService userService;
    @Autowired
    private RestaurantRepository restaurantRepository;
    @Autowired
    private RestaurantService restaurantService;
    @Autowired
    private MenuItemService menuItemService;

    @Override
    public void run(ApplicationArguments args) throws Exception {
        if (restaurantRepository.count() > 0) {
            return; // already has data
        }

        // Create admin user
        User admin = new User();
        admin.setUsername("admin");
        admin.setEmail("admin@yumcart.com");
        admin.setPassword("admin123");
        admin.setFullName("Administrator");
        admin.setPhoneNumber("+1234567890");
        admin.setAddress("123 Admin Street");
        admin.setRole("ADMIN");
        userService.registerUser(admin);

        // Create sample customer
        User customer = new User();
        customer.setUsername("customer");
        customer.setEmail("customer@yumcart.com");
        customer.setPassword("customer123");
        customer.setFullName("John Customer");
        customer.setPhoneNumber("+1987654321");
        customer.setAddress("456 Customer Ave");
        customer.setRole("CUSTOMER");
        userService.registerUser(customer);

        // Create restaurant owner
        User owner = new User();
        owner.setUsername("owner");
        owner.setEmail("owner@yumcart.com");
        owner.setPassword("owner123");
        owner.setFullName("Restaurant Owner");
        owner.setPhoneNumber("+1122334455");
        owner.setAddress("789 Owner Lane");
        owner.setRole("RESTAURANT_OWNER");
        owner = userService.registerUser(owner);

        // Create sample restaurant
        Restaurant restaurant = new Restaurant();
        restaurant.setName("Pizza Palace");
        restaurant.setDescription("Best pizzas in town. Fresh ingredients, fast delivery.");
        restaurant.setAddress("100 Food Street, Downtown");
        restaurant.setPhoneNumber("+1-555-PIZZA");
        restaurant.setCuisineType("Italian");
        restaurant.setRating(4.5);
        restaurant.setTotalReviews(120);
        restaurant.setActive(true);
        restaurant.setOwner(owner);
        restaurant = restaurantService.createRestaurant(restaurant);

        // Menu items for Pizza Palace
        String[][] items = {
            {"Margherita Pizza", "Classic tomato, mozzarella, basil", "12.99", "Main Course"},
            {"Pepperoni Pizza", "Spicy pepperoni, cheese", "14.99", "Main Course"},
            {"Garlic Bread", "Crispy bread with garlic butter", "5.99", "Appetizer"},
            {"Caesar Salad", "Fresh romaine, parmesan, caesar dressing", "8.99", "Appetizer"},
            {"Cola", "Cold refreshing cola", "2.99", "Beverage"},
            {"Tiramisu", "Classic Italian dessert", "7.99", "Dessert"}
        };
        for (String[] row : items) {
            MenuItem item = new MenuItem();
            item.setName(row[0]);
            item.setDescription(row[1]);
            item.setPrice(new BigDecimal(row[2]));
            item.setCategory(row[3]);
            item.setRestaurant(restaurant);
            item.setAvailable(true);
            menuItemService.createMenuItem(item);
        }

        // Second restaurant
        Restaurant restaurant2 = new Restaurant();
        restaurant2.setName("Burger Hub");
        restaurant2.setDescription("Gourmet burgers and fries. Your hunger stops here.");
        restaurant2.setAddress("200 Grill Avenue");
        restaurant2.setPhoneNumber("+1-555-BURGER");
        restaurant2.setCuisineType("American");
        restaurant2.setRating(4.2);
        restaurant2.setTotalReviews(85);
        restaurant2.setActive(true);
        restaurant2.setOwner(owner);
        restaurant2 = restaurantService.createRestaurant(restaurant2);

        String[][] items2 = {
            {"Classic Burger", "Beef patty, lettuce, tomato, cheese", "10.99", "Main Course"},
            {"Cheese Burger", "Double cheese, pickles, special sauce", "12.99", "Main Course"},
            {"French Fries", "Crispy golden fries", "4.99", "Appetizer"},
            {"Onion Rings", "Beer-battered onion rings", "5.99", "Appetizer"},
            {"Milkshake", "Chocolate or vanilla", "4.99", "Beverage"}
        };
        for (String[] row : items2) {
            MenuItem item = new MenuItem();
            item.setName(row[0]);
            item.setDescription(row[1]);
            item.setPrice(new BigDecimal(row[2]));
            item.setCategory(row[3]);
            item.setRestaurant(restaurant2);
            item.setAvailable(true);
            menuItemService.createMenuItem(item);
        }
    }
}
