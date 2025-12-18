package com.Controller;

//VendorRegisterServlet.java

import java.io.IOException;

import com.dao.VendorDAO;
import com.model.VendorsLogin;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/vendorRegister")

public class VendorRegisterServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		VendorsLogin vl = new VendorsLogin();
		vl.setUsername(request.getParameter("Username"));
		vl.setEmail(request.getParameter("email"));
		vl.setPassword(request.getParameter("password"));
		vl.setPANcard(request.getParameter("PANcard"));
		vl.setCompanyName(request.getParameter("companyName"));
		vl.setPhone(request.getParameter("phone"));
		System.out.println(vl);
		VendorDAO dao = new VendorDAO();
		String result = dao.registerVendor(vl);

		if (result.equals("success")) {
			request.setAttribute("msg", "Registration successful! Await admin approval.");
			RequestDispatcher rd = request.getRequestDispatcher("vendorLogin.jsp");
			rd.forward(request, response);
		} else if (result.equals("duplicate")) {
			request.setAttribute("msg", "Username or Email already exists.");
			RequestDispatcher rd = request.getRequestDispatcher("vendorLogin.jsp");
			rd.forward(request, response);
		} else {
			request.setAttribute("msg", "Error during registration.");
			RequestDispatcher rd = request.getRequestDispatcher("vendorRegister.jsp");
			rd.forward(request, response);
		}
	}
}
