// Search.js - Xử lý tìm kiếm và sắp xếp sản phẩm

// Lưu lịch sử tìm kiếm vào localStorage
function saveSearchHistory(keyword) {
    if (!keyword || keyword.trim() === '') return;
    
    let history = getSearchHistory();
    
    // Xóa keyword nếu đã tồn tại (để đưa lên đầu)
    history = history.filter(item => item.toLowerCase() !== keyword.toLowerCase());
    
    // Thêm vào đầu mảng
    history.unshift(keyword);
    
    // Giới hạn 10 lịch sử gần nhất
    if (history.length > 10) {
        history = history.slice(0, 10);
    }
    
    localStorage.setItem('searchHistory', JSON.stringify(history));
}

// Lấy lịch sử tìm kiếm
function getSearchHistory() {
    const history = localStorage.getItem('searchHistory');
    return history ? JSON.parse(history) : [];
}

// Xóa lịch sử tìm kiếm
function clearSearchHistory() {
    localStorage.removeItem('searchHistory');
    displaySearchHistory();
}

// Hiển thị lịch sử tìm kiếm
function displaySearchHistory() {
    const historyContainer = document.getElementById('searchHistoryContainer');
    if (!historyContainer) return;
    
    const history = getSearchHistory();
    
    if (history.length === 0) {
        historyContainer.style.display = 'none';
        return;
    }
    
    historyContainer.style.display = 'block';
    
    const historyItems = document.getElementById('historyItems');
    historyItems.innerHTML = '';
    
    history.forEach(keyword => {
        const item = document.createElement('a');
        item.href = `search.jsp?keyword=${encodeURIComponent(keyword)}`;
        item.className = 'history-item';
        item.innerHTML = `
            <i class="fas fa-history"></i>
            ${keyword}
        `;
        historyItems.appendChild(item);
    });
}

// Sắp xếp sản phẩm
function sortProducts(sortType) {
    const productsGrid = document.getElementById('productsGrid');
    if (!productsGrid) return;
    
    const products = Array.from(productsGrid.getElementsByClassName('product-card'));
    
    products.sort((a, b) => {
        const nameA = a.getAttribute('data-name').toLowerCase();
        const nameB = b.getAttribute('data-name').toLowerCase();
        const priceA = parseFloat(a.getAttribute('data-price'));
        const priceB = parseFloat(b.getAttribute('data-price'));
        
        switch(sortType) {
            case 'name-asc':
                return nameA.localeCompare(nameB, 'vi');
            case 'name-desc':
                return nameB.localeCompare(nameA, 'vi');
            case 'price-asc':
                return priceA - priceB;
            case 'price-desc':
                return priceB - priceA;
            default:
                return 0;
        }
    });
    
    // Thêm hiệu ứng fade
    productsGrid.style.opacity = '0.5';
    
    setTimeout(() => {
        products.forEach(product => {
            productsGrid.appendChild(product);
        });
        
        productsGrid.style.opacity = '1';
        
        // Hiển thị thông báo
        showNotification('Đã sắp xếp sản phẩm!', 'success');
    }, 300);
}

// Thêm vào giỏ hàng nhanh từ trang tìm kiếm
function addToCartQuick(productId) {
    // Kiểm tra đăng nhập
    const isLoggedIn = document.body.getAttribute('data-logged-in') === 'true';
    
    if (!isLoggedIn) {
        showNotification('Vui lòng đăng nhập để thêm vào giỏ hàng!', 'warning');
        setTimeout(() => {
            window.location.href = 'login.jsp';
        }, 1500);
        return;
    }
    
    // Gửi request thêm vào giỏ
    const formData = new FormData();
    formData.append('action', 'add');
    formData.append('productId', productId);
    formData.append('quantity', 1);
    
    fetch('cart', {
        method: 'POST',
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        showNotification('Đã thêm vào giỏ hàng!', 'success');
        updateCartCount();
        
        // Hiệu ứng button
        const button = event.target.closest('.add-to-cart-btn');
        if (button) {
            const originalHTML = button.innerHTML;
            button.innerHTML = '<i class="fas fa-check"></i> Đã thêm';
            button.style.background = '#27ae60';
            
            setTimeout(() => {
                button.innerHTML = originalHTML;
                button.style.background = '';
            }, 2000);
        }
    })
    .catch(error => {
        console.error('Error:', error);
        showNotification('Có lỗi xảy ra, vui lòng thử lại!', 'error');
    });
}

// Cập nhật số lượng giỏ hàng
function updateCartCount() {
    fetch('cart?action=count')
        .then(response => response.json())
        .then(data => {
            const cartBadge = document.querySelector('.cart-count');
            if (cartBadge) {
                cartBadge.textContent = data.count;
                
                // Animation
                cartBadge.style.transform = 'scale(1.3)';
                setTimeout(() => {
                    cartBadge.style.transform = 'scale(1)';
                }, 300);
            }
        })
        .catch(error => console.error('Error updating cart count:', error));
}

// Hiển thị thông báo
function showNotification(message, type = 'info') {
    // Xóa thông báo cũ nếu có
    const existingNotification = document.querySelector('.notification-toast');
    if (existingNotification) {
        existingNotification.remove();
    }
    
    const notification = document.createElement('div');
    notification.className = `notification-toast notification-${type}`;
    
    const icons = {
        success: 'fa-check-circle',
        error: 'fa-times-circle',
        warning: 'fa-exclamation-circle',
        info: 'fa-info-circle'
    };
    
    notification.innerHTML = `
        <i class="fas ${icons[type] || icons.info}"></i>
        <span>${message}</span>
    `;
    
    document.body.appendChild(notification);
    
    // Animation
    setTimeout(() => notification.classList.add('show'), 10);
    
    // Tự động ẩn sau 3 giây
    setTimeout(() => {
        notification.classList.remove('show');
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// Autocomplete tìm kiếm (nếu muốn)
let searchTimeout;
function setupSearchAutocomplete() {
    const searchInput = document.querySelector('.search-input-main');
    if (!searchInput) return;
    
    searchInput.addEventListener('input', function(e) {
        clearTimeout(searchTimeout);
        
        const keyword = e.target.value.trim();
        
        if (keyword.length < 2) {
            hideAutocomplete();
            return;
        }
        
        searchTimeout = setTimeout(() => {
            fetchSearchSuggestions(keyword);
        }, 300);
    });
    
    // Ẩn autocomplete khi click ra ngoài
    document.addEventListener('click', function(e) {
        if (!e.target.closest('.search-box-main')) {
            hideAutocomplete();
        }
    });
}

// Lấy gợi ý tìm kiếm
function fetchSearchSuggestions(keyword) {
    // TODO: Gọi API để lấy gợi ý
    // Hiện tại dùng dữ liệu mẫu
    const suggestions = [
        'Burger bò',
        'Burger gà',
        'Pizza hải sản',
        'Gà rán giòn',
        'Khoai tây chiên'
    ].filter(item => item.toLowerCase().includes(keyword.toLowerCase()));
    
    displayAutocomplete(suggestions);
}

// Hiển thị autocomplete
function displayAutocomplete(suggestions) {
    let autocompleteBox = document.getElementById('searchAutocomplete');
    
    if (!autocompleteBox) {
        autocompleteBox = document.createElement('div');
        autocompleteBox.id = 'searchAutocomplete';
        autocompleteBox.className = 'search-autocomplete';
        document.querySelector('.search-box-main').appendChild(autocompleteBox);
    }
    
    if (suggestions.length === 0) {
        hideAutocomplete();
        return;
    }
    
    autocompleteBox.innerHTML = suggestions.map(item => `
        <div class="autocomplete-item" onclick="selectSuggestion('${item}')">
            <i class="fas fa-search"></i>
            ${item}
        </div>
    `).join('');
    
    autocompleteBox.style.display = 'block';
}

// Ẩn autocomplete
function hideAutocomplete() {
    const autocompleteBox = document.getElementById('searchAutocomplete');
    if (autocompleteBox) {
        autocompleteBox.style.display = 'none';
    }
}

// Chọn gợi ý
function selectSuggestion(keyword) {
    const searchInput = document.querySelector('.search-input-main');
    if (searchInput) {
        searchInput.value = keyword;
        document.querySelector('.search-form-main').submit();
    }
}

// Highlight từ khóa tìm kiếm trong kết quả
function highlightSearchKeyword() {
    const urlParams = new URLSearchParams(window.location.search);
    const keyword = urlParams.get('keyword');
    
    if (!keyword) return;
    
    const productNames = document.querySelectorAll('.product-name a');
    const regex = new RegExp(`(${keyword})`, 'gi');
    
    productNames.forEach(nameElement => {
        const text = nameElement.textContent;
        const highlightedText = text.replace(regex, '<span class="search-highlight">$1</span>');
        nameElement.innerHTML = highlightedText;
    });
}

// Lazy loading cho ảnh sản phẩm
function setupLazyLoading() {
    const images = document.querySelectorAll('.product-card img');
    
    const imageObserver = new IntersectionObserver((entries, observer) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const img = entry.target;
                img.src = img.dataset.src || img.src;
                img.classList.add('loaded');
                observer.unobserve(img);
            }
        });
    });
    
    images.forEach(img => imageObserver.observe(img));
}

// Xử lý khi submit form tìm kiếm
function handleSearchSubmit(event) {
    const form = event.target;
    const keyword = form.querySelector('input[name="keyword"]').value.trim();
    
    if (keyword === '') {
        event.preventDefault();
        showNotification('Vui lòng nhập từ khóa tìm kiếm!', 'warning');
        return false;
    }
    
    // Lưu lịch sử
    saveSearchHistory(keyword);
    
    // Hiển thị loading
    showSearchLoading();
    
    return true;
}

// Hiển thị loading khi tìm kiếm
function showSearchLoading() {
    const loadingHTML = `
        <div class="search-loading">
            <i class="fas fa-spinner fa-spin"></i>
            <p>Đang tìm kiếm...</p>
        </div>
    `;
    
    const resultsContainer = document.querySelector('.products-grid');
    if (resultsContainer) {
        resultsContainer.innerHTML = loadingHTML;
    }
}

// Khởi tạo khi trang load
document.addEventListener('DOMContentLoaded', function() {
    // Hiển thị lịch sử tìm kiếm
    displaySearchHistory();
    
    // Setup autocomplete
    setupSearchAutocomplete();
    
    // Highlight từ khóa
    highlightSearchKeyword();
    
    // Lazy loading
    setupLazyLoading();
    
    // Xử lý form submit
    const searchForms = document.querySelectorAll('.search-form, .search-form-main');
    searchForms.forEach(form => {
        form.addEventListener('submit', handleSearchSubmit);
    });
    
    // Lưu từ khóa hiện tại vào lịch sử
    const urlParams = new URLSearchParams(window.location.search);
    const currentKeyword = urlParams.get('keyword');
    if (currentKeyword && currentKeyword.trim() !== '') {
        saveSearchHistory(currentKeyword.trim());
    }
    
    // Animation cho product cards
    const productCards = document.querySelectorAll('.product-card');
    productCards.forEach((card, index) => {
        card.style.animationDelay = `${index * 0.1}s`;
        card.classList.add('fade-in-up');
    });
});

// Thêm CSS cho notification toast
const notificationStyles = document.createElement('style');
notificationStyles.textContent = `
    .notification-toast {
        position: fixed;
        top: 20px;
        right: 20px;
        background: white;
        padding: 15px 25px;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        display: flex;
        align-items: center;
        gap: 12px;
        z-index: 10000;
        transform: translateX(400px);
        transition: transform 0.3s ease;
        min-width: 250px;
    }
    
    .notification-toast.show {
        transform: translateX(0);
    }
    
    .notification-toast i {
        font-size: 24px;
    }
    
    .notification-success { border-left: 4px solid #27ae60; }
    .notification-success i { color: #27ae60; }
    
    .notification-error { border-left: 4px solid #e74c3c; }
    .notification-error i { color: #e74c3c; }
    
    .notification-warning { border-left: 4px solid #f39c12; }
    .notification-warning i { color: #f39c12; }
    
    .notification-info { border-left: 4px solid #3498db; }
    .notification-info i { color: #3498db; }
    
    .search-autocomplete {
        position: absolute;
        top: 100%;
        left: 0;
        right: 0;
        background: white;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        margin-top: 10px;
        max-height: 300px;
        overflow-y: auto;
        z-index: 1000;
        display: none;
    }
    
    .autocomplete-item {
        padding: 12px 20px;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 12px;
        transition: all 0.3s ease;
        border-bottom: 1px solid #f0f0f0;
    }
    
    .autocomplete-item:last-child {
        border-bottom: none;
    }
    
    .autocomplete-item:hover {
        background: #f8f9fa;
        color: #e74c3c;
    }
    
    .autocomplete-item i {
        color: #95a5a6;
        font-size: 14px;
    }
    
    .fade-in-up {
        animation: fadeInUp 0.6s ease forwards;
        opacity: 0;
    }
    
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    @media (max-width: 768px) {
        .notification-toast {
            right: 10px;
            left: 10px;
            min-width: auto;
        }
    }
`;

document.head.appendChild(notificationStyles);