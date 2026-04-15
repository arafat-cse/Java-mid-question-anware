package com.health.model;

public class Patient {
    private int id;
    private String name;
    private int age;
    private String appointmentTime;

    public Patient(int id, String name, int age, String appointmentTime) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.appointmentTime = appointmentTime;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getAppointmentTime() {
        return appointmentTime;
    }
}
