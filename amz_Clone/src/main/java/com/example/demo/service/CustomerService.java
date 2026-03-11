package com.example.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.Entity.Customer;
import com.example.demo.dao.CustomerDao;

import jakarta.servlet.http.HttpSession;

@Service
public class CustomerService {

	@Autowired
	CustomerDao customerdao;

	public Customer verifyLoginCred(String username, String password) {

	    List<Customer> customerlist = customerdao.findAll();

	    for(Customer customer : customerlist) {

	        if(customer.getUsername().equals(username) && 
	           customer.getPassword().equals(password)) {

	            return customer;   // login success
	        }
	    }

	    return null;  // login failed
	}
//	public Customer  verifyLoginCred(String username, String password) {
//		
//		List<Customer> customerlist = customerdao.findAll();
//		boolean isusernameExist=false;
//		for(Customer customer:customerlist) {
//			if(customer.getUsername().equals(username)){
//				isusernameExist=true;
//				if(customer.getPassword().equals(password)) {
//					return 0;//success
//				}
//			}
//		}
//		if(isusernameExist) {
//			return 1;
//		}
//		return -1;
//	}

	public void addCustomer(Customer customer) {
		customerdao.save(customer);
	}

	public Customer getCustomerDetails(int cid) {
	    return customerdao.findById(cid).orElse(null);
	}

	 public void logout(HttpSession session) {

	        session.invalidate();
	    }
}
