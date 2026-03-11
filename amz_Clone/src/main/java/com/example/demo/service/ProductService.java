package com.example.demo.service;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.demo.Entity.Product;
import com.example.demo.dao.ProductDao;

@Service
public class ProductService {

	@Autowired
	ProductDao productdao;

	List<Product> cartProductList;

	ProductService() {
		if (cartProductList == null)
			cartProductList = new ArrayList<>();
	}

	public List<Product> getProducts() {
		List<Product> products = productdao.findAll();
		return products;
	}

	public Product addToCart(int pid) {
		// business logic -- is Available
		Product productById = productdao.getById(pid);
		cartProductList.add(productById);

		return productById;
	}

	public List<Product> getCart() {
		return cartProductList;
	}

	public double getTotalBill() {

		double totalBill = 0;
		for (Product product : cartProductList) {
			totalBill += product.getPrice();
		}
		return totalBill;
	}

	public Product removeFromCart(int pid) {

	    Iterator<Product> iterator = cartProductList.iterator();

	    while(iterator.hasNext()) {

	        Product product = iterator.next();

	        if(product.getPid() == pid) {
	            iterator.remove();   // removes only this product
	            return product;
	        }
	    }

	    return null;
	}
}
