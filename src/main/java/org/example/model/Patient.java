package org.example.model;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDate;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Patient {

    private int patientId;
    private String patientName;
    private int age;
    private String gender;
    private String contactNumber;
    private String address;
    private String disease;
    private LocalDate registrationDate;
}