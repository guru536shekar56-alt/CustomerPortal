package com.customerportal.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import com.customerportal.Customer;

public class CustomerDAO {
//	this is variable creation
	private JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;

	}

	public int insertcustomer(Customer customer) {

		String sql = "insert into customer (first_name, last_name, email, phone_number, "
				+ "gender, date_of_birth, address, city, state, country, postal_code, "
				+ "customer_type, registration_date, status) " + "values ('" + customer.getFirstName() + "','"
				+ customer.getLastName() + "','" + customer.getEmail() + "','" + customer.getPhoneNumber() + "','"
				+ customer.getGender() + "','" + customer.getDateOfBirth() + "','" + customer.getAddress() + "','"
				+ customer.getCity() + "','" + customer.getState() + "','" + customer.getCountry() + "','"
				+ customer.getPostalCode() + "','" + customer.getCustomerType() + "','" + customer.getRegistrationDate()
				+ "','" + customer.getStatus() + "')";

		return jdbcTemplate.update(sql);
	}

	public List<Customer> getAllCustomers() {
		String sql = "SELECT * FROM customer";
		return jdbcTemplate.query(sql, new RowMapper<Customer>() {
			@Override
			public Customer mapRow(ResultSet rs, int rowNum) throws SQLException {
				Customer c = new Customer();
				c.setCustomerId(rs.getInt("customer_id"));
				c.setFirstName(rs.getString("first_name"));
				c.setLastName(rs.getString("last_name"));
				c.setEmail(rs.getString("email"));
				c.setPhoneNumber(rs.getString("phone_number"));
				c.setGender(rs.getString("gender"));
				c.setDateOfBirth(rs.getString("date_of_birth"));
				c.setAddress(rs.getString("address"));
				c.setCity(rs.getString("city"));
				c.setState(rs.getString("state"));
				c.setCountry(rs.getString("country"));
				c.setPostalCode(rs.getString("postal_code"));
				c.setCustomerType(rs.getString("customer_type"));
				c.setRegistrationDate(rs.getString("registration_date"));
				c.setStatus(rs.getString("status"));
				return c;
			}
		});
	}

	public Customer getCustomerById(int id) {
		String sql = "SELECT * FROM customer WHERE customer_id = ?";
		return jdbcTemplate.queryForObject(sql, new RowMapper<Customer>() {
			@Override
			public Customer mapRow(ResultSet rs, int rowNum) throws SQLException {
				Customer c = new Customer();
				c.setCustomerId(rs.getInt("customer_id"));
				c.setFirstName(rs.getString("first_name"));
				c.setLastName(rs.getString("last_name"));
				c.setEmail(rs.getString("email"));
				c.setPhoneNumber(rs.getString("phone_number"));
				c.setGender(rs.getString("gender"));
				c.setDateOfBirth(rs.getString("date_of_birth"));
				c.setAddress(rs.getString("address"));
				c.setCity(rs.getString("city"));
				c.setState(rs.getString("state"));
				c.setCountry(rs.getString("country"));
				c.setPostalCode(rs.getString("postal_code"));
				c.setCustomerType(rs.getString("customer_type"));
				c.setStatus(rs.getString("status"));
				return c;
			}
		}, id);
	}

	public int updateCustomer(Customer c) {
		String sql = "UPDATE customer SET first_name=?, last_name=?, email=?, phone_number=?, gender=?, date_of_birth=?, address=?, city=?, state=?, country=?, postal_code=?, customer_type=?, status=? WHERE customer_id=?";
		return jdbcTemplate.update(sql, c.getFirstName(), c.getLastName(), c.getEmail(), c.getPhoneNumber(),
				c.getGender(), c.getDateOfBirth(), c.getAddress(), c.getCity(), c.getState(), c.getCountry(),
				c.getPostalCode(), c.getCustomerType(), c.getStatus(), c.getCustomerId());
	}

	public void deleteCustomer(int customerId) {
		String sql = "DELETE FROM customer WHERE customer_id = ?";
		jdbcTemplate.update(sql, customerId);
	}

	public List<Customer> searchCustomer(String keyword) {
		String sql = "SELECT * FROM customer WHERE first_name LIKE ? OR last_name LIKE ? OR email LIKE ? OR phone_number LIKE ?";
		String pattern = "%" + keyword + "%";
		return jdbcTemplate.query(sql, new RowMapper<Customer>() {
			@Override
			public Customer mapRow(ResultSet rs, int rowNum) throws SQLException {
				Customer c = new Customer();
				c.setCustomerId(rs.getInt("customer_id"));
				c.setFirstName(rs.getString("first_name"));
				c.setLastName(rs.getString("last_name"));
				c.setEmail(rs.getString("email"));
				c.setPhoneNumber(rs.getString("phone_number"));
				c.setGender(rs.getString("gender"));
				c.setDateOfBirth(rs.getString("date_of_birth"));
				c.setCity(rs.getString("city"));
				c.setState(rs.getString("state"));
				c.setCustomerType(rs.getString("customer_type"));
				c.setStatus(rs.getString("status"));
				return c;
			}
		}, pattern, pattern, pattern, pattern);
	}

}
