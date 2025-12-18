package com.Controller;

import java.io.IOException;
import com.dao.UserDAO;
import com.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Get new data from form
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        
     // ✅ Check if the email already exists (for another user)
        if (userDAO.emailExists(email, user.getId())) {
            response.sendRedirect("editProfile.jsp?error=emailExists");
            return;
        }
        
        // Update user object
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setEmail(email);
        user.setPhone(phone);

        boolean updated = userDAO.updateUser(user);

        if (updated) {
            session.setAttribute("user", user); // refresh session data
            response.sendRedirect("profile.jsp?success=1");
        } else {
            response.sendRedirect("editProfile.jsp?error=1");
        }
    }
}