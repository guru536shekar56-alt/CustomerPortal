package com.customerportal;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.customerportal.dao.CustomerDAO;

@Controller
public class CustomerController {
	@Autowired
	CustomerDAO customerDAO;

	@RequestMapping("/addCustomerForm")
	String home() {
		return "index";
	}

// from java to UI-->Model
	@GetMapping("/addCustomerForm")
	String customerForm(Model model) {
		model.addAttribute("customer", new Customer());
		return "addCustomer";
	}

//from ui to java-->@ModelAttribute
	@RequestMapping(value = "/addCustomer", method = RequestMethod.POST)
	String addcustomer(@ModelAttribute Customer customer) {
		customerDAO.insertcustomer(customer);
		return "result";

	}
//java to ui--> model
	@GetMapping("/viewCustomers")
	public String viewCustomers(Model model) {
		List<Customer> list = customerDAO.getAllCustomers();
		model.addAttribute("Customer", list);
		return "viewCustomers";

	}

	@GetMapping("/editCustomer/{id}")
	public String editCustomerForm(@PathVariable("id") int id, Model model) {
		Customer customer = customerDAO.getCustomerById(id);
		model.addAttribute("customer", customer);
		return "editCustomer";
	}

	@PostMapping("/updateCustomer")
	public String updateCustomer(@ModelAttribute("customer") Customer customer) {
		customerDAO.updateCustomer(customer);
		return "redirect:/viewCustomers";
	}

	@GetMapping("/deleteCustomer/{id}")
	public String deleteCustomer(@PathVariable("id") int id) {
		customerDAO.deleteCustomer(id);
		return "redirect:/viewCustomers";
	}
	
	@GetMapping("/searchCustomer")
	public String searchCustomer(
	        @RequestParam("keyword") String keyword,
	        Model model) {

	    List<Customer> customers =
	            customerDAO.searchCustomer(keyword);

	    model.addAttribute("Customer", customers);

	    return "viewCustomers";
	}

}
