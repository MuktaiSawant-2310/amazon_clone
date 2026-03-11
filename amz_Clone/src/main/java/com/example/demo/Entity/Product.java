package com.example.demo.Entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class Product {

    @Id
    private int pid;

    private String name;
    private String category;
    private double price;
    private String imagepath;

    public int getPid() {
        return pid;
    }

    public void setPid(int pid) {
        this.pid = pid;
    }

    public String getName() {   // REQUIRED
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {  // REQUIRED
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public double getPrice() {  // REQUIRED
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getImagepath() {  // REQUIRED
        return imagepath;
    }

    public void setImagepath(String imagepath) {
        this.imagepath = imagepath;
    }
}