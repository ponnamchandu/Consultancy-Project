<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>My Profile | GreenStores</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background-color: #f5f7fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    .profile-container {
        display: flex;
        flex-wrap: wrap;
        margin-top: 50px;
    }
    .sidebar {
        background-color: #fff;
        border-radius: 10px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        width: 260px;
        padding: 25px;
        margin-right: 30px;
    }
    .sidebar a {
        display: block;
        color: #333;
        text-decoration: none;
        margin-bottom: 12px;
        padding: 8px 10px;
        border-radius: 8px;
        transition: background 0.2s;
    }
    .sidebar a:hover {
        background-color: #e9ecef;
    }
    .main-content {
        flex: 1;
        background-color: #fff;
        border-radius: 10px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        padding: 30px;
    }
    .profile-header img {
        width: 90px;
        height: 90px;
        border-radius: 50%;
        object-fit: cover;
        border: 3px solid #0d6efd;
    }
</style>
</head>
<body>

<div class="container profile-container">

    <!-- Sidebar -->
    <div class="sidebar">
        <h4>My Account</h4>
        <a href="profile.jsp">Profile Overview</a>
        <a href="#">Orders</a>
        <a href="#">Addresses</a>
        <a href="#">Wishlist</a>
        <a href="#">Settings</a>
        <a href="login.jsp" class="text-danger fw-bold">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="profile-header d-flex align-items-center mb-3">
            <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="User Photo">
            <div class="ms-3">
                <h3><%= user.getFirstName() + " " + user.getLastName() %></h3>
                <p class="text-muted">@<%= user.getUsername() %></p>
            </div>
        </div>

        <div class="profile-details">
            <h5>Personal Information</h5>
            <hr>
            <p><strong>Email:</strong> <%= user.getEmail() %></p>
            <p><strong>Phone:</strong> <%= user.getPhone() %></p>

            <div class="mt-4">
                <a href="editProfile.jsp" class="btn btn-primary">Edit Profile</a>
            </div>
        </div>
    </div>
</div>



</body>
</html>