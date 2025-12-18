package com.Controller;


import java.io.IOException;

import com.dao.VendorDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;




@WebServlet("/AdminApproveServlet")

public class AdminApproveServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));
		String action = request.getParameter("action");

		VendorDAO dao = new VendorDAO();
		String status = action.equals("approve") ? "Approved" : "Rejected";
		dao.updateStatus(id, status);

		response.sendRedirect("AdminApprove.jsp");
	}
}
