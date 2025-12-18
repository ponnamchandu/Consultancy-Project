<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String status = (String) request.getAttribute("status");
    String message = (String) request.getAttribute("message");
%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registration | GreenStores</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
	background-color: #f8f9fa;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	color: #333;
	line-height: 1.6;
}
.registration-container {
	max-width: 800px;
	margin: 40px auto;
	background: white;
	border-radius: 8px;
	box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
	padding: 0;
	overflow: hidden;
}
.registration-header {
	background-color: #2c3e50;
	color: white;
	padding: 25px 30px;
	border-bottom: 1px solid #eee;
}
.registration-header h1 {
	margin: 0;
	font-size: 28px;
	font-weight: 600;
	text-align: center;
}
.registration-body {
	padding: 30px;
}
.section {
	margin-bottom: 35px;
	padding-bottom: 25px;
	border-bottom: 1px solid #eaeaea;
}
.section:last-child {
	border-bottom: none;
}
.section-title {
	font-size: 20px;
	font-weight: 600;
	margin-bottom: 20px;
	color: #2c3e50;
	padding-bottom: 10px;
	border-bottom: 2px solid #f0f0f0;
}
.field-group {
	margin-bottom: 20px;
}
.field-label {
	font-weight: 600;
	margin-bottom: 8px;
	color: #2c3e50;
	display: block;
}
.field-input {
	width: 100%;
	padding: 12px 15px;
	border: 1px solid #ddd;
	border-radius: 4px;
	font-size: 16px;
	transition: border-color 0.3s;
}
.field-input:focus {
	border-color: #3498db;
	outline: none;
	box-shadow: 0 0 0 2px rgba(52, 152, 219, 0.2);
}
.field-hint {
	font-size: 14px;
	color: #7f8c8d;
	margin-top: 5px;
}
.form-row {
	display: flex;
	flex-wrap: wrap;
	margin: 0 -10px;
}
.form-col {
	flex: 1;
	padding: 0 10px;
	min-width: 200px;
}
.btn-next {
	background-color: #27ae60;
	color: white;
	border: none;
	padding: 12px 30px;
	font-size: 16px;
	font-weight: 600;
	border-radius: 4px;
	cursor: pointer;
	transition: background-color 0.3s;
	float: right;
}
.btn-next:hover {
	background-color: #219653;
}
.required::after {
	content: " *";
	color: #e74c3c;
}
.password-match {
	font-size: 14px;
	margin-top: 5px;
}
.password-match.valid {
	color: #27ae60;
}
.password-match.invalid {
	color: #e74c3c;
}
@media (max-width: 768px) {
	.form-col {
		flex: 100%;
		margin-bottom: 15px;
	}
	.registration-body {
		padding: 20px;
	}
}
</style>
</head>
<body>
	<div class="registration-container">
		<div class="registration-header">
			<h1>REGISTRATION</h1>
		</div>

		<div class="registration-body">
			<form id="registrationForm" action="register" method="post">
				<!-- Personal Details Section -->
				<div class="section">
					<h2 class="section-title">Personal Details</h2>

					<div class="form-row">
						<div class="form-col">
							<div class="field-group">
								<label class="field-label required">Full Name</label>
								<div class="field-hint">Enter your name</div>
								<div class="form-row">
									<div class="form-col">
										<input type="text" name="first_name" class="field-input" placeholder="First name" required>
									</div>
									<div class="form-col">
										<input type="text" name="last_name" class="field-input" placeholder="Last name" required>
									</div>
								</div>
							</div>
						</div>
					</div>

					<div class="form-row">
						<div class="form-col">
							<div class="field-group">
								<label class="field-label required">Email</label>
								<input type="email" name="email" class="field-input" placeholder="Enter your email" required>
							</div>
						</div>
					</div>

					<div class="form-row">
						<div class="form-col">
							<div class="field-group">
								<label class="field-label">Mobile number</label>
								<input type="tel" name="phone" pattern="[0-9]{10}" maxlength="10" class="field-input" placeholder="Enter 10-digit mobile number">
							</div>
						</div>
					</div>
				</div>

				<!-- Account Details Section -->
				<div class="section">
					<h2 class="section-title">Account Details</h2>

					<div class="form-row">
						<div class="form-col">
							<div class="field-group">
								<label class="field-label required">Username</label>
								<input type="text" name="username" class="field-input" placeholder="Choose a username" required>
							</div>
						</div>
					</div>

					<div class="form-row">
						<div class="form-col">
							<div class="field-group">
								<label class="field-label required">Password</label>
								<input type="password" id="password" name="password" class="field-input" placeholder="Create a password" required>
							</div>
						</div>
					</div>

					<div class="form-row">
						<div class="form-col">
							<div class="field-group">
								<label class="field-label required">Confirm Password</label>
								<input type="password" id="confirmPassword" name="confirm_password" class="field-input" placeholder="Confirm your password" required>
                                <div id="passwordMatchMessage" class="password-match"></div>
							</div>
						</div>
					</div>
				</div>

				<div class="text-center" style="clear: both; padding-top: 20px;">
					<button type="submit" class="btn-next">Register</button>
				</div>
				<p class="text-center mt-3">
					I have an account? <a href="login.jsp">Login</a>
				</p>
			</form>
		</div>
	</div>

	 <!-- Popup message + Redirect logic -->
    <script>
        <% if (status != null && message != null) { %>
            const status = "<%= status %>";
            const message = "<%= message %>";
            alert(message);

            if (status === "success") {
                // Redirect to login.jsp after popup
                window.location.href = "login.jsp";
            }
        <% } %>
    </script>
    
	<script>
        // Password confirmation validation
        document.getElementById('confirmPassword').addEventListener('input', function() {
            const password = document.getElementById('password').value;
            const confirmPassword = this.value;
            const messageElement = document.getElementById('passwordMatchMessage');
            
            if (confirmPassword === '') {
                messageElement.textContent = '';
                messageElement.className = 'password-match';
            } else if (password === confirmPassword) {
                messageElement.textContent = 'Passwords match!';
                messageElement.className = 'password-match valid';
            } else {
                messageElement.textContent = 'Passwords do not match!';
                messageElement.className = 'password-match invalid';
            }
        });

        // Form submission validation
        document.getElementById('registrationForm').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Please make sure your passwords match!');
                document.getElementById('password').focus();
            }
        });
    </script>


</body>
</html>