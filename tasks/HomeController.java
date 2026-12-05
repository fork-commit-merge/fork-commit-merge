package org.forkcommitmerge.hello;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home(Model model) {
        // Requirement 2: Add text with key "message"
        model.addAttribute("message", "Hello, Spring Boot");
        
        // Requirement 3: Return view name "index"
        return "index"; 
    }
}