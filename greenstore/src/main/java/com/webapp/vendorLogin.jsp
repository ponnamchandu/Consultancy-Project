<!-- vendor-login.jsp -->
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Vendor Login - Green Stores</title>
<style>
/* Basic Reset */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Arial', sans-serif;
}

body {
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.login-container {
	background: #fff;
	padding: 40px;
	border-radius: 12px;
	box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
	width: 400px;
	text-align: center;
}

.logo {
	color: #28a745;
	font-size: 28px;
	font-weight: bold;
	margin-bottom: 10px;
}

.tagline {
	color: #666;
	margin-bottom: 25px;
	font-size: 14px;
}

.login-container h2 {
	text-align: center;
	margin-bottom: 25px;
	color: #333;
	font-size: 24px;
}

.input-group {
	position: relative;
	margin-bottom: 20px;
}

.input-group input {
	width: 100%;
	padding: 12px 40px 12px 12px;
	border: 2px solid #e1e5e9;
	border-radius: 8px;
	outline: none;
	font-size: 14px;
	transition: all 0.3s ease;
}

.input-group input:focus {
	border-color: #28a745;
	box-shadow: 0 0 8px rgba(40, 167, 69, 0.3);
}

.toggle-password {
	position: absolute;
	top: 50%;
	right: 12px;
	transform: translateY(-50%);
	cursor: pointer;
	font-size: 14px;
	color: #666;
	background: none;
	border: none;
}

.login-btn {
	width: 100%;
	padding: 12px;
	background: #28a745;
	color: #fff;
	border: none;
	border-radius: 8px;
	font-size: 16px;
	cursor: pointer;
	transition: all 0.3s ease;
	font-weight: bold;
}

.login-btn:hover {
	background: #218838;
	transform: translateY(-2px);
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
}

.links {
	text-align: center;
	margin-top: 20px;
	font-size: 14px;
}

.links a {
	color: #28a745;
	text-decoration: none;
	margin: 0 10px;
}

.links a:hover {
	text-decoration: underline;
}

.error-message {
	color: #dc3545;
	background: #f8d7da;
	padding: 10px;
	border-radius: 5px;
	margin-bottom: 15px;
	border: 1px solid #f5c6cb;
}

.success-message {
	color: #155724;
	background: #d4edda;
	padding: 10px;
	border-radius: 5px;
	margin-bottom: 15px;
	border: 1px solid #c3e6cb;
}
</style>
</head>
<body>
	<div class="login-container">
		<div class="logo">GREEN STORES</div>
		<div class="tagline">Vendor Portal</div>
		<h2>Vendor Login</h2>

		

		<form action="vendorLogin" method="post">
			<div class="input-group">
				<input type="text" name="Username" placeholder="Username" required>
			</div>
			<div class="input-group">
				<input type="password" id="password" name="password"
					placeholder="Password" required>
					<button type="button" class="toggle-password"
					onclick="togglePassword()">Show</button>
			</div>
					
					
		<%-- Error Message --%>
		<%
		
		String msg = (String) request.getAttribute("msg");
		
		%>
		<div class="error-message"><%=msg%></div>
					
				
			<button type="submit" class="login-btn">Login</button>
		</form>

		<div class="links">
			<a href="vendorRegister.jsp">Create Vendor Account</a> <a href="#">Forgot
				Password?</a>
		</div>
	</div>

	<script>
		function togglePassword() {
			const passwordInput = document.getElementById('password');
			const toggle = document.querySelector('.toggle-password');
			if (passwordInput.type === 'password') {
				passwordInput.type = 'text';
				toggle.textContent = 'Hide';
			} else {
				passwordInput.type = 'password';
				toggle.textContent = 'Show';
			}
		}
	</script>
</body>
</html>