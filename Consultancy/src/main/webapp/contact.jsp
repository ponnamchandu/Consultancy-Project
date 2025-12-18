<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Contact Us | Think India Consultancy</title>
  <link rel="stylesheet" href="Style.css">
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar">
    <ul class="nav-links" id="nav-links">
      <li><a href="Home.jsp">Home</a></li>
      <li><a href="about.jsp">About</a></li>
      <li><a href="contact.jsp">Contact</a></li>
    </ul>
  </nav>

  <!-- Contact Section -->
  <section class="contact-section">
    <h1>Contact Us</h1>
    <p>We offer B.Tech admission guidance. Reach out to us anytime!</p>

    <div class="contact-container">
      <!-- Left side: Form -->
      <div class="contact-form">
        <form action="${pageContext.request.contextPath}/contact" method="post">
          <label for="name">Full Name</label>
          <input type="text" id="name" name="name" placeholder="Enter your name" required>

          <label for="email">Email</label>
          <input type="email" id="email" name="email" placeholder="Enter your email" required>

          <label for="phone">Phone Number</label>
          <input type="tel" id="phone" name="phone" placeholder="Enter your phone number">

          <label for="message">Message</label>
          <textarea id="message" name="message" rows="5" placeholder="Write your message" required></textarea>

          <button type="submit">Send Message</button>
        </form>
      </div>

      <!-- Right side: Contact Info -->
      <div class="contact-info">
        <h3>Contact Details</h3>
        <p><strong>Founder:</strong> Shaik Arshad (Advocate)</p>
        <p><strong>Phone:</strong> +91 98842 77766</p>
        <p><strong>Email:</strong> info@thinkindiaconsultancy.in</p>
        <p><strong>Address:</strong> Ongole, Andhra Pradesh, India</p>

        <div class="social-links">
          <a href="#"><img src="images/instagram.png" alt="Instagram"></a>
          <a href="#"><img src="images/facebook.png" alt="Facebook"></a>
          <a href="#"><img src="images/twitter.png" alt="Twitter"></a>
          <a href="#"><img src="images/linkedin.png" alt="LinkedIn"></a>
        </div>

        <div class="office-hours">
          <h4>Office Hours</h4>
          <p>Monday - Saturday: 9:00 AM - 6:00 PM</p>
          <p>Sunday: Closed</p>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    <p>© 2023 Think India Consultancy | B.Tech Guidance Across North and South Universities</p>
  </footer>

  <script src="Common.js"></script>
</body>
</html>