package org.example.model;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Doctor {

    private int doctorId;
    private String doctorName;
    private String qualification;
    private String specialization;
    private String registrationNumber;
    private String phoneNumber;
    private String email;
    private String address;
}