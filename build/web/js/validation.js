// Form Validation JavaScript

// Validate Register Form
function validateRegisterForm(form) {
  const username = form.username.value.trim();
  const password = form.password.value;
  const confirmPassword = form.confirmPassword.value;
  const fullName = form.fullName.value.trim();
  const email = form.email.value.trim();
  const phone = form.phone ? form.phone.value.trim() : "";

  // Check empty fields
  if (!username || !password || !fullName || !email) {
    showError("Vui lòng điền đầy đủ thông tin bắt buộc!");
    return false;
  }

  // Validate username
  if (username.length < 4 || username.length > 20) {
    showError("Tên đăng nhập phải từ 4-20 ký tự!");
    return false;
  }

  if (!/^[a-zA-Z0-9_]+$/.test(username)) {
    showError("Tên đăng nhập chỉ chứa chữ, số và dấu gạch dưới!");
    return false;
  }

  // Validate password
  if (password.length < 6) {
    showError("Mật khẩu phải có ít nhất 6 ký tự!");
    return false;
  }

  // Confirm password
  if (password !== confirmPassword) {
    showError("Mật khẩu xác nhận không khớp!");
    return false;
  }

  // Validate email
  if (!isValidEmail(email)) {
    showError("Email không hợp lệ!");
    return false;
  }

  // Validate phone if provided
  if (phone && !isValidPhone(phone)) {
    showError("Số điện thoại không hợp lệ!");
    return false;
  }

  return true;
}

// Validate Login Form
function validateLoginForm(form) {
  const username = form.username.value.trim();
  const password = form.password.value;

  if (!username || !password) {
    showError("Vui lòng nhập tên đăng nhập và mật khẩu!");
    return false;
  }

  return true;
}

// Validate Contact Form
function validateContactForm(form) {
  const name = form.name.value.trim();
  const email = form.email.value.trim();
  const message = form.message.value.trim();

  if (!name || !email || !message) {
    showError("Vui lòng điền đầy đủ thông tin!");
    return false;
  }

  if (!isValidEmail(email)) {
    showError("Email không hợp lệ!");
    return false;
  }

  if (message.length < 10) {
    showError("Nội dung tin nhắn quá ngắn!");
    return false;
  }

  return true;
}

// Validate Email
function isValidEmail(email) {
  const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return emailPattern.test(email);
}

// Validate Phone (Vietnamese format)
function isValidPhone(phone) {
  const phonePattern = /^(0|\+84)(3|5|7|8|9)[0-9]{8}$/;
  return phonePattern.test(phone);
}

// Show Error Message
function showError(message) {
  // Create or update error alert
  let errorAlert = document.querySelector(".alert-error");

  if (!errorAlert) {
    errorAlert = document.createElement("div");
    errorAlert.className = "alert alert-error";
    const form = document.querySelector("form");
    if (form) {
      form.insertBefore(errorAlert, form.firstChild);
    }
  }

  errorAlert.textContent = message;
  errorAlert.style.display = "block";

  // Scroll to error
  errorAlert.scrollIntoView({ behavior: "smooth", block: "center" });

  // Auto hide after 5 seconds
  setTimeout(() => {
    errorAlert.style.display = "none";
  }, 5000);
}

// Show Success Message
function showSuccess(message) {
  let successAlert = document.querySelector(".alert-success");

  if (!successAlert) {
    successAlert = document.createElement("div");
    successAlert.className = "alert alert-success";
    const form = document.querySelector("form");
    if (form) {
      form.insertBefore(successAlert, form.firstChild);
    }
  }

  successAlert.textContent = message;
  successAlert.style.display = "block";

  // Scroll to success message
  successAlert.scrollIntoView({ behavior: "smooth", block: "center" });
}

// Real-time validation for input fields
function initRealTimeValidation() {
  // Email validation
  const emailInputs = document.querySelectorAll('input[type="email"]');
  emailInputs.forEach((input) => {
    input.addEventListener("blur", function () {
      if (this.value && !isValidEmail(this.value)) {
        this.classList.add("is-invalid");
        showFieldError(this, "Email không hợp lệ");
      } else {
        this.classList.remove("is-invalid");
        removeFieldError(this);
      }
    });
  });

  // Phone validation
  const phoneInputs = document.querySelectorAll('input[name="phone"]');
  phoneInputs.forEach((input) => {
    input.addEventListener("blur", function () {
      if (this.value && !isValidPhone(this.value)) {
        this.classList.add("is-invalid");
        showFieldError(this, "Số điện thoại không hợp lệ");
      } else {
        this.classList.remove("is-invalid");
        removeFieldError(this);
      }
    });
  });

  // Password confirmation
  const confirmPasswordInput = document.querySelector(
    'input[name="confirmPassword"]'
  );
  const passwordInput = document.querySelector('input[name="password"]');

  if (confirmPasswordInput && passwordInput) {
    confirmPasswordInput.addEventListener("blur", function () {
      if (this.value && this.value !== passwordInput.value) {
        this.classList.add("is-invalid");
        showFieldError(this, "Mật khẩu không khớp");
      } else {
        this.classList.remove("is-invalid");
        removeFieldError(this);
      }
    });
  }
}

// Show field-specific error
function showFieldError(field, message) {
  removeFieldError(field);

  const errorDiv = document.createElement("div");
  errorDiv.className = "field-error";
  errorDiv.textContent = message;
  errorDiv.style.cssText = "color: #e74c3c; font-size: 12px; margin-top: 5px;";

  field.parentNode.appendChild(errorDiv);
}

// Remove field-specific error
function removeFieldError(field) {
  const existingError = field.parentNode.querySelector(".field-error");
  if (existingError) {
    existingError.remove();
  }
}

// Add CSS for invalid fields
const style = document.createElement("style");
style.textContent = `
    .is-invalid {
        border-color: #e74c3c !important;
        background-color: #fff5f5;
    }
    
    .is-invalid:focus {
        box-shadow: 0 0 0 0.2rem rgba(231, 76, 60, 0.25);
    }
`;
document.head.appendChild(style);

// Initialize on DOM ready
document.addEventListener("DOMContentLoaded", function () {
  initRealTimeValidation();

  // Attach validation to forms
  const registerForm = document.querySelector('form[action*="register"]');
  if (registerForm) {
    registerForm.addEventListener("submit", function (e) {
      if (!validateRegisterForm(this)) {
        e.preventDefault();
      }
    });
  }

  const loginForm = document.querySelector('form[action*="login"]');
  if (loginForm) {
    loginForm.addEventListener("submit", function (e) {
      if (!validateLoginForm(this)) {
        e.preventDefault();
      }
    });
  }

  const contactForm = document.querySelector('form[action*="contact"]');
  if (contactForm) {
    contactForm.addEventListener("submit", function (e) {
      if (!validateContactForm(this)) {
        e.preventDefault();
      }
    });
  }
});
