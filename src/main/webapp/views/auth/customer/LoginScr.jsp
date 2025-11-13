<%-- 
    Document   : LoginScr
    Created on : Nov 13, 2025, 11:39:22 PM
    Author     : GIAP
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Login - Cinema Portal</title>
</head>
<body>
<div class="login-container">
    <div class="login-header">
        <h1> Customer Login</h1>
        <p>Welcome back! Please login to your account</p>
    </div>

    <form class="login-form" method="post" action="${pageContext.request.contextPath}/customer/login-submit">
        <!-- Phone Input -->
        <div class="form-group">
            <label for="phone">Phone Number</label>
            <div class="input-icon phone">
                <input
                        type="tel"
                        id="phone"
                        name="phone"
                        placeholder="Enter your phone number"
                        required
                        autocomplete="tel"
                />
            </div>
        </div>

        <!-- Password Input -->
        <div class="form-group">
            <label for="password">Password</label>
            <div class="input-icon password">
                <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="Enter your password"
                        required
                        autocomplete="current-password"
                />
            </div>
        </div>

        <!-- Submit Button -->
        <button type="submit" class="submit-btn">Login</button>

        <!-- Register Link -->
        <div class="form-footer">
            <p>Don't have an account?</p>
            <a href="${pageContext.request.contextPath}/customer/register" class="register-link">
                Create Account →
            </a>
        </div>
    </form>
</div>
</body>
</html>

