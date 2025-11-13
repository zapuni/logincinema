<%-- 
    Document   : Home
    Created on : Nov 13, 2025, 11:34:18 PM
    Author     : GIAP
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<body>
<h2 style="text-align: center;">Home</h2>
<h4>Welcome, <strong>${customer.name}</strong></h4>
<a href="${pageContext.request.contextPath}/movies">Purchases online ticket</a>
</body>
</html>
