<%-- 
    Document   : index
    Created on : Nov 13, 2025, 11:36:35 PM
    Author     : GIAP
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cinema Management System - Welcome</title>
</head>
<body>
<div class="container">
    <h1>?Cinema Portal</h1>
    <p class="subtitle">Welcome to Our Cinema Management System</p>

    <ul class="menu-list">
        <li class="menu-item">
            <a href="${pageContext.request.contextPath}/customer/login" class="menu-link">
                Customer Login
            </a>
        </li>
        <li class="menu-item">
            <a href="${pageContext.request.contextPath}/customer/register" class="menu-link">
                Customer Registration
            </a>
        </li>
        <li class="menu-item">
            <a href="${pageContext.request.contextPath}/staff/login" class="menu-link">
                Staff Login
            </a>
        </li>
    </ul>
</div>
</body>
</html>

