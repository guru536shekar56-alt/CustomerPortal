
<%@ page language="java" contentType="text/html; charset=UTF-8"
	isELIgnored="false" pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>

<head>
<title>Customer Portal</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Arial, sans-serif;
}

body {
	background: linear-gradient(135deg, #dbeafe, #fce7f3, #ede9fe);
	padding: 40px;
	min-height: 100vh;
}

/* Heading */
h2 {
	background: linear-gradient(90deg, #4f46e5, #9333ea);
	color: white;
	padding: 25px;
	text-align: center;
	border-radius: 15px;
	margin-bottom: 25px;
	font-size: 28px;
	box-shadow: 0 5px 15px rgba(79, 70, 229, 0.25);
}

/* Add Customer Link */
body>a {
	display: inline-block;
	background: linear-gradient(90deg, #059669, #10b981);
	color: white;
	padding: 12px 22px;
	text-decoration: none;
	border-radius: 8px;
	font-weight: bold;
	margin-bottom: 20px;
	transition: 0.3s;
}

body>a:hover {
	background: #047857;
	transform: translateY(-3px);
}

/* Table */
table {
	width: 100%;
	border-collapse: collapse;
	background: white;
	border-radius: 12px;
	overflow: hidden;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.12);
}

th {
	background: linear-gradient(90deg, #312e81, #6366f1);
	color: white;
	padding: 16px 12px;
	font-size: 14px;
	text-align: center;
}

td {
	padding: 13px 12px;
	text-align: center;
	border-bottom: 1px solid #e2e8f0;
	color: #334155;
	font-size: 13px;
}

tr:nth-child(even) {
	background: #eff6ff;
}

tr:nth-child(odd) {
	background: #ffffff;
}

tr:hover {
	background: #ddd6fe;
	transition: 0.3s;
}

/* Edit and Delete Links */
td a {
	display: inline-block;
	padding: 7px 12px;
	border-radius: 6px;
	text-decoration: none;
	font-weight: bold;
	font-size: 12px;
}

td a:first-child {
	background: #dbeafe;
	color: #1d4ed8;
}

td a:first-child:hover {
	background: #2563eb;
	color: white;
}

td a:last-child {
	background: #fee2e2;
	color: #dc2626;
}

td a:last-child:hover {
	background: #dc2626;
	color: white;
}

/* Responsive */
@media ( max-width : 768px) {
	body {
		padding: 15px;
	}
	table {
		font-size: 12px;
	}
	body {
		overflow-x: auto;
	}
}
</style>

</head>

<body>

	<h2>All Registered Customers</h2>
	<form action="searchCustomer" method="get">

		<input type="text" name="keyword"
			placeholder="Search by Name or Phone Number" required />

		<button type="submit">Search</button>

	</form>

	<a href="addCustomerForm">+ Add New Customer</a>

	<br>
	<br>

	<table border="1" cellpadding="8" cellspacing="0">

		<tr>
			<th>ID</th>
			<th>First Name</th>
			<th>Last Name</th>
			<th>Email</th>
			<th>Phone</th>
			<th>Gender</th>
			<th>DOB</th>
			<th>City</th>
			<th>State</th>
			<th>Customer Type</th>
			<th>Status</th>
			<th>Actions</th>
		</tr>

		<c:forEach var="Customer" items="${Customer}">

			<tr>

				<td>${Customer.customerId}</td>
				<td>${Customer.firstName}</td>
				<td>${Customer.lastName}</td>
				<td>${Customer.email}</td>
				<td>${Customer.phoneNumber}</td>
				<td>${Customer.gender}</td>
				<td>${Customer.dateOfBirth}</td>
				<td>${Customer.city}</td>
				<td>${Customer.state}</td>
				<td>${Customer.customerType}</td>
				<td>${Customer.status}</td>

				<td><a href="editCustomer/${Customer.customerId}">Edit</a> | <a
					href="deleteCustomer/${Customer.customerId}"
					onclick="return confirm('Are you sure?');"> Delete </a></td>

			</tr>

		</c:forEach>

	</table>

</body>
</html>
