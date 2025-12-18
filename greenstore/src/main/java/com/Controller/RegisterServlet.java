package com.Controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.model.User;
import com.dao.UserDAO;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔹 Read form data
        String firstName = request.getParameter("first_name");
        String lastName = request.getParameter("last_name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        // 🔹 Create User object
        User user = new User();
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setEmail(email);
        user.setUsername(username);
        user.setPassword(password);
        user.setPhone(phone);

        // 🔹 Call DAO to save user
        UserDAO userDAO = new UserDAO();
        boolean isRegistered = userDAO.registerUser(user);

        // 🔹 Set response content type
        response.setContentType("text/html;charset=UTF-8");

        // 🔹 Show popup and redirect
        if (isRegistered) {
            // Registration success → show alert then redirect to login.jsp
            response.getWriter().println(
                "<script type='text/javascript'>"
              + "alert('✅ Registration successful! You can now log in.');"
              + "window.location='login.jsp';"
              + "</script>"
            );
        } else {
            // Registration failed → show alert and stay on register.jsp
            response.getWriter().println(
                "<script type='text/javascript'>"
              + "alert('❌ Registration failed! Please try again.');"
              + "window.location='register.jsp';"
              + "</script>"
            );
        }
    }
}