package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.dao.ConsultancyDAO;
import com.model.Consultancy;

@WebServlet("/Register")
public class RegisterServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		Consultancy c = new Consultancy();
		c.setFullname(request.getParameter("fullname"));
		c.setEmail(request.getParameter("Email"));
		c.setMobileno(request.getParameter("mobileno"));
		c.setCity(request.getParameter("city"));
		c.setState(request.getParameter("state"));
		c.setPassword(request.getParameter("password"));

		ConsultancyDAO co = new ConsultancyDAO();
		String result = co.consultancyRegister(c);

		if (result.equals("success")) {
			request.getAttribute("registration successful");
			RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
			rd.forward(request, response);

		} else if (result.equals("duplicate")) {
			request.getAttribute("email already exist");
			RequestDispatcher rd = request.getRequestDispatcher("Register.jsp");
			rd.forward(request, response);

		} else {
			request.getAttribute("Error During Registration");
			RequestDispatcher rd = request.getRequestDispatcher("Register.jsp");
			rd.forward(request, response);
		}

	}
}
