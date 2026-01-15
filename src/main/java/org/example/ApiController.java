package org.example;

import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class ApiController {

    @GetMapping("/hello")
    public String hello() {
        return "Привет от Server! Время: " + LocalDateTime.now();
    }

    @PostMapping("/echo")
    public String echo(@RequestBody String message) {
        return "Server получил: " + message + "\n" + LocalDateTime.now() + ">";
    }
}