<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>

<%
    // Retrieve messages from the servlet (optional)
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password | GreenStores</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(to right, #004754, #bebd00);
        display: flex;
        align-items: center;
        justify-content: center;
        height: 100vh;
        font-family: 'Montserrat', sans-serif;
    }

    .forgot-card {
        background: #fff;
        border-radius: 20px;
        padding: 40px 35px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        width: 380px;
        animation: fadeIn 0.8s ease-in-out;
    }

    h3 {
        color: #004754;
        font-weight: 700;
        text-align: center;
        margin-bottom: 10px;
    }

    p {
        text-align: center;
        color: #777;
        margin-bottom: 25px;
        font-size: 15px;
    }

    .btn-reset {
        background-color: #bebd00;
        color: #fff;
        border: none;
        padding: 10px;
        border-radius: 8px;
        width: 100%;
        font-weight: 600;
        transition: all 0.3s ease;
    }

    .btn-reset:hover {
        background-color: #d9d700;
        transform: scale(1.05);
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    }

    .back-link {
        display: block;
        text-align: center;
        margin-top: 15px;
        color: #004754;
        text-decoration: none;
        font-weight: 500;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(40px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>
</head>

<body>

<div class="forgot-card">
    <h3>Forgot Password</h3>
    <p>Enter your registered email address and we’ll send you a reset link.</p>

    <!-- Success or error message display -->
    <% if (successMessage != null) { %>
        <div class="alert alert-success text-center"><%= successMessage %></div>
    <% } else if (errorMessage != null) { %>
        <div class="alert alert-danger text-center"><%= errorMessage %></div>
    <% } %>

    <form action="ForgotPasswordServlet" method="post">
        <div class="mb-3">
            <label for="email" class="form-label">Email Address</label>
            <input type="email" id="email" name="email" class="form-control" placeholder="Enter your registered email" required>
        </div>
        <button type="submit" class="btn-reset">Send Reset Link</button>
    </form>

    <a href="login.jsp" class="back-link">Back to Login</a>
</div>

</body>
</html>