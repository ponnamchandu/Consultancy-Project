<!-- vendor-dashboard.jsp -->
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Vendor Dashboard - Green Stores</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Arial', sans-serif;
}

body {
	background: #f5f5f5;
}

.header {
	background: white;
	padding: 15px 30px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.logo {
	color: #28a745;
	font-size: 24px;
	font-weight: bold;
}

.user-info {
	display: flex;
	align-items: center;
	gap: 15px;
}

.logout-btn {
	background: #dc3545;
	color: white;
	padding: 8px 15px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
	text-decoration: none;
}

.container {
	max-width: 1200px;
	margin: 30px auto;
	padding: 0 20px;
}

.welcome-section {
	background: linear-gradient(135deg, #28a745, #20c997);
	color: white;
	padding: 30px;
	border-radius: 10px;
	margin-bottom: 30px;
}

.stats {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
	gap: 20px;
	margin-bottom: 30px;
}

.stat-card {
	background: white;
	padding: 25px;
	border-radius: 10px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
	text-align: center;
}

.stat-number {
	font-size: 2em;
	font-weight: bold;
	color: #28a745;
	margin-bottom: 10px;
}

.menu {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
	gap: 20px;
}

.menu-item {
	background: white;
	padding: 25px;
	border-radius: 10px;
	text-align: center;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
	text-decoration: none;
	color: #333;
	transition: all 0.3s ease;
}

.menu-item:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
	background: #28a745;
	color: white;
}

.menu-icon {
	font-size: 2em;
	margin-bottom: 10px;
}
</style>
</head>
<body>
	<div class="header">
		<div class="logo">GREEN STORES</div>
		<div class="user-info">
			<span>Welcome, <%= session.getAttribute("username") %></span> <a
				href="vendorLogin.jsp" class="logout-btn">Logout</a>
		</div>
	</div>

	<div class="container">
		<div class="welcome-section">
			<h1>Vendor Dashboard</h1>
			<p>Manage your products, orders, and grow your business with
				Green Stores</p>
		</div>

		<div class="stats">
			<div class="stat-card">
				<div class="stat-number">12</div>
				<div>Total Products</div>
			</div>
			<div class="stat-card">
				<div class="stat-number">8</div>
				<div>Pending Orders</div>
			</div>
			<div class="stat-card">
				<div class="stat-number">₹24,580</div>
				<div>This Month Revenue</div>
			</div>
			<div class="stat-card">
				<div class="stat-number">4.8★</div>
				<div>Customer Rating</div>
			</div>
		</div>

		<div class="menu">
			<a href="#" class="menu-item">
				<div class="menu-icon">📦</div>
				<h3>Products</h3>
				<p>Manage your product catalog</p>
			</a> <a href="#" class="menu-item">
				<div class="menu-icon">🛒</div>
				<h3>Orders</h3>
				<p>View and process orders</p>
			</a> <a href="#" class="menu-item">
				<div class="menu-icon">📊</div>
				<h3>Inventory</h3>
				<p>Manage stock levels</p>
			</a> <a href="#" class="menu-item">
				<div class="menu-icon">📈</div>
				<h3>Analytics</h3>
				<p>Sales reports & insights</p>
			</a> <a href="#" class="menu-item">
				<div class="menu-icon">👤</div>
				<h3>Profile</h3>
				<p>Update vendor information</p>
			</a> <a href="#" class="menu-item">
				<div class="menu-icon">💬</div>
				<h3>Support</h3>
				<p>Get help & support</p>
			</a>
		</div>
	</div>
</body>
</html>