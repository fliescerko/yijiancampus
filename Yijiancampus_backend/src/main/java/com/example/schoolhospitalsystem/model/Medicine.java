package com.example.schoolhospitalsystem.model;

import jakarta.persistence.*;

@Entity
@Table(name = "medicines")
public class Medicine {
    @Id
    @Column(name = "medicines_id", nullable = false)
    private Integer medicinesId;

    @Column(name = "name", nullable = false, length = 100)
    private String name;

    @Column(name = "specification", length = 100)
    private String specification;

    @Column(name = "stock")
    private Integer stock = 0;

    @Column(name = "unit", length = 20)
    private String unit;

    // Getters and setters
    public Integer getMedicinesId() {
        return medicinesId;
    }

    public void setMedicinesId(Integer medicinesId) {
        this.medicinesId = medicinesId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSpecification() {
        return specification;
    }

    public void setSpecification(String specification) {
        this.specification = specification;
    }

    public Integer getStock() {
        return stock;
    }

    public void setStock(Integer stock) {
        this.stock = stock;
    }

    public String getUnit() {
        return unit;
    }

    public void setUnit(String unit) {
        this.unit = unit;
    }
}