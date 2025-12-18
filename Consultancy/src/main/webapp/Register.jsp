<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Signup | Edu Consultancy</title>
  <style>
    /* Basic CSS styles - you can replace with your actual CSS file */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }
    
    body {
      font-family: Arial, sans-serif;
      line-height: 1.6;
    }
    
    .navbar {
      background: #333;
      color: white;
      padding: 1rem;
    }
    
    .nav-links {
      list-style: none;
      display: flex;
      justify-content: center;
    }
    
    .nav-links li {
      margin: 0 1rem;
    }
    
    .nav-links a {
      color: white;
      text-decoration: none;
    }
    
    .auth-section {
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 80vh;
      padding: 2rem;
    }
    
    .auth-container {
      background: #f4f4f4;
      padding: 2rem;
      border-radius: 8px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
      width: 100%;
      max-width: 400px;
    }
    
    .auth-container h1 {
      text-align: center;
      margin-bottom: 1rem;
    }
    
    .auth-container p {
      text-align: center;
      margin-bottom: 1.5rem;
    }
    
    .auth-container input {
      width: 100%;
      padding: 12px;
      margin: 8px 0;
      border: 1px solid #ddd;
      border-radius: 4px;
    }
    
    .auth-container button {
      width: 100%;
      padding: 12px;
      background: #333;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      margin-top: 1rem;
    }
    
    .auth-container button:hover {
      background: #555;
    }
    
    .auth-link {
      text-align: center;
      margin-top: 1rem;
    }
    
    .auth-link a {
      color: #333;
      text-decoration: none;
    }
    
    footer {
      background: #333;
      color: white;
      text-align: center;
      padding: 1rem;
      position: fixed;
      bottom: 0;
      width: 100%;
    }
    
    .error {
      color: red;
      font-size: 12px;
      margin-top: -5px;
      margin-bottom: 10px;
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar">
    <ul class="nav-links" id="nav-links">
      <li><a href="Home.jsp">Home</a></li>
      <li><a href="colleges.jsp">Colleges</a></li>
      <li><a href="contact.jsp">Contact</a></li>
      <li><a href="Login.jsp">Login</a></li>
    </ul>
  </nav>

  <!-- Signup Form Section -->
  <section class="auth-section">
    <div class="auth-container">
      <h1>Create Your Account</h1>
      <p>Sign up to get personalized B.Tech guidance.</p>

      <form id="signupForm" method="post" action="Register.jsp">
        <input type="text" id="name" name="name" placeholder="Full Name" required>
        <div id="nameError" class="error"></div>
        
        <input type="email" id="email" name="email" placeholder="Email" required>
        <div id="emailError" class="error"></div>
        
        <input type="tel" id="phone" name="phone" placeholder="Phone Number" required>
        <div id="phoneError" class="error"></div>
        
        <input type="text" id="city" name="city" placeholder="CITY" required>
        <div id="cityError" class="error"></div>
        
         <input type="text" id="state" name="state" placeholder="STATE" required>
        <div id="stateError" class="error"></div>
        
          <input type="password" id="password" name="password" placeholder="Create Password" required>
        <div id="passwordError" class="error"></div>
          <input type="password" id="re-enter password" name="re-enter password" placeholder="RE-ENTER PASSWORD" required>
        <div id="passwordError" class="error"></div>
        
        <button type="submit">Sign Up</button>
      </form>

      <p class="auth-link">
        Already have an account? <a href="Login.jsp">Login here</a>
      </p>
    </div>
  </section>

  <footer>
    <p>© 2023 Edu Consultancy | All Rights Reserved</p>
  </footer>

  <script>
    // Form validation
    document.getElementById('signupForm').addEventListener('submit', function(e) {
      e.preventDefault();
      
      let isValid = true;
      
      // Clear previous errors
      document.querySelectorAll('.error').forEach(error => error.innerHTML = '');
      
      // Name validation
      const name = document.getElementById('name').value.trim();
      if (name === '') {
        document.getElementById('nameError').innerHTML = 'Please enter your full name';
        isValid = false;
      } else if (name.length < 2) {
        document.getElementById('nameError').innerHTML = 'Name must be at least 2 characters';
        isValid = false;
      }
      
      // Email validation
      const email = document.getElementById('email').value.trim();
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (email === '') {
        document.getElementById('emailError').innerHTML = 'Please enter your email';
        isValid = false;
      } else if (!emailRegex.test(email)) {
        document.getElementById('emailError').innerHTML = 'Please enter a valid email address';
        isValid = false;
      }
      
      // Phone validation
      const phone = document.getElementById('phone').value.trim();
      const phoneRegex = /^[0-9]{10}$/;
      if (phone === '') {
        document.getElementById('phoneError').innerHTML = 'Please enter your phone number';
        isValid = false;
      } else if (!phoneRegex.test(phone)) {
        document.getElementById('phoneError').innerHTML = 'Please enter a valid 10-digit phone number';
        isValid = false;
      }
      
      // Password validation
      const password = document.getElementById('password').value;
      if (password === '') {
        document.getElementById('passwordError').innerHTML = 'Please enter a password';
        isValid = false;
      } else if (password.length < 6) {
        document.getElementById('passwordError').innerHTML = 'Password must be at least 6 characters';
        isValid = false;
      }
      
      // City validation
      const city = document.getElementById('city').value.trim();
      if (city === '') {
        document.getElementById('cityError').innerHTML = 'Please enter your city';
        isValid = false;
      }
      const city = document.getElementById('state').value.trim();
      if (city === '') {
        document.getElementById('stateError').innerHTML = 'Please enter your state';
        isValid = false;
      }
      
      // If valid, submit the form
      if (isValid) {
        // You can submit to JSP/Servlet here
        alert('Form validation successful! Ready for JSP processing.');
        this.submit(); // This will submit to register.jsp
      }
    });

    // Real-time validation on blur
    document.getElementById('name').addEventListener('blur', validateName);
    document.getElementById('email').addEventListener('blur', validateEmail);
    document.getElementById('phone').addEventListener('blur', validatePhone);
    document.getElementById('password').addEventListener('blur', validatePassword);
    document.getElementById('city').addEventListener('blur', validateCity);

    function validateName() {
      const name = document.getElementById('name').value.trim();
      const errorElement = document.getElementById('nameError');
      
      if (name === '') {
        errorElement.innerHTML = 'Please enter your full name';
        return false;
      } else if (name.length < 2) {
        errorElement.innerHTML = 'Name must be at least 2 characters';
        return false;
      } else {
        errorElement.innerHTML = '';
        return true;
      }
    }

    function validateEmail() {
      const email = document.getElementById('email').value.trim();
      const errorElement = document.getElementById('emailError');
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      
      if (email === '') {
        errorElement.innerHTML = 'Please enter your email';
        return false;
      } else if (!emailRegex.test(email)) {
        errorElement.innerHTML = 'Please enter a valid email address';
        return false;
      } else {
        errorElement.innerHTML = '';
        return true;
      }
    }

    function validatePhone() {
      const phone = document.getElementById('phone').value.trim();
      const errorElement = document.getElementById('phoneError');
      const phoneRegex = /^[0-9]{10}$/;
      
      if (phone === '') {
        errorElement.innerHTML = 'Please enter your phone number';
        return false;
      } else if (!phoneRegex.test(phone)) {
        errorElement.innerHTML = 'Please enter a valid 10-digit phone number';
        return false;
      } else {
        errorElement.innerHTML = '';
        return true;
      }
    }

    function validatePassword() {
      const password = document.getElementById('password').value;
      const errorElement = document.getElementById('passwordError');
      
      if (password === '') {
        errorElement.innerHTML = 'Please enter a password';
        return false;
      } else if (password.length < 6) {
        errorElement.innerHTML = 'Password must be at least 6 characters';
        return false;
      } else {
        errorElement.innerHTML = '';
        return true;
      }
    }

    function validateCity() {
      const city = document.getElementById('city').value.trim();
      const errorElement = document.getElementById('cityError');
      
      if (city === '') {
        errorElement.innerHTML = 'Please enter your city/state';
        return false;
      } else {
        errorElement.innerHTML = '';
        return true;
      }
    }
  </script>
  <script src="Common.js"></script>
</body>
</html>