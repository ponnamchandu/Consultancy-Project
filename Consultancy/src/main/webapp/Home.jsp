<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Think India Consultancy</title>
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

  <!-- Admission Notice Bar -->
  <div class="admission-bar">
    <div class="scrolling-text">
      🎓 2026 Admissions Are Open Now! Apply for Guidance Today!
    </div>
  </div>

  <%-- Logo --%>
  <div class="logo-container">
    <img src="images/logo.jpg" alt="Think India Consultancy Logo" class="logo">
  </div>

  <section class="hero">
    <h2>Guidance for Students to Choose Best University</h2>
    <p>We help students choose the best university and branch based on their inter CGPA</p>
    <a href="Register.jsp" class="btn">Get Counseling</a>
  </section>

  <footer>
    <p>&copy; 2023 Think India Consultancy | All Rights Reserved</p>
  </footer>

  <script src="Common.js"></script>
</body>
</html>