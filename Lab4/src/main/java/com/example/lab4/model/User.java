package com.example.lab4.model;

public class User {
    private Integer id;
    private String fullName;
    private String email;
    private String gender;
    private String major;
    private Integer age;

    public User() {
    }

    public User(Integer id, String fullName, String email, String gender, String major, Integer age) {
        this.id = id;
        this.fullName = fullName;
        this.email = email;
        this.gender = gender;
        this.major = major;
        this.age = age;
    }

    public User(String fullName, String email, String gender, String major, Integer age) {
        this.fullName = fullName;
        this.email = email;
        this.gender = gender;
        this.major = major;
        this.age = age;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getMajor() {
        return major;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }
}
