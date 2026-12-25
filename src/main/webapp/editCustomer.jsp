
<%@ page language="java" contentType="text/html; charset=UTF-8"
    isELIgnored="false"
	pageEncoding="UTF-8"%>
	

<!DOCTYPE html>
<html>
<head>
<title>Edit Customer</title>
</head>
<body>

	<h2>Update Customer Details</h2>

	<form action="${pageContext.request.contextPath}/updateCustomer"
		method="post">

		<input type="hidden" name="customerId" value="${customer.customerId}" />

		First Name: <input type="text" name="firstName"
			value="${customer.firstName}" required /> <br>
		<br> Last Name: <input type="text" name="lastName"
			value="${customer.lastName}" required /> <br>
		<br> Email: <input type="email" name="email"
			value="${customer.email}" required /> <br>
		<br> Phone Number: <input type="text" name="phoneNumber"
			value="${customer.phoneNumber}" /> <br>
		<br> Gender: <input type="text" name="gender"
			value="${customer.gender}" /> <br>
		<br> Date of Birth: <input type="date" name="dateOfBirth"
			value="${customer.dateOfBirth}" /> <br>
		<br> Address: <input type="text" name="address"
			value="${customer.address}" /> <br>
		<br> City: <input type="text" name="city"
			value="${customer.city}" /> <br>
		<br> State: <input type="text" name="state"
			value="${customer.state}" /> <br>
		<br> Country: <input type="text" name="country"
			value="${customer.country}" /> <br>
		<br> Postal Code: <input type="text" name="postalCode"
			value="${customer.postalCode}" /> <br>
		<br> Customer Type: <input type="text" name="customerType"
			value="${customer.customerType}" /> <br>
		<br> Status: <input type="text" name="status"
			value="${customer.status}" /> <br>
		<br> <input type="submit" value="Update Customer" /> <a
			href="${pageContext.request.contextPath}/viewCustomers"> Cancel </a>

	</form>

</body>
</html>
```
