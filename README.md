# sample-java-web-app

<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>ShopEase | Online Shopping</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    background: #f4f5fa;
}

header {
    background: linear-gradient(90deg,#6c42d8,#a044ff);
    color: white;
    padding: 22px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

header h2 {
    letter-spacing: 2px;
}

header a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
}

.hero {
    text-align: center;
    padding: 55px 15px;
    background: linear-gradient(120deg,#e4d9ff,#fce4ec);
}

.hero h1 {
    font-size: 38px;
    color: #49269b;
}

.hero p {
    margin: 12px;
    color: #555;
}

.products {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 25px;
    padding: 40px 15px;
}

.card {
    background: white;
    width: 220px;
    padding: 18px;
    text-align: center;
    border-radius: 15px;
    box-shadow: 0 5px 20px #0001;
    transition: .3s;
}

.card:hover {
    transform: translateY(-8px);
}

.card img {
    width: 100%;
    height: 150px;
    object-fit: cover;
    border-radius: 10px;
}

.card h3 {
    margin: 12px 0;
}

.price {
    color: #783ce4;
    font-size: 20px;
    font-weight: bold;
}

button {
    background: #783ce4;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 20px;
    cursor: pointer;
    margin-top: 12px;
}

button:hover {
    background: #49269b;
}

footer {
    background: #29213d;
    color: white;
    text-align: center;
    padding: 20px;
}
</style>
</head>

<body>

<header>
    <h2>🛍 ShopEase</h2>
    <nav>
        <a href="#">Home</a>
        <a href="#products">Products</a>
        <a href="#footer">Contact</a>
        <a href="#">Cart 🛒 <span id="count">0</span></a>
    </nav>
</header>

<section class="hero">
    <h1>Welcome to ShopEase!</h1>
    <p>Discover amazing products at amazing prices.</p>
    <h3>✨ Special Offers Up To 40% OFF ✨</h3>
</section>

<section class="products" id="products">

<%
String[] names = {"Smart Watch", "Headphones",
                  "Stylish Shoes", "Travel Bag"};

String[] prices = {"1999", "1499", "2499", "1799"};

String[] images = {
    "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400",
    "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400",
    "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400",
    "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400"
};

for(int i=0; i<names.length; i++) {
%>

<div class="card">
    <img src="<%= images[i] %>" alt="Product">
    <h3><%= names[i] %></h3>
    <p class="price">₹<%= prices[i] %></p>
    <button onclick="addCart()">Add to Cart +</button>
</div>

<% } %>

</section>

<footer id="footer">
    <p>© 2026 ShopEase | Happy Shopping ❤️</p>
</footer>

<script>
let count = 0;

function addCart() {
    count++;
    document.getElementById("count").innerHTML = count;
    alert("Item added to cart!");
}
</script>

</body>
</html>

------------------------------------------------------------------
