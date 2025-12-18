<!-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %> -->
<!DOCTYPE html>
<html lang="en">
<head>
    <title>GreenStores - Your One-Stop Shop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="common.css">
    <style>
     
     :root {
            --primary-green: #2e7d32;
            --light-green: #4caf50;
            --lighter-green: #e8f5e9;
            --accent-yellow: #ffeb3b;
            --accent-red: #d32f2f;
        }
        
        .category-title {
            text-align: center;
            padding: 25px;
            font-size: 32px;
            font-weight: 700;
            color: var(--primary-green);
            background-color: #f1f8e9;
            border-top: 3px dashed var(--light-green);
            border-bottom: 3px dashed var(--light-green);
        }
        

    .carousel-container {
      max-width: 1100px;
      margin: 20px auto;
      position: relative;
      overflow: hidden;
      border-radius: 10px;
      background: white;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      padding: 10px 0;
    }

    .carousel-track {
      display: flex;
      transition: transform 0.8s ease;
    }

    .product-card {
      flex: 0 0 calc(100% / 3);
      text-align: center;
      padding: 10px;
    }

    .product-image img {
      width: 100%;
      height: 200px;
      object-fit: cover;
      border-radius: 12px;
      cursor: pointer;
      transition: transform 0.3s;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
    }

    .product-image img:hover {
      transform: scale(1.05);
    }

    .product-name {
      margin-top: 8px;
      font-weight: bold;
      color: #333;
    }

    /* Custom Carousel Control Buttons */
    .carousel-control-custom {
      position: absolute;
      top: 50%;
      transform: translateY(-50%);
      background: rgba(245, 245, 245, 0.954);
      color: white;
      border: none;
      width: 20px;
      height: 20px;
      border-radius: 50%;
      font-size: 20px;
      font-weight: bold;
      cursor: pointer;
      z-index: 100;
      display: flex;
      align-items: center;
      justify-content: center;
      transition: all 0.3s ease;
    }

    .carousel-control-custom:hover {
      background: rgba(243, 241, 241, 0.9);
      transform: translateY(-50%) scale(1.1);
    }

    .carousel-control-prev-custom {
      left: 10px;
    }

    .carousel-control-next-custom {
      right: 10px;
    }

    .carousel-indicators {
      display: flex;
      justify-content: center;
      gap: 8px;
      margin-top: 15px;
    }

    .carousel-indicator {
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background: #ccc;
      cursor: pointer;
      transition: background  0.3s ease;
    }

    .carousel-indicator.active {
      background: #4CAF50;
    }

    @media (max-width: 768px) {
      .product-card {
        flex: 0 0 calc(100% / 2);
      }
      .carousel-control-custom {
        width: 40px;
        height: 40px;
        font-size: 18px;
      }
    }

    @media (max-width: 576px) {
      .product-card {
        flex: 0 0 100%;
      }
      .carousel-control-custom {
        width: 35px;
        height: 35px;
        font-size: 16px;
      }
    }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <img src="./pic/logo.jpg" alt="logo" class="store-logo" border-radius="100%">
        <h3 class="store-name">GreenStores</h3>

        <div class="greenstore-info">
            <input type="text" placeholder="Drop Location" class="location-select" id="locationBox">
            <input type="text" placeholder="Search Items..." class="search-box" id="searchBox" onkeyup="searchItem()">
            <!-- Cart in header -->
            <div class="cart-container">
              <button class="cart-button" onclick="toggleCart()">
                🛒 Cart (<span id="cartCount">0</span>)
              </button>
            </div>
<button class="signbutton" onclick="toggleProfile()">👤 sign up</button>
        </div>
    </div>

    <!-- Navbar with scroll buttons -->
    <div class="nav-container">
        <button class="nav-scroll-btn" id="scrollLeft" disabled>&#8249;</button>
        
        <nav id="navbar">
            <a href="Home.html" data-icons="./pic/homelogo.jpg,./pic/homelogo2.jpg" class="active">
                <img src="./pic/homelogo.jpg" class="nav-icon"> Home
            </a>
            <a href="index1.html" data-icons="./pic/fruit2.jpg,./pic/fruit3.jpg">
                <img src="./pic/fruit2.jpg" class="nav-icon"> All Products
            </a>
            <a href="fruits.html" data-icons="./pic/fruits/Orange.jpg,./pic/fruits/kiwi.jpg,./pic/fruits/watermelon.jpg">
                <img src="./pic/fruits/Orange.jpg" class="nav-icon"> Fruits
            </a>
            <a href="vegetables.html" data-icons="./pic/veggies/carrot.jpg,./pic/veggies/tomato.jpg,./pic/veggies/ladiesfinger.jpg">
                <img src="./pic/veggies/carrot.jpg" class="nav-icon"> Vegetables
            </a>
            <a href="dryfruits.html" data-icons="./pic/dryfruits/Dates.jpg,./pic/dryfruits/Anjeer.jpg,./pic/dryfruits/Cashews.jpg">
                <img src="./pic/dryfruits/almond.png" class="nav-icon"> Dry Fruits
            </a>
            <a href="groceries.html" data-icons="./pic/groceries/white rice.jpg,./pic/groceries/wheat flour.jpg,./pic/groceries/chilli powder.jpg">
                <img src="./pic/groceries/white rice.jpg" class="nav-icon"> Groceries
            </a>
            <a href="sweets.html" data-icons="./pic/sweets/Rasagulla.jpg,./pic/sweets/Laddu.jpg,./pic/sweets/Kaju Katli.jpg">
                <img src="./pic/sweets/Rasagulla.jpg" class="nav-icon"> Sweets
            </a>
            <a href="skincares.html" data-icons="./pic/skincares/Sunscreen.jpg,./pic/skincares/Aloe Vera.jpg,./pic/skincares/rosebodywash.jpg">
                <img src="./pic/skincares/Sunscreen.jpg" class="nav-icon"> Skincares
            </a>
            <a href="dairyitems.html" data-icons="./pic/dairy/dairy1.jpg,./pic/dairy/dairy2.jpg,./pic/dairy/dairy3.jpg">
                <img src="./pic/dairy/milk.jpg" class="nav-icon"> Dairy Items
            </a>
            <a href="HomeDecorators.html" data-icons="./pic/decorators/decor1.jpg,./pic/decorators/decor2.jpg,./pic/decorators/decor3.jpg">
                <img src="./pic/decorators/decor1.jpg" class="nav-icon"> Home Decorators
            </a>
            <a href="Nursery.html" data-icons="./pic/nursery/plant1.jpg,./pic/nursery/plant2.jpg,./pic/nursery/plant3.jpg">
                <img src="./pic/nursery/plant1.jpg" class="nav-icon"> Nursery Plants
            </a>
            <a href="jutebags.html" data-icons="./pic/jutebags/bag1.jpg,./pic/jutebags/bag2.jpg,./pic/jutebags/bag3.jpg">
                <img src="./pic/jutebags/bag1.jpg" class="nav-icon"> Jute Bags
            </a>
             <a href="oils.html" data-icons="./pic/oils/almond oil.jpg,./pic/oils/coconut oil.jpg,./pic/oils/sunflower oil.jpg">
            <img src="./pic/oils/almond oil.jpg" class="nav-icon"> Oils
        </a>
        </nav>
        
        <button class="nav-scroll-btn" id="scrollRight">&#8250;</button>
    </div>

    <!-- Carousel Container -->
    <div class="carousel-container">
        <!-- Custom Control Buttons -->
        <button class="carousel-control-custom carousel-control-prev-custom" id="customPrevBtn">&lt;</button>
        <button class="carousel-control-custom carousel-control-next-custom" id="customNextBtn">&gt;</button>
        
        <div class="carousel-track" id="carouselTrack">
          <!-- Item 1 -->
          <div class="product-card">
            <a href="fruits.html">
              <div class="product-image"><img src="pic/fruits/guava.jpg" alt="Seasonal Fruits"></div>
              <div class="product-name">Seasonal Fruits</div>
            </a>
          </div>

          <!-- Item 2 -->
          <div class="product-card">
            <a href="vegetables.html">
              <div class="product-image"><img src="pic/veggies/tomato.jpg" alt="Fresh Veggies"></div>
              <div class="product-name">Fresh Veggies</div>
            </a>
          </div>

          <!-- Item 3 -->
          <div class="product-card">
            <a href="jutebags.html">
              <div class="product-image"><img src="pic/fruits/kiwi.jpg" alt="Jute Bags"></div>
              <div class="product-name">Jute Bags</div>
            </a>
          </div>

          <!-- Item 4 -->
          <div class="product-card">
            <a href="organic.html">
              <div class="product-image"><img src="pic/veggies/cauliflower.jpg" alt="Organic Line"></div>
              <div class="product-name">Organic Line</div>
            </a>
          </div>

          <!-- Item 5 -->
          <div class="product-card">
            <a href="berries.html">
              <div class="product-image"><img src="pic/veggies/cucumber.jpg" alt="Berry Collection"></div>
              <div class="product-name">Berry Collection</div>
            </a>
          </div>

          <!-- Item 6 -->
          <div class="product-card">
            <a href="roots.html">
              <div class="product-image"><img src="pic/fruits/watermelon.jpg" alt="Root Vegetables"></div>
              <div class="product-name">Root Vegetables</div>
            </a>
          </div>

          <!-- Item 7 -->
          <div class="product-card">
            <a href="citrus.html">
              <div class="product-image"><img src="pic/fruits/Orange.jpg" alt="Citrus Fruits"></div>
              <div class="product-name">Citrus Fruits</div>
            </a>
          </div>

          <!-- Item 8 -->
          <div class="product-card">
            <a href="greens.html">
              <div class="product-image"><img src="pic/veggies/onions.jpg" alt="Leafy Greens"></div>
              <div class="product-name">Leafy Greens</div>
            </a>
          </div>
        </div>
        
        <!-- Indicators -->
        <div class="carousel-indicators" id="carouselIndicators"></div>
    </div>

    <!-- Cart Modal -->
    <div id="cartModal" class="modal">
      <div class="modal-content">
        <span class="close" onclick="toggleCart()">&times;</span>
        <h2>Your Cart</h2>
        <ul id="cartItems"></ul>
        <p><b>Total:</b> ₹<span id="cartTotal">0</span></p>
        <button onclick="checkout()">Checkout</button>
      </div>
    </div>

    <!-- Scripts -->
    <script>
    // Search popup
    function searchItem() {
        let query = document.getElementById("searchBox").value.toLowerCase();
        if (query.length > 2) {
            document.getElementById("popupModal").style.display = "block";
            document.getElementById("popupTitle").innerText = "Search Result";
            document.getElementById("popupContent").innerText =
              "You searched for: " + query + "\n(This can be connected to DB)";
        }
    }
    function closeModal() {
        document.getElementById("popupModal").style.display = "none";
    }

    // Cart system
    let cart = [];
    function addToCart(name, price) {
        let item = cart.find(p => p.name === name);
        if (item) { item.qty++; }
        else { cart.push({ name: name, price: price, qty: 1 }); }
        updateCart();
    }
    function updateCart() {
        let cartCount = cart.reduce((sum, p) => sum + p.qty, 0);
        document.getElementById("cartCount").innerText = cartCount;

        let cartItems = document.getElementById("cartItems");
        cartItems.innerHTML = "";
        let total = 0;
        cart.forEach(p => {
            total += p.price * p.qty;
            let li = document.createElement("li");
            li.innerHTML = `${p.name} x ${p.qty} - ₹${p.price * p.qty} 
                <button onclick="removeFromCart('${p.name}')">❌</button>`;
            cartItems.appendChild(li);
        });
        document.getElementById("cartTotal").innerText = total;
    }
    function removeFromCart(name) {
        cart = cart.filter(p => p.name !== name);
        updateCart();
    }
    function toggleCart() {
        let modal = document.getElementById("cartModal");
        modal.style.display = (modal.style.display === "block") ? "none" : "block";
    }
    function checkout() {
        alert("Checkout feature coming soon!");
    }
    function toggleProfile() {
    window.location.href = "registration.jsp";
    }

    // Rotate Navbar Icons (images)
    function rotateIcons() {
        document.querySelectorAll("nav a").forEach(link => {
            let icons = link.getAttribute("data-icons").split(",");
            let img = link.querySelector("img");
            let current = icons.indexOf(img.getAttribute("src"));
            let next = (current + 1) % icons.length;
            img.src = icons[next];
        });
    }
    setInterval(rotateIcons, 1000); // change every second

    // Navbar scroll functionality
    document.addEventListener('DOMContentLoaded', function() {
        const navbar = document.getElementById('navbar');
        const scrollLeftBtn = document.getElementById('scrollLeft');
        const scrollRightBtn = document.getElementById('scrollRight');
        const navItems = document.querySelectorAll('nav a');
        
        // Set initial state of scroll buttons
        updateScrollButtons();
        
        // Add click event to scroll buttons
        scrollLeftBtn.addEventListener('click', function() {
            navbar.scrollBy({
                left: -200,
                behavior: 'smooth'
            });
        });
        
        scrollRightBtn.addEventListener('click', function() {
            navbar.scrollBy({
                left: 200,
                behavior: 'smooth'
            });
        });
        
        // Update scroll buttons visibility based on scroll position
        navbar.addEventListener('scroll', updateScrollButtons);
        
        // Update scroll buttons on window resize
        window.addEventListener('resize', updateScrollButtons);
        
        // Add click event to nav items
        navItems.forEach(item => {
            item.addEventListener('click', function() {
                // Remove active class from all items
                navItems.forEach(i => i.classList.remove('active'));
                // Add active class to clicked item
                this.classList.add('active');
            });
        });
        
        function updateScrollButtons() {
            // Show/hide left button
            if (navbar.scrollLeft <= 0) {
                scrollLeftBtn.disabled = true;
            } else {
                scrollLeftBtn.disabled = false;
            }
            
            // Show/hide right button
            if (navbar.scrollLeft >= navbar.scrollWidth - navbar.clientWidth - 1) {
                scrollRightBtn.disabled = true;
            } else {
                scrollRightBtn.disabled = false;
            }
        }
    });

    // Carousel functionality
    const track = document.getElementById('carouselTrack');
    const cards = Array.from(track.children);
    const indicatorsContainer = document.getElementById('carouselIndicators');
    const customPrevBtn = document.getElementById('customPrevBtn');
    const customNextBtn = document.getElementById('customNextBtn');
    
    const visible = 3;
    let index = 0;
    let isAutoScrolling = true;
    let autoScrollInterval;

    // Create indicators
    cards.forEach((_, i) => {
      const indicator = document.createElement('div');
      indicator.classList.add('carousel-indicator');
      if (i === 0) indicator.classList.add('active');
      indicator.addEventListener('click', () => {
        index = i;
        updateCarousel();
        resetAutoScroll();
      });
      indicatorsContainer.appendChild(indicator);
    });

    // Clone first few slides for smooth circular effect
    const clones = cards.slice(0, visible).map(card => card.cloneNode(true));
    clones.forEach(clone => track.appendChild(clone));

    function updateCarousel() {
      const cardWidth = cards[0].getBoundingClientRect().width;
      track.style.transform = `translateX(-${index * cardWidth}px)`;
      
      // Update indicators
      document.querySelectorAll('.carousel-indicator').forEach((indicator, i) => {
        indicator.classList.toggle('active', i === index);
      });
    }

    function nextSlide() {
      index++;
      updateCarousel();
      if (index >= cards.length) {
        setTimeout(() => {
          track.style.transition = 'none';
          index = 0;
          updateCarousel();
          requestAnimationFrame(() => track.style.transition = 'transform 0.8s ease');
        }, 800);
      }
    }

    function prevSlide() {
      index--;
      if (index < 0) {
        index = cards.length - 1;
        track.style.transition = 'none';
        updateCarousel();
        requestAnimationFrame(() => track.style.transition = 'transform 0.8s ease');
      } else {
        updateCarousel();
      }
    }

    function resetAutoScroll() {
      clearInterval(autoScrollInterval);
      if (isAutoScrolling) {
        autoScrollInterval = setInterval(nextSlide, 3000);
      }
    }

    // Add event listeners for custom buttons
    customPrevBtn.addEventListener('click', () => {
      prevSlide();
      resetAutoScroll();
    });

    customNextBtn.addEventListener('click', () => {
      nextSlide();
      resetAutoScroll();
    });

    // Auto scroll every 3s
    autoScrollInterval = setInterval(nextSlide, 3000);
    
    // Pause auto-scroll when hovering over carousel
    track.addEventListener('mouseenter', () => {
      clearInterval(autoScrollInterval);
    });
    
    // Resume auto-scroll when mouse leaves
    track.addEventListener('mouseleave', () => {
      if (isAutoScrolling) {
        autoScrollInterval = setInterval(nextSlide, 3000);
      }
    });
    </script>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>



<footer style="background: linear-gradient(90deg, #1b5e20, #43a047); color: white; text-align: center; padding: 25px 10px; font-family: Arial, sans-serif; margin-top: 80px; border-top-left-radius: 10px; border-top-right-radius: 10px;">
  <!-- 🟩 Top copyright line -->
  <p style="margin: 10px 0; font-weight: bold; font-size: 16px;">
    © 2025 Pranav Green Stores. All rights reserved.
  </p>

  <!-- 🟩 3-column layout -->
  <div style="display: flex; flex-wrap: wrap; justify-content: space-around; text-align: left; gap: 25px; margin-top: 15px; align-items: flex-start;">

    <!-- 📞 Contact Us -->
    <div style="flex: 0.8 1 180px; min-width: 100px;">
      <h3 id="contactTitle" style="text-align:center;">
        📞 Contact Us
      </h3>
      <div id="contactDetails" style="display: none; text-align: center;">
        <p style="margin: 8px 0;">
          Phone: <a href="tel:+917675951444" class="footer-link">+91 7675951444</a>
        </p>
        <p style="margin: 8px 0;">
          Email: <a href="mailto:pranavgreenstores@gmail.com" class="footer-link">pranavgreenstores@gmail.com</a>
        </p>
      </div>
    </div>

    <!-- 📍 Store Location -->
    <div style="flex: 0.8 1 180px; min-width: 100px; text-align:center;">
      <h3 >📍 Store Location</h3>
      <p style="margin: 8px 0;">
        <a href="https://maps.app.goo.gl/shBQfRZfxS22RGyFA?g_st=aw" target="_blank" class="footer-link-yellow">
          View on Google Maps
        </a>
      </p>
    </div>

    <!-- ℹ️ About Us -->
    <div style="flex: 1.5 1 280px; min-width: 180px; text-align:left;">
      <h3 id="aboutTitle" style="text-align:center;">
        ℹ️ About Us
      </h3>
      <div id="aboutDetails" style="display: none;">
        <p style="margin: 8px 0; line-height: 1.5; text-align: justify;">
          Welcome to <strong>Green Stores</strong>, your one-stop destination for fresh, natural, and chemical-free products. 🌿  
          We believe in bringing organic goodness straight from the farms to your doorstep, ensuring that every item you buy is pure, safe, and sustainably sourced.
        </p>
        <p style="margin: 8px 0; line-height: 1.5; text-align: justify;">
          At Green Stores, our mission is simple — to promote a healthy lifestyle while supporting local farmers and eco-friendly practices. 
          From nutritious groceries to organic oils, grains, and spices, every product is handpicked to maintain quality and freshness.
        </p>
        <p style="margin: 8px 0; line-height: 1.5; text-align: justify;">
          We’re not just an online store — we’re a community that cares about your health, the planet, and a sustainable future. 💚
        </p>
      </div>
    </div>
  </div>
</footer>

<!-- ✨ Footer CSS (no underline + hover effect) -->
<style>
  .footer-link {
    color: #fff;
    text-decoration: none;
    font-weight: bold;
    transition: color 0.3s ease;
  }
  .footer-link:hover {
    color: #c8e6c9;
  }

  .footer-link-yellow {
    color: #ffeb3b;
    text-decoration: none;
    font-weight: bold;
    transition: color 0.3s ease;
  }
  .footer-link-yellow:hover {
    color: #fff59d;
  }
</style>

<!-- 🧩 Toggle Scripts -->
<script>
  // Contact toggle
  document.getElementById("contactTitle").addEventListener("click", function() {
    const details = document.getElementById("contactDetails");
    details.style.display = details.style.display === "none" ? "block" : "none";
  });

  // About toggle
  document.getElementById("aboutTitle").addEventListener("click", function() {
    const about = document.getElementById("aboutDetails");
    about.style.display = about.style.display === "none" ? "block" : "none";
  });
</script>

</body>
</html>