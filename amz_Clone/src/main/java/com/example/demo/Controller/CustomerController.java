package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.Entity.Customer;
import com.example.demo.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {

	@Autowired
	CustomerService customerservice;

	@PostMapping("/verify_login")
	public String loginCustomer(@RequestParam String username,
	                            @RequestParam String password,
	                            HttpSession session,
	                            Model model) {

	    Customer customer = customerservice.verifyLoginCred(username, password);

	    if(customer != null) {
	        session.setAttribute("log", true);
	        session.setAttribute("id", customer.getCid());
	        return "redirect:/profile";
	    } 
	    else {
	        model.addAttribute("msg", "Invalid Username or Password");
	        return "login";
	    }
	}
//	@PostMapping("/verify_login")
//	public String verifyLoginCred(String username, String password, Model model, HttpSession session) {
//
//		System.out.println("username " + username);
//		System.out.println("password " + password);
//		int status = customerservice.verifyLoginCred(username, password);
//
//		if (status == 0) {
//			model.addAttribute("msg",username +">> login  successfully.....! ");
//
//			return "home";
//		} else if (status > 0) {
//			model.addAttribute("msg",password+">> please enter the correct password ....! ");
//
//			return "login";
//		} else {
//			model.addAttribute("msg",username+">> username does not exists please do register first **  ");
//
//			return "register";
//		}
//		Customer customer = customerservice.verifyLoginCred(username, password);
//		if (customer != null) {
//			if (customer.getUsername().equalsIgnoreCase("admin")) {
//				session.setAttribute("log", "admin");
//			} else {
//				session.setAttribute("log", "user");
//			}
//			model.addAttribute("msg", username + ">> Login Successfully...");
//			return "home";
//		} else {
//			model.addAttribute("msg", password + ">> Incorrect Please Enter Correct***");
//			return "login";
//		}

	
//		System.out.println("username " + username);
//		System.out.println("password " + password);
//		int status = customer;
//
//		if (status == 0) {
//			model.addAttribute("msg",username +">> login  successfully.....! ");
//
//			return "home";
//		} else if (status > 0) {
//			model.addAttribute("msg",password+">> please enter the correct password ....! ");
//
//			return "login";
//		} else {
//			model.addAttribute("msg",username+">> username does not exists please do register first **  ");
//
//			return "register";
//		}
//	}

	@PostMapping("/add_customer")
	public String addCustomer(Customer customer, Model model) {
		customerservice.addCustomer(customer);
		model.addAttribute("msg", customer.getFullname() + ">> registered successfully.....! ");
		return "login";
	}

	@GetMapping("/profile")
	public String getCustomer(Model model, HttpSession session) {
		if (session.getAttribute("log") != null) {
			int cid = (int) session.getAttribute("id");
			Customer customer = customerservice.getCustomerDetails(cid);

			model.addAttribute("customer", customer);
			return "profile";
		} else {

			model.addAttribute("msg", "PLZ Do Login First....!");
			return "login";
		}
	}
	
	@GetMapping("/logout")
	public String logoutCustomer(HttpSession session, Model model) {

	    customerservice.logout(session);

	    model.addAttribute("msg", "Logout Successfully!");

	    return "logout";
	}

}
