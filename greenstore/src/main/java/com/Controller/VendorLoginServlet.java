
package com.Controller;

import java.io.IOException;
import com.model.VendorsLogin;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.dao.VendorDAO;

@WebServlet("/vendorLogin")

public class VendorLoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");

		VendorDAO dao = new VendorDAO();
		boolean approved = dao.isVendorApproved(username, password);

		if (approved) {
			request.setAttribute("msg", "Welcome " + username + "! Login successful.");
			RequestDispatcher rd = request.getRequestDispatcher("vendorDashboard.jsp");
			rd.forward(request, response);
		} else {
			request.setAttribute("msg", "Your account is pending approval or invalid credentials.");
			RequestDispatcher rd = request.getRequestDispatcher("vendorLogin.jsp");
			rd.forward(request, response);
		}
	}
}
