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
<title>Edit Profile | GreenStores</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background-color: #f5f7fa;
    }
    .edit-form {
        max-width: 600px;
        margin: 50px auto;
        background: #fff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
</style>
</head>
<body>

<div class="container">
    <form class="edit-form" action="updateProfile" method="post">
        <h3 class="mb-4 text-center text-primary">Edit Profile</h3>

        <div class="mb-3">
            <label>First Name</label>
            <input type="text" name="firstName" class="form-control" value="<%= user.getFirstName() %>" required>
        </div>
        <div class="mb-3">
            <label>Last Name</label>
            <input type="text" name="lastName" class="form-control" value="<%= user.getLastName() %>" required>
        </div>
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" value="<%= user.getEmail() %>" required>
 				  <% 
			    String error = request.getParameter("error");
			    if ("emailExists".equals(error)) { 
			%>
			    <div class="alert alert-danger text-center">
			        The email you entered already exists. Please use another one.
			    </div>
			<% 
			    } else if ("1".equals(error)) { 
			%>
			    <div class="alert alert-danger text-center">
			        Something went wrong while updating your profile. Try again.
			    </div>
			<% } %>   
        </div>
			      
        <div class="mb-3">
            <label>Phone</label>
            <input type="text" name="phone" class="form-control" value="<%= user.getPhone() %>">
        </div>

        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-primary">Save Changes</button>
            <a href="profile.jsp" class="btn btn-secondary">Cancel</a>
        </div>
    </form>
</div>


</body>
</html>