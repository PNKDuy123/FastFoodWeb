// Cart Management JavaScript

// Update cart quantity
function updateCartQuantity(cartId, newQuantity) {
  if (newQuantity < 1) {
    if (confirm("Bạn có muốn xóa sản phẩm này khỏi giỏ hàng?")) {
      removeFromCart(cartId);
    }
    return;
  }

  const form = document.createElement("form");
  form.method = "POST";
  form.action = "cart";

  const actionInput = document.createElement("input");
  actionInput.type = "hidden";
  actionInput.name = "action";
  actionInput.value = "update";

  const cartIdInput = document.createElement("input");
  cartIdInput.type = "hidden";
  cartIdInput.name = "cartId";
  cartIdInput.value = cartId;

  const quantityInput = document.createElement("input");
  quantityInput.type = "hidden";
  quantityInput.name = "quantity";
  quantityInput.value = newQuantity;

  form.appendChild(actionInput);
  form.appendChild(cartIdInput);
  form.appendChild(quantityInput);

  document.body.appendChild(form);
  form.submit();
}

// Remove item from cart
function removeFromCart(cartId) {
  const form = document.createElement("form");
  form.method = "POST";
  form.action = "cart";

  const actionInput = document.createElement("input");
  actionInput.type = "hidden";
  actionInput.name = "action";
  actionInput.value = "remove";

  const cartIdInput = document.createElement("input");
  cartIdInput.type = "hidden";
  cartIdInput.name = "cartId";
  cartIdInput.value = cartId;

  form.appendChild(actionInput);
  form.appendChild(cartIdInput);

  document.body.appendChild(form);
  form.submit();
}

// Clear entire cart
function clearCart() {
  if (confirm("Bạn có chắc muốn xóa toàn bộ giỏ hàng?")) {
    const form = document.createElement("form");
    form.method = "POST";
    form.action = "cart";

    const actionInput = document.createElement("input");
    actionInput.type = "hidden";
    actionInput.name = "action";
    actionInput.value = "clear";

    form.appendChild(actionInput);
    document.body.appendChild(form);
    form.submit();
  }
}

// Add to cart with quantity
function addToCart(productId, quantity = 1) {
  const form = document.createElement("form");
  form.method = "POST";
  form.action = "cart";

  const actionInput = document.createElement("input");
  actionInput.type = "hidden";
  actionInput.name = "action";
  actionInput.value = "add";

  const productIdInput = document.createElement("input");
  productIdInput.type = "hidden";
  productIdInput.name = "productId";
  productIdInput.value = productId;

  const quantityInput = document.createElement("input");
  quantityInput.type = "hidden";
  quantityInput.name = "quantity";
  quantityInput.value = quantity;

  form.appendChild(actionInput);
  form.appendChild(productIdInput);
  form.appendChild(quantityInput);

  document.body.appendChild(form);
  form.submit();
}

// Update cart total
function updateCartTotal() {
  const cartItems = document.querySelectorAll(".cart-item");
  let total = 0;

  cartItems.forEach((item) => {
    const price = parseFloat(item.dataset.price);
    const quantity = parseInt(item.querySelector(".quantity-input").value);
    total += price * quantity;
  });

  const totalElement = document.querySelector(".cart-total");
  if (totalElement) {
    totalElement.textContent = formatCurrency(total);
  }
}

// Quantity controls for product detail page
function initQuantityControls() {
  const minusBtn = document.querySelector(".quantity-btn.minus");
  const plusBtn = document.querySelector(".quantity-btn.plus");
  const quantityInput = document.querySelector(".quantity-input");

  if (minusBtn && plusBtn && quantityInput) {
    minusBtn.addEventListener("click", function () {
      let value = parseInt(quantityInput.value);
      if (value > 1) {
        quantityInput.value = value - 1;
      }
    });

    plusBtn.addEventListener("click", function () {
      let value = parseInt(quantityInput.value);
      quantityInput.value = value + 1;
    });

    quantityInput.addEventListener("change", function () {
      let value = parseInt(this.value);
      if (isNaN(value) || value < 1) {
        this.value = 1;
      }
    });
  }
}

// Initialize cart page functionality
function initCartPage() {
  // Quantity controls for each cart item
  const quantityInputs = document.querySelectorAll(
    ".cart-item .quantity-input"
  );

  quantityInputs.forEach((input) => {
    const cartId = input.dataset.cartId;
    const minusBtn = input.parentElement.querySelector(".quantity-btn.minus");
    const plusBtn = input.parentElement.querySelector(".quantity-btn.plus");

    if (minusBtn) {
      minusBtn.addEventListener("click", function () {
        let value = parseInt(input.value);
        updateCartQuantity(cartId, value - 1);
      });
    }

    if (plusBtn) {
      plusBtn.addEventListener("click", function () {
        let value = parseInt(input.value);
        updateCartQuantity(cartId, value + 1);
      });
    }

    input.addEventListener("change", function () {
      let value = parseInt(this.value);
      if (isNaN(value) || value < 1) {
        value = 1;
      }
      updateCartQuantity(cartId, value);
    });
  });

  // Remove buttons
  const removeButtons = document.querySelectorAll(".remove-cart-item");
  removeButtons.forEach((btn) => {
    btn.addEventListener("click", function (e) {
      e.preventDefault();
      const cartId = this.dataset.cartId;
      if (confirm("Bạn có muốn xóa sản phẩm này?")) {
        removeFromCart(cartId);
      }
    });
  });

  // Clear cart button
  const clearCartBtn = document.querySelector(".clear-cart-btn");
  if (clearCartBtn) {
    clearCartBtn.addEventListener("click", function (e) {
      e.preventDefault();
      clearCart();
    });
  }
}

// Add to cart from product card
function initProductCards() {
  const addToCartButtons = document.querySelectorAll(".add-to-cart-btn");

  addToCartButtons.forEach((btn) => {
    btn.addEventListener("click", function (e) {
      e.preventDefault();
      const productId = this.dataset.productId;
      const quantityInput = this.closest(
        ".product-card, .product-detail"
      )?.querySelector(".quantity-input");
      const quantity = quantityInput ? parseInt(quantityInput.value) : 1;

      addToCart(productId, quantity);
    });
  });
}

// Format currency (Vietnamese Dong)
function formatCurrency(amount) {
  return new Intl.NumberFormat("vi-VN", {
    style: "currency",
    currency: "VND",
  }).format(amount);
}

// Show cart notification
function showCartNotification(message, type = "success") {
  const notification = document.createElement("div");
  notification.className = `cart-notification ${type}`;
  notification.innerHTML = `
        <i class="fas fa-shopping-cart"></i>
        <span>${message}</span>
    `;
  notification.style.cssText = `
        position: fixed;
        top: 80px;
        right: 20px;
        background-color: ${type === "success" ? "#27ae60" : "#e74c3c"};
        color: white;
        padding: 15px 20px;
        border-radius: 5px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        z-index: 2000;
        display: flex;
        align-items: center;
        gap: 10px;
        animation: slideInRight 0.3s ease;
    `;

  document.body.appendChild(notification);

  setTimeout(() => {
    notification.style.animation = "slideOutRight 0.3s ease";
    setTimeout(() => notification.remove(), 300);
  }, 3000);
}

// Update cart count in header
function updateHeaderCartCount() {
  // This would typically be fetched from the server
  // For now, count cart items on page
  const cartItems = document.querySelectorAll(".cart-item");
  const cartCount = document.querySelector(".cart-count");

  if (cartCount) {
    const count = cartItems.length;
    cartCount.textContent = count;
    cartCount.style.display = count > 0 ? "flex" : "none";
  }
}

// Validate checkout
function validateCheckout() {
  const cartItems = document.querySelectorAll(".cart-item");

  if (cartItems.length === 0) {
    alert("Giỏ hàng của bạn đang trống!");
    return false;
  }

  return true;
}

// Initialize everything on page load
document.addEventListener("DOMContentLoaded", function () {
  initQuantityControls();
  initCartPage();
  initProductCards();
  updateHeaderCartCount();

  // Check for success/error messages in URL
  const urlParams = new URLSearchParams(window.location.search);
  if (urlParams.get("add") === "success") {
    showCartNotification("Đã thêm sản phẩm vào giỏ hàng!", "success");
  } else if (urlParams.get("add") === "error") {
    showCartNotification("Có lỗi khi thêm sản phẩm!", "error");
  }

  // Checkout button validation
  const checkoutBtn = document.querySelector(".checkout-btn");
  if (checkoutBtn) {
    checkoutBtn.addEventListener("click", function (e) {
      if (!validateCheckout()) {
        e.preventDefault();
      }
    });
  }
});

// Export functions for use in JSP pages
window.cartFunctions = {
  addToCart,
  updateCartQuantity,
  removeFromCart,
  clearCart,
  showCartNotification,
  formatCurrency,
};
