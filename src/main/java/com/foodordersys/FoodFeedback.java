package com.foodordersys;

import javax.persistence.*;

@Entity
@Table(name = "FOODFEEDBACK")
public class FoodFeedback {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(nullable = false, length = 15)
    private String name;

    @Column(nullable = false, length = 115, unique = true)
    private String email;

    @Column(nullable = false)
    private int foodQuality;

    @Column(nullable = false)
    private int deliveryExperience;

    @Column(nullable = false)
    private int overallSatisfaction;

    @Column(length = 29)
    private String message;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public int getFoodQuality() { return foodQuality; }
    public void setFoodQuality(int foodQuality) { this.foodQuality = foodQuality; }

    public int getDeliveryExperience() { return deliveryExperience; }
    public void setDeliveryExperience(int deliveryExperience) { this.deliveryExperience = deliveryExperience; }

    public int getOverallSatisfaction() { return overallSatisfaction; }
    public void setOverallSatisfaction(int overallSatisfaction) { this.overallSatisfaction = overallSatisfaction; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
}