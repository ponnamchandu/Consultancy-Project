<%@ page import="java.sql.*, com.dao.AdminDAO"%>
<!DOCTYPE html>
<html>
<head>
<title>Admin - Approve Vendors</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body class="bg-light">
	<div class="container mt-5">
		<h2 class="text-center mb-4">Pending Vendor Approvals</h2>

		<%
        AdminDAO dao = new AdminDAO();
        Connection con = dao.getConnection();
        ResultSet rs = dao.getPendingVendors(con);
    %>

		<table class="table table-bordered table-hover">
			<thead class="table-dark">
				<tr>
					<th>vendorid</th>
					<th>username</th>
					<th>email</th>
					<th>password</th>
					<th>PANcard</th>
					<th>company</th>
					<th>phone</th>
					<th>Status</th>
					<th>Action</th>
				</tr>
			</thead>
			<tbody>
				<% while (rs.next()) { %>
				<% if(rs.getString("status").equalsIgnoreCase("pending")){ %>
				<tr>
					<td><%= rs.getString("id") %></td>
					<td><%= rs.getString("username") %></td>
					<td><%= rs.getString("email") %></td>
					<td><%= rs.getString("password") %></td>
					<td><%= rs.getString("PANcard") %></td>
					<td><%= rs.getString("company") %></td>
					<td><%= rs.getString("phone") %></td>
					<td><span class="badge bg-warning">Pending</span></td>
					<td><a
						href="AdminApproveServlet?id=<%= rs.getInt("id")%>&action=approve"
						class="btn btn-success btn-sm">Approve</a> <a
						href="AdminApproveServlet?id=<%= rs.getInt("id") %>&action=reject"
						class="btn btn-danger btn-sm">Reject</a></td>
				</tr>
				<% } %>
				<% } %>
			</tbody>
		</table>

		<% con.close(); %>

		<%
        String msg = request.getParameter("msg");
        if ("updated".equals(msg)) {
    %>
		<div class="alert alert-success text-center">Vendor status
			updated successfully!</div>
		<% } else if ("error".equals(msg)) { %>
		<div class="alert alert-danger text-center">Error updating
			vendor status!</div>
		<% } %>
	</div>
</body>
</html>
