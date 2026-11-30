package com.example.test.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HiController {

    @GetMapping("/hi")
    public String sayHi() {
        return "Hello, World!";
    }
    @GetMapping("/holla")
    public String sayHolla() {
        return "Holla, World!";
    }
}
