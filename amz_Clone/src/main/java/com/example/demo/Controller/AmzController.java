package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.example.demo.dao.UserDao;

@Controller
public class AmzController {

	@Autowired
	private UserDao userRepository;

	@GetMapping("/")
	public String index() {
		return "index";
	}

	@GetMapping("/login")
	public String LoginPage() {
		return "login";
	}

	@GetMapping("/register")
	public String RegisterPage() {
		return "register";
	}

	@GetMapping("/home")
	public String HomePage() {
		return "home";
	}
}