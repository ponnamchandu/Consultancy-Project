<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Login | GreenStores</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background-color: #f8f9fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    .login-container {
        max-width: 450px;
        margin: 70px auto;
        padding: 30px;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    }
    .login-container h3 {
        font-weight: 600;
        color: #004754;
    }
    .btn-success {
        background-color: #008e45;
        border: none;
    }
    .btn-success:hover {
        background-color: #006e35;
    }
    a {
        text-decoration: none;
    }
</style>
</head>

<body>
    <div class="container">
        <div class="login-container">
            <h3 class="text-center mb-4">Login to GreenStores</h3>

          
            <form action="login" method="post">
                <div class="mb-3">
                    <label for="username" class="form-label">Username</label>
                    <input type="text" name="username" id="username" class="form-control" placeholder="Enter your username" required>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" name="password" id="password" class="form-control" placeholder="Enter your password" required>
                   
                </div>
                <% 
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) { 
            %>
                <div class="alert alert-danger text-center" role="alert">
                    <%= errorMessage %>
                </div>
            <% } %>

                <button type="submit" class="btn btn-success w-100">Login</button>

                <div class="text-end mt-2">
                    <a href="forgot-password.jsp" style="color: #004754; font-weight: 500;">Forgot Password?</a>
                </div>

                <p class="text-center mt-3">
                    Don’t have an account?
                    <a href="register.jsp" style="color: #004754; font-weight: 600;">Register</a>
                </p>
            </form>
        </div>
    </div>
</body>
</html>