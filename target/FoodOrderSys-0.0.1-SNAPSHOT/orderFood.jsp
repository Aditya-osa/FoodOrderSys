<%
    String userEmail = (String) session.getAttribute("userEmail"); 
    if (userEmail == null) { 
        response.sendRedirect("login.jsp"); 
        return; 
    } 
%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Food - Shree Food Delivery</title>
    <style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #cce7ff, #e6f2ff);
        color: #000;
        text-align: center;
        padding: 20px;
        min-height: 100vh;
    }

    h1 {
        font-size: 40px;
        margin-bottom: 25px;
        color: #004080;
        text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
    }

.container {
    display: flex;
    justify-content: center;
    gap: 20px;
    margin-top: 20px;
    flex-wrap: nowrap; /* ✅ prevents wrapping */
}

.box {
    background: #fff;
    padding: 25px;
    border-radius: 10px;
    width: 300px; /* ✅ adjust width so 3 fit in one row */
    text-align: left;
    border: 1px solid #b3d9ff;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    flex-shrink: 0; /* ✅ prevents shrinking */
}


    label {
        font-size: 16px;
        display: block;
        margin-bottom: 6px;
        font-weight: bold;
        color: #004080;
    }

    input, select, textarea {
        width: 100%;
        padding: 12px;
        margin-bottom: 15px;
        border: 1px solid #99ccff;
        border-radius: 6px;
        font-size: 15px;
        box-sizing: border-box;
    }

    button {
        background: #0073e6;
        color: #fff;
        border: none;
        padding: 12px 24px;
        border-radius: 6px;
        font-size: 18px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #0059b3;
    }

    .food-item {
        margin-bottom: 12px;
        padding: 10px;
        border: 1px solid #99ccff;
        border-radius: 6px;
        background: #f0f8ff;
    }
</style>
    
</head>
<body>

<h1>Order Food</h1>

<form action="OrderFoodServlet" method="post">
    <div class="container">

        <!-- Customer Info -->
        <div class="box">
            <h2>Customer Info</h2>
            <label for="fullName">Full Name:</label>
            <input type="text" id="fullName" name="fullName" required>

            <label for="phone">Contact No:</label>
            <input type="text" id="phone" name="phone" required>

            <label for="email">Email ID:</label>
            <input type="email" id="email" name="email" value="<%= userEmail %>" readonly>

            <label for="address">Delivery Address:</label>
            <textarea id="address" name="address" rows="3" required></textarea>
        </div>

        <!-- Food Orders -->
        <div class="box">
            <h2>Food Orders</h2>
            <div id="foodItemsContainer">
                <div class="food-item">
                    <label>Category:</label>
                    <select name="category[]" onchange="updateFoodItems(this)">
                        <option value="">--Select Category--</option>
                        <option value="Pizza">Pizza</option>
                        <option value="Burger">Burger</option>
                        <option value="Salad">Salad</option>
                        <option value="Main Course">Main Course</option>
                        <option value="Drinks">Drinks</option>
                        <option value="Dessert">Dessert</option>
                    </select>

                    <label>Food Item:</label>
                    <select name="foodItem[]" onchange="updatePrice(this)">
                        <option value="">--Select Food Item--</option>
                    </select>

                    <label>Quantity:</label>
                    <input type="number" name="quantity[]" min="1" value="1" oninput="updatePrice(this)">

                    <label>Price (₹):</label>
                    <input type="text" name="price[]" readonly>
                </div>
            </div>
            <button type="button" onclick="addFoodItem()">+ Add Another Item</button>
        </div>

        <!-- Payment Info -->
        <div class="box">
            <h2>Payment Info</h2>
            <label for="paymentMode">Payment Mode:</label>
            <select id="paymentMode" name="paymentMode" required>
                <option value="Online">Online</option>
                <option value="Cash">Cash</option>
            </select>

            <label for="totalAmount">Total Amount:</label>
            <input type="number" id="totalAmount" name="totalAmount" readonly>

            <label for="promoCode">Promo Code (if any):</label>
            <input type="text" id="promoCode" name="promoCode">

            <input type="hidden" id="timestamp" name="timestamp">
        </div>
    </div>

    <button type="submit">Place Order</button>
</form>

<script>
function addFoodItem() {
    const container = document.getElementById("foodItemsContainer");
    const clone = container.querySelector(".food-item").cloneNode(true);
    clone.querySelectorAll("input, select").forEach(el => {
        if (el.tagName === "SELECT") el.selectedIndex = 0;
        else el.value = (el.type === "number") ? 1 : "";
    });
    container.appendChild(clone);
    updateTotalAmount(); // ✅ Recalculate total after adding item
}
function updateFoodItems(select) {
    const foodSelect = select.parentNode.querySelector("select[name='foodItem[]']");
    foodSelect.innerHTML = '<option value="">--Select Food Item--</option>';
    foodSelect.nextElementSibling.value = ""; // reset price
    if (!select.value) return;
    fetch("FetchFoodItemsServlet?category=" + encodeURIComponent(select.value))
        .then(res => res.text())
        .then(html => { foodSelect.innerHTML += html; });
}

function updatePrice(select) {
    const parent = select.closest(".food-item");
    const food = parent.querySelector("select[name='foodItem[]']").selectedOptions[0];
    const basePrice = parseFloat(food?.getAttribute("data-price")) || 0;
    const qty = parseInt(parent.querySelector("input[name='quantity[]']").value) || 1;
    parent.querySelector("input[name='price[]']").value = (basePrice * qty).toFixed(2);
    updateTotalAmount();
}

function updateTotalAmount() {
    let total = 0;
    document.querySelectorAll("input[name='price[]']").forEach(p => {
        total += parseFloat(p.value) || 0;
    });
    let promo = document.getElementById('promoCode').value.trim();
    if (promo === 'DISCOUNT10') total *= 0.9;
    document.getElementById("totalAmount").value = total.toFixed(2);
}

document.getElementById('promoCode').addEventListener('input', updateTotalAmount);

document.addEventListener("DOMContentLoaded", function () {
    document.getElementById("timestamp").value = new Date().toISOString();
});
</script>

</body>
</html>
