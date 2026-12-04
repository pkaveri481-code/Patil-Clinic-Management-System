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
public class Prescription {

    private int prescriptionId;
    private int patientId;
    private int doctorId;
    private LocalDate prescriptionDate;
    private String diagnosis;
    private String medicines;
    private String instructions;
}