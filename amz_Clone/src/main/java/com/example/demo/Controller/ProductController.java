package com.example.demo.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.Entity.Product;
import com.example.demo.service.ProductService;

@Controller
public class ProductController {

	@Autowired
	ProductService productservice;

	@GetMapping("/products")
	public String getProducts(Model model) {
		List<Product> products = productservice.getProducts();
		model.addAttribute("products", products);
		return "ProductDetails";
	}

	@GetMapping("/shop")
	public String getShopPage(Model model) {

	    List<Product> products = productservice.getProducts();

	    model.addAttribute("products", products);

	    return "shop";
	}
	@GetMapping("/add-to-card/{pid}")
	public String addToCart(@PathVariable int pid, RedirectAttributes ra,Model model) {
		Product product = productservice.addToCart(pid);

		  ra.addFlashAttribute("msg", product.getName() + " added to cart successfully!");		List<Product> products = productservice.getProducts();
		model.addAttribute("products", products);
		return "shop";
	}
	@GetMapping("/removeFromCart/{pid}")
	public String removeFromCart(@PathVariable int pid, Model model) {

	    Product removeProduct = productservice.removeFromCart(pid);

	    if(removeProduct != null) {
	        model.addAttribute("msg", removeProduct.getName() + " removed from cart!");
	    }

	    List<Product> cartProducts = productservice.getCart();
	    model.addAttribute("cartProducts", cartProducts);

	    return "cart";
	}

	@GetMapping("/cart")
	public String getCart(Model model) {
		List<Product> cartProducts = productservice.getCart();
		model.addAttribute("cartProducts", cartProducts);
		return "cart";
	}

	@GetMapping("/buyNow")
	public String buyCartProducts(Model model) {

	    List<Product> cartProducts = productservice.getCart();
	    model.addAttribute("cartProducts", cartProducts);

	    double totalBill = productservice.getTotalBill();
	    model.addAttribute("totalBill", totalBill);

	    return "bill";
	}
	

    @PostMapping("/placeOrder")
    public String placeOrder(
            @RequestParam("paymentMethod") String paymentMethod,
            @RequestParam(value="upiId", required=false) String upiId,
            @RequestParam(value="cardNumber", required=false) String cardNumber,
            Model model) {

        // Simple validation
        if(paymentMethod.equals("UPI") && (upiId == null || upiId.isEmpty())) {
            model.addAttribute("msg", "Please enter UPI ID!");
            return "bill"; // Go back to bill page
        }

        if(paymentMethod.equals("CARD") && (cardNumber == null || cardNumber.isEmpty())) {
            model.addAttribute("msg", "Please enter Card Number!");
            return "bill"; // Go back to bill page
        }

        // Here you can also save order into database later if you want

        model.addAttribute("msg", "Order placed successfully using " + paymentMethod);
        return "orderSuccess";  // create orderSuccess.jsp
    }
}


