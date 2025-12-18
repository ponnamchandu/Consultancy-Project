function navigateToProductPage(productName) {
    const productSlug = productName.toLowerCase().replace(/\s+/g, '-');
    const productPageUrl = `product-${productSlug}.jsp`;
    window.location.href = productPageUrl;
}

// Hamburger menu functionality
const hamburgerBtn = document.getElementById('hamburgerBtn');
const sidebar = document.getElementById('sidebar');
const overlay = document.getElementById('overlay');

if (hamburgerBtn && sidebar && overlay) {
    hamburgerBtn.addEventListener('click', () => {
        sidebar.classList.toggle('active');
        overlay.classList.toggle('active');
    });

    overlay.addEventListener('click', () => {
        sidebar.classList.remove('active');
        overlay.classList.remove('active');
    });
}

// Products data
const productsData = {
    fruits: [
      { name: "Apple", price: "₹120 / kg", image: "./pic/fruits/apple.jpg" },
      { name: "Banana", price: "₹50 / dozen", image: "./pic/fruits/banana.jpg" },
      { name: "Orange", price: "₹80 / kg", image: "./pic/fruits/orange.jpg" },
      { name: "Mango", price: "₹150 / kg", image: "./pic/fruits/mango.jpg" },
      { name: "Grapes", price: "₹90 / kg", image: "./pic/fruits/grapes.jpg" },
      { name: "Pineapple", price: "₹70 / piece", image: "./pic/fruits/pineapple.jpg" },
      { name: "Watermelon", price: "₹40 / kg", image: "./pic/fruits/watermelon.jpg" },
      { name: "Papaya", price: "₹60 / kg", image: "./pic/fruits/papaya.jpg" },
      { name: "Guava", price: "₹50 / kg", image: "./pic/fruits/guava.jpg" },
      { name: "Pomegranate", price: "₹180 / kg", image: "./pic/fruits/pomegranate.jpg" }
    ],
    vegetables: [
      { name: "Carrot", price: "₹35 / kg", image: "./pic/vegetables/carrot.jpg" },
      { name: "Tomato", price: "₹30 / kg", image: "./pic/vegetables/tomato.jpg" },
      { name: "Potato", price: "₹25 / kg", image: "./pic/vegetables/potato.jpg" },
      { name: "Onion", price: "₹40 / kg", image: "./pic/vegetables/onion.jpg" },
      { name: "Capsicum", price: "₹80 / kg", image: "./pic/vegetables/capsicum.jpg" },
      { name: "Cabbage", price: "₹20 / kg", image: "./pic/vegetables/cabbage.jpg" },
      { name: "Cauliflower", price: "₹40 / kg", image: "./pic/vegetables/cauliflower.jpg" },
      { name: "Broccoli", price: "₹60 / kg", image: "./pic/vegetables/broccoli.jpg" },
      { name: "Spinach", price: "₹30 / kg", image: "./pic/vegetables/spinach.jpg" },
      { name: "Lettuce", price: "₹50 / kg", image: "./pic/vegetables/lettuce.jpg" }
    ],
    dryfruits: [
      { name: "Almonds", price: "₹800 / kg", image: "./pic/dryfruits/almonds.jpg" },
      { name: "Cashews", price: "₹900 / kg", image: "./pic/dryfruits/cashews.jpg" },
      { name: "Walnuts", price: "₹700 / kg", image: "./pic/dryfruits/walnuts.jpg" },
      { name: "Pistachios", price: "₹1000 / kg", image: "./pic/dryfruits/pistachios.jpg" },
      { name: "Raisins", price: "₹200 / kg", image: "./pic/dryfruits/raisins.jpg" },
      { name: "Dates", price: "₹400 / kg", image: "./pic/dryfruits/dates.jpg" },
      { name: "Figs", price: "₹600 / kg", image: "./pic/dryfruits/figs.jpg" },
      { name: "Apricots", price: "₹500 / kg", image: "./pic/dryfruits/apricots.jpg" },
      { name: "Prunes", price: "₹350 / kg", image: "./pic/dryfruits/prunes.jpg" },
      { name: "Hazelnuts", price: "₹850 / kg", image: "./pic/dryfruits/hazelnuts.jpg" }
    ],
    groceries: [
      { name: "Basmati Rice", price: "₹90 / kg", image: "./pic/groceries/rice.jpg" },
      { name: "Wheat Flour", price: "₹40 / kg", image: "./pic/groceries/flour.jpg" },
      { name: "Sugar", price: "₹45 / kg", image: "./pic/groceries/sugar.jpg" },
      { name: "Salt", price: "₹20 / kg", image: "./pic/groceries/salt.jpg" },
      { name: "Tea", price: "₹300 / kg", image: "./pic/groceries/tea.jpg" },
      { name: "Coffee", price: "₹500 / kg", image: "./pic/groceries/coffee.jpg" },
      { name: "Lentils", price: "₹80 / kg", image: "./pic/groceries/lentils.jpg" },
      { name: "Chickpeas", price: "₹70 / kg", image: "./pic/groceries/chickpeas.jpg" },
      { name: "Kidney Beans", price: "₹90 / kg", image: "./pic/groceries/kidney_beans.jpg" },
      { name: "Black Beans", price: "₹100 / kg", image: "./pic/groceries/black_beans.jpg" }
    ],
    sweets: [
      { name: "Gulab Jamun", price: "₹150 / dozen", image: "./pic/sweets/gulabjamun.jpg" },
      { name: "Rasgulla", price: "₹120 / dozen", image: "./pic/sweets/rasgulla.jpg" },
      { name: "Jalebi", price: "₹100 / kg", image: "./pic/sweets/jalebi.jpg" },
      { name: "Laddu", price: "₹200 / kg", image: "./pic/sweets/ladoo.jpg" },
      { name: "Kobbari Laddu", price: "₹250 / kg", image: "./pic/sweets/kobbariladdu.jpg" },
        { name: "Barfi", price: "₹220 / kg", image: "./pic/sweets/barfi.jpg" },
        { name: "Peda", price: "₹180 / kg", image: "./pic/sweets/peda.jpg" },
        { name: "Halwa", price: "₹160 / kg", image: "./pic/sweets/halwa.jpg" },
        { name: "Kulfi", price: "₹80 / piece", image: "./pic/sweets/kulfi.jpg" },
        { name: "Mysore Pak", price: "₹300 / kg", image: "./pic/sweets/mysorepak.jpg" }
    ],
    skincares: [
      { name: "Face Wash", price: "₹200", image: "./pic/skincare/facewash.jpg" },
      { name: "Moisturizer", price: "₹300", image: "./pic/skincare/moisturizer.jpg" },
      { name: "Sunscreen", price: "₹400", image: "./pic/skincare/sunscreen.jpg" },
      { name: "Lip Balm", price: "₹150", image: "./pic/skincare/lipbalm.jpg" },
      { name: "Face Mask", price: "₹250", image: "./pic/skincare/facemask.jpg" },
        { name: "Toner", price: "₹220", image: "./pic/skincare/toner.jpg" },
        { name: "Serum", price: "₹500", image: "./pic/skincare/serum.jpg" },
        { name: "Exfoliator", price: "₹350", image: "./pic/skincare/exfoliator.jpg" },
        { name: "Eye Cream", price: "₹450", image: "./pic/skincare/eyecream.jpg" },
        { name: "Makeup Remover", price: "₹300", image: "./pic/skincare/makeupremover.jpg" }
    ],
    dairyitems: [
      { name: "Milk", price: "₹50 / L", image: "./pic/dairy/milk.jpg" },
      { name: "Yogurt", price: "₹40 / kg", image: "./pic/dairy/yogurt.jpg" },   
        { name: "Cheese", price: "₹600 / kg", image: "./pic/dairy/cheese.jpg" },
        { name: "Butter", price: "₹450 / kg", image: "./pic/dairy/butter.jpg" },
        { name: "Ghee", price: "₹800 / kg", image: "./pic/dairy/ghee.jpg" },
        { name: "Paneer", price: "₹300 / kg", image: "./pic/dairy/paneer.jpg" },
        { name: "Cream", price: "₹200 / kg", image: "./pic/dairy/cream.jpg" },
        { name: "Curd", price: "₹60 / kg", image: "./pic/dairy/curd.jpg" },
        { name: "Ice Cream", price: "₹150 / L", image: "./pic/dairy/icecream.jpg" },
        { name: "Condensed Milk", price: "₹250 / can", image: "./pic/dairy/condensedmilk.jpg" }


    ],
    homedecorators: [
      { name: "Vase", price: "₹500", image: "./pic/homedecorators/vase.jpg" },
      { name: "Wall Art", price: "₹1200", image: "./pic/homedecorators/wallart.jpg" },
        { name: "Candle Holder", price: "₹300", image: "./pic/homedecorators/candleholder.jpg" },
        { name: "Photo Frame", price: "₹400", image: "./pic/homedecorators/photoframe.jpg" },
        { name: "Decorative Bowl", price: "₹600", image: "./pic/homedecorators/decorativebowl.jpg" },
        { name: "Table Lamp", price: "₹1500", image: "./pic/homedecorators/tablelamp.jpg" },
        { name: "Throw Pillow", price: "₹800", image: "./pic/homedecorators/throwpillow.jpg" },
        { name: "Curtains", price: "₹1000", image: "./pic/homedecorators/curtains.jpg" },
        { name: "Rug", price: "₹2000", image: "./pic/homedecorators/rug.jpg" },
        { name: "Clock", price: "₹700", image: "./pic/homedecorators/clock.jpg" }
    ],
    nursery: [
      { name: "Succulent", price: "₹150", image: "./pic/nurseryplants/succulent.jpg" },
      { name: "Fern", price: "₹200", image: "./pic/nurseryplants/fern.jpg" },
      { name: "Bamboo", price: "₹300", image: "./pic/nurseryplants/bamboo.jpg" },
      { name: "Snake Plant", price: "₹250", image: "./pic/nurseryplants/snakeplant.jpg" },
        { name: "Aloe Vera", price: "₹180", image: "./pic/nurseryplants/aloevera.jpg" },
        { name: "Peace Lily", price: "₹350", image: "./pic/nurseryplants/peacelily.jpg" },
        { name: "Spider Plant", price: "₹220", image: "./pic/nurseryplants/spiderplant.jpg" },
        { name: "Cactus", price: "₹160", image: "./pic/nurseryplants/cactus.jpg" },
        { name: "Money Plant", price: "₹280", image: "./pic/nurseryplants/moneyplant.jpg" },
        { name: "Orchid", price: "₹400", image: "./pic/nurseryplants/orchid.jpg" }
    ],  
    "jute-bags": [
      { name: "Jute Tote Bag", price: "₹250", image: "./pic/jutebags/tote.jpg" },
      { name: "Jute Shopper", price: "₹300", image: "./pic/jutebags/shopper.jpg" },
      { name: "Jute Backpack", price: "₹400", image: "./pic/jutebags/backpack.jpg" },
      { name: "Jute Lunch Bag", price: "₹200", image: "./pic/jutebags/lunch.jpg" },
      { name: "Jute Wine Bag", price: "₹350", image: "./pic/jutebags/wine.jpg" },
      { name: "Jute Beach Bag", price: "₹320", image: "./pic/jutebags/beach.jpg" },
      { name: "Jute Gym Bag", price: "₹380", image: "./pic/jutebags/gym.jpg" },
      { name: "Jute Laptop Bag", price: "₹450", image: "./pic/jutebags/laptop.jpg" },
      { name: "Jute Drawstring Bag", price: "₹180", image: "./pic/jutebags/drawstring.jpg" },
      { name: "Jute Messenger Bag", price: "₹420", image: "./pic/jutebags/messenger.jpg" }
    ],
    oils: [
      { name: "Sunflower Oil", price: "₹180 / L", image: "./pic/oils/sunflower.jpg" },
      { name: "Olive Oil", price: "₹420 / L", image: "./pic/oils/olive.jpg" },
      { name: "Coconut Oil", price: "₹200 / L", image: "./pic/oils/coconut.jpg" },
      { name: "Mustard Oil", price: "₹150 / L", image: "./pic/oils/mustard.jpg" },
      { name: "Sesame Oil", price: "₹250 / L", image: "./pic/oils/sesame.jpg" },
      { name: "Groundnut Oil", price: "₹170 / L", image: "./pic/oils/groundnut.jpg" },
      { name: "Rice Bran Oil", price: "₹160 / L", image: "./pic/oils/rice_bran.jpg" },
      { name: "Palm Oil", price: "₹140 / L", image: "./pic/oils/palm.jpg" },
      { name: "Safflower Oil", price: "₹220 / L", image: "./pic/oils/safflower.jpg" },
      { name: "Avocado Oil", price: "₹600 / L", image: "./pic/oils/avocado.jpg" }
    ]
};

// Category functions
function showCategory(category) {
    const sections = document.querySelectorAll('.category-section');
    sections.forEach(section => {
        section.classList.remove('active');
    });
    
    const selectedSection = document.getElementById(category === 'all' ? 'all-products' : category);
    if (selectedSection) {
        selectedSection.classList.add('active');
    }
    
    if (category !== 'all') {
        populateCategory(category);
    }
}

function populateCategory(category) {
    const grid = document.getElementById(`${category}-grid`);
    if (!grid || !productsData[category]) return;
    
    grid.innerHTML = '';
    
    productsData[category].forEach(product => {
        const productCard = document.createElement('div');
        productCard.className = 'product-card';
        productCard.innerHTML = `
            <img src="${product.image}" alt="${product.name}" 
                 onclick="navigateToProductPage('${product.name.replace(/'/g, "\\'")}')">
            <h4 class="product-name">${product.name}</h4>
            <p class="product-price">${product.price}</p>
            <button class="add-to-cart-btn" onclick="addToCart('${product.name}', '${product.price}')">Add to Cart</button>
        `;
        grid.appendChild(productCard);
    });
}

// Navbar scroll functionality
function initNavbarScroll() {
    const navbar = document.getElementById('navbar');
    const scrollLeftBtn = document.getElementById('scrollLeft');
    const scrollRightBtn = document.getElementById('scrollRight');
    const navItems = document.querySelectorAll('nav a');
    
    if (navbar && scrollLeftBtn && scrollRightBtn) {
        updateScrollButtons();
        
        scrollLeftBtn.addEventListener('click', function() {
            navbar.scrollBy({ left: -200, behavior: 'smooth' });
        });
        
        scrollRightBtn.addEventListener('click', function() {
            navbar.scrollBy({ left: 200, behavior: 'smooth' });
        });
        
        navbar.addEventListener('scroll', updateScrollButtons);
        window.addEventListener('resize', updateScrollButtons);
        
        function updateScrollButtons() {
            scrollLeftBtn.disabled = navbar.scrollLeft <= 0;
            scrollRightBtn.disabled = navbar.scrollLeft >= navbar.scrollWidth - navbar.clientWidth - 1;
        }
    }
    
    navItems.forEach(item => {
        item.addEventListener('click', function() {
            navItems.forEach(i => i.classList.remove('active'));
            this.classList.add('active');
        });
    });
}

// Navbar icon blinking functionality
function startNavbarIconBlinking() {
    const navItems = document.querySelectorAll('nav a');
    
    navItems.forEach(item => {
        const dataIcons = item.getAttribute('data-icons');
        if (dataIcons) {
            const icons = dataIcons.split(',');
            let currentIconIndex = 0;
            
            setInterval(() => {
                const imgElement = item.querySelector('.nav-icon');
                if (imgElement) {
                    imgElement.style.opacity = '0';
                    setTimeout(() => {
                        currentIconIndex = (currentIconIndex + 1) % icons.length;
                        imgElement.src = icons[currentIconIndex];
                        setTimeout(() => {
                            imgElement.style.opacity = '1';
                        }, 50);
                    }, 200);
                }
            }, 2000);
        }
    });
}

// Cart functionality
let cart = [];
function addToCart(name, price) {
    cart.push({ name, price });
    updateCartCount();
    alert(`Added ${name} to cart!`);
}

function updateCartCount() {
    const cartCount = document.getElementById('cartCount');
    if (cartCount) {
        cartCount.textContent = cart.length;
    }
}

function toggleCart() {
    alert("Cart functionality would open here. Items in cart: " + cart.length);
}

function searchItem() {
    let query = document.getElementById("searchBox").value.toLowerCase();
    if (query.length > 2) {
        alert(`Searching for: ${query}`);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', function() {
    initNavbarScroll();
    startNavbarIconBlinking();
    updateCartCount();
    
    // Initialize category if on index page
    if (document.getElementById('all-products')) {
        showCategory('all');
    }
});