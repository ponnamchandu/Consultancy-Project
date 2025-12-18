package com.controller;

import java.io.IOException;

import com.dao.ConsultancyDAO;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
      
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email=request.getParameter("email");
		String password =request.getParameter("password");
		
		ConsultancyDAO cd =new ConsultancyDAO();
		boolean Approved= cd.validate(email,password);
		if(Approved) {
			request.setAttribute("welcome"+email+"Login successfull !",cd);
			RequestDispatcher rd =request.getRequestDispatcher("Home.jsp");
			rd.forward(request, response);
			
		}else  {
			request.setAttribute("invalid credentials", cd);
			RequestDispatcher rd=request.getRequestDispatcher("Login.jsp");
			rd.forward(request, response);
		}
	}

	

}

