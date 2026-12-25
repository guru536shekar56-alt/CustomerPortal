<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Customer</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 30px;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
}

.container {
    width: 750px;
    margin: auto;
    background-color: white;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0px 5px 20px rgba(0, 0, 0, 0.3);
}

h2 {
    text-align: center;
    color: #5a4fcf;
    margin-bottom: 25px;
}

.form-group {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

.field {
    margin-bottom: 15px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
    color: #333;
}

input, select {
    width: 100%;
    padding: 11px;
    border: 1px solid #ccc;
    border-radius: 7px;
    font-size: 14px;
}

input:focus, select:focus {
    outline: none;
    border-color: #667eea;
    box-shadow: 0 0 5px #667eea;
}

.button-group {
    text-align: center;
    margin-top: 20px;
}

button {
    background: linear-gradient(135deg, #667eea, #764ba2);
    color: white;
    padding: 12px 35px;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #4834a3;
}

.home-link {
    display: inline-block;
    margin-top: 20px;
    color: #5a4fcf;
    text-decoration: none;
    font-weight: bold;
}

.home-link:hover {
    text-decoration: underline;
}

</style>
</head>

<body>

<div class="container">

    <h2>Customer Registration Form</h2>

    <form:form action="addCustomer" method="post"
        modelAttribute="customer">

        <div class="form-group">

            <div class="field">
                <label>First Name:</label>
                <form:input path="firstName" required="required"/>
            </div>

            <div class="field">
                <label>Last Name:</label>
                <form:input path="lastName" required="required"/>
            </div>

            <div class="field">
                <label>Email:</label>
                <form:input path="email" type="email" required="required"/>
            </div>

            <div class="field">
                <label>Phone Number:</label>
                <form:input path="phoneNumber" required="required"/>
            </div>

            <div class="field">
                <label>Gender:</label>
                <form:select path="gender">
                    <form:option value="" label="Select Gender"/>
                    <form:option value="Male" label="Male"/>
                    <form:option value="Female" label="Female"/>
                    <form:option value="Other" label="Other"/>
                </form:select>
            </div>

            <div class="field">
                <label>Date of Birth:</label>
                <form:input path="dateOfBirth" type="date"/>
            </div>

            <div class="field">
                <label>City:</label>
                <form:input path="city"/>
            </div>

            <div class="field">
                <label>State:</label>
                <form:input path="state"/>
            </div>

            <div class="field">
                <label>Country:</label>
                <form:input path="country"/>
            </div>

            <div class="field">
                <label>Postal Code:</label>
                <form:input path="postalCode"/>
            </div>

            <div class="field">
                <label>Customer Type:</label>
                <form:select path="customerType">
                    <form:option value="" label="Select Customer Type"/>
                    <form:option value="Regular" label="Regular"/>
                    <form:option value="Premium" label="Premium"/>
                </form:select>
            </div>

            <div class="field">
                <label>Registration Date:</label>
                <form:input path="registrationDate" type="date"/>
            </div>

            <div class="field">
                <label>Status:</label>
                <form:select path="status">
                    <form:option value="Active" label="Active"/>
                    <form:option value="Inactive" label="Inactive"/>
                </form:select>
            </div>

            <div class="field">
                <label>Address:</label>
                <form:input path="address"/>
            </div>

        </div>

        <div class="button-group">

            <button type="submit">Add Customer</button>

            <br>

            <a href="index.jsp" class="home-link">
                Back to Home
            </a>

        </div>

    </form:form>

</div>

</body>
</html>
