<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Student Login | Think India Consultancy</title>

  <!-- Google Font -->
  <link rel="stylesheet" href="login.css" />
  </head>

<body>
  <div class="login-container">
    <h2>Student Login</h2>

    <form id="loginForm">
      <div class="input-group">
        <label for="email">Email</label>
        <input type="email" id="email" name="email" placeholder="Enter your email" required />
      </div>

      <div class="input-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Enter your password" required />
      </div>

      <button type="submit" class="btn">Login</button>

      <div class="bottom-text">
        <p>Don’t have an account? <a href="Register.jsp">Signup</a></p>
      </div>
    </form>
  </div>

  <script>
    // Simple front-end login validation
    document.getElementById("loginForm").addEventListener("submit", function (e) {
      e.preventDefault();

      const email = document.getElementById("email").value.trim();
      const password = document.getElementById("password").value.trim();

      if (email === "" || password === "") {
        alert("Please fill in all fields!");
        return;
      }

      alert("Login successful (for demo purpose)");
      window.location.href = "colleges.jsp"; 
    });
  </script>
</body>
</html>
