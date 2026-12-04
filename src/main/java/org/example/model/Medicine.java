package org.example.model;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Medicine {

    private int medicineId;
    private String medicineName;
    private String medicineType;
    private int quantity;
    private double price;
    private String description;
}