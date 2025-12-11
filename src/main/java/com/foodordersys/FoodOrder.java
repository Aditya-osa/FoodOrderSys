package com.foodordersys;

import javax.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "FOODORDER")
public class FoodOrder {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private int id;

    @Column(name = "orderItems", nullable = false, length = 1000)
    private String orderItems;

    @Column(name = "category", nullable = false, length = 30)
    private String category;

    @Column(name = "price", nullable = false, precision = 10, scale = 2)
    private BigDecimal price;

    @Column(name = "totalAmount", nullable = false, precision = 10, scale = 2)
    private BigDecimal totalAmount;

    @ManyToOne
    @JoinColumn(name = "customerId")
    private CustomerInfo customer;

    // ===== Getters and Setters =====
    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getOrderItems() {
        return orderItems;
    }
    public void setOrderItems(String orderItems) {
        this.orderItems = orderItems;
    }

    public String getCategory() {
        return category;
    }
    public void setCategory(String category) {
        this.category = category;
    }

    public BigDecimal getPrice() {
        return price;
    }
    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }
    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public CustomerInfo getCustomer() {
        return customer;
    }
    public void setCustomer(CustomerInfo customer) {
        this.customer = customer;
    }
}