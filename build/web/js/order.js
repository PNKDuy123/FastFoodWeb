// Order Management JavaScript

// Initialize order page
document.addEventListener('DOMContentLoaded', function() {
    initOrderFilters();
    initOrderSearch();
    checkUrlParams();
});

// Initialize order filters
function initOrderFilters() {
    const filterButtons = document.querySelectorAll('.filter-btn');
    const orderCards = document.querySelectorAll('.order-card');
    
    filterButtons.forEach(button => {
        button.addEventListener('click', function() {
            const status = this.getAttribute('data-status');
            
            // Update active button
            filterButtons.forEach(btn => btn.classList.remove('active'));
            this.classList.add('active');
            
            // Filter orders with animation
            let visibleCount = 0;
            orderCards.forEach((card, index) => {
                if (status === 'all' || card.getAttribute('data-status') === status) {
                    card.style.display = 'block';
                    setTimeout(() => {
                        card.style.opacity = '1';
                        card.style.transform = 'translateY(0)';
                    }, index * 50);
                    visibleCount++;
                } else {
                    card.style.opacity = '0';
                    card.style.transform = 'translateY(20px)';
                    setTimeout(() => card.style.display = 'none', 300);
                }
            });
            
            // Show message if no orders found
            updateEmptyState(visibleCount);
        });
    });
}

// Initialize order search
function initOrderSearch() {
    const searchInput = document.getElementById('orderSearch');
    if (!searchInput) return;
    
    searchInput.addEventListener('input', function() {
        const searchTerm = this.value.toLowerCase();
        const orderCards = document.querySelectorAll('.order-card');
        let visibleCount = 0;
        
        orderCards.forEach(card => {
            const orderId = card.querySelector('.order-info h3').textContent.toLowerCase();
            const userName = card.querySelector('.summary-item strong')?.textContent.toLowerCase() || '';
            
            if (orderId.includes(searchTerm) || userName.includes(searchTerm)) {
                card.style.display = 'block';
                card.style.opacity = '1';
                visibleCount++;
            } else {
                card.style.opacity = '0';
                setTimeout(() => card.style.display = 'none', 300);
            }
        });
        
        updateEmptyState(visibleCount);
    });
}

// Update empty state message
function updateEmptyState(visibleCount) {
    let emptyMessage = document.querySelector('.no-orders-found');
    
    if (visibleCount === 0) {
        if (!emptyMessage) {
            emptyMessage = document.createElement('div');
            emptyMessage.className = 'no-orders-found';
            emptyMessage.style.cssText = `
                text-align: center;
                padding: 60px 20px;
                background: white;
                border-radius: 10px;
                box-shadow: 0 2px 15px rgba(0,0,0,0.1);
                margin-top: 20px;
            `;
            emptyMessage.innerHTML = `
                <i class="fas fa-search" style="font-size: 64px; color: #ecf0f1; margin-bottom: 20px;"></i>
                <h3 style="color: #2c3e50; margin-bottom: 10px;">Không tìm thấy đơn hàng</h3>
                <p style="color: #7f8c8d;">Thử thay đổi bộ lọc hoặc tìm kiếm khác</p>
            `;
            document.querySelector('.orders-list').appendChild(emptyMessage);
        }
        emptyMessage.style.display = 'block';
    } else if (emptyMessage) {
        emptyMessage.style.display = 'none';
    }
}

// View order detail
function viewOrderDetail(orderId) {
    const modal = document.getElementById('orderDetailModal');
    const content = document.getElementById('orderDetailContent');
    
    if (!modal || !content) {
        console.error('Modal elements not found');
        return;
    }
    
    // Show modal
    modal.style.display = 'flex';
    document.body.style.overflow = 'hidden';
    
    // Show loading
    content.innerHTML = `
        <div class="loading">
            <i class="fas fa-spinner fa-spin"></i>
            <p>Đang tải thông tin đơn hàng...</p>
        </div>
    `;
    
    // Fetch order details
    fetch('order?action=detail&orderId=' + orderId)
        .then(response => {
            if (!response.ok) {
                throw new Error('Network response was not ok');
            }
            return response.text();
        })
        .then(html => {
            content.innerHTML = html;
            
            // Add animation
            content.style.opacity = '0';
            setTimeout(() => {
                content.style.transition = 'opacity 0.3s ease';
                content.style.opacity = '1';
            }, 10);
        })
        .catch(error => {
            console.error('Error:', error);
            content.innerHTML = `
                <div class="error-message">
                    <i class="fas fa-exclamation-triangle"></i>
                    <p>Không thể tải chi tiết đơn hàng</p>
                    <button onclick="viewOrderDetail(${orderId})" class="btn btn-primary" style="margin-top: 15px;">
                        <i class="fas fa-redo"></i> Thử lại
                    </button>
                </div>
            `;
        });
}

// Close modal
function closeModal() {
    const modal = document.getElementById('orderDetailModal');
    if (modal) {
        modal.style.display = 'none';
        document.body.style.overflow = 'auto';
    }
}

// Close modal with ESC key
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
        closeModal();
    }
});

// Close modal when clicking outside
window.addEventListener('click', function(event) {
    const modal = document.getElementById('orderDetailModal');
    if (event.target === modal) {
        closeModal();
    }
});

// Cancel order
function cancelOrder(orderId) {
    if (confirm('Bạn có chắc chắn muốn hủy đơn hàng #' + orderId + '?\n\nLưu ý: Đơn hàng đã hủy không thể khôi phục.')) {
        // Show loading
        showNotification('Đang xử lý...', 'info');
        
        // Redirect to cancel action
        window.location.href = 'order?action=cancel&orderId=' + orderId;
    }
}

// Reorder
function reorder(orderId) {
    if (confirm('Bạn muốn đặt lại các sản phẩm từ đơn hàng #' + orderId + '?\n\nCác sản phẩm sẽ được thêm vào giỏ hàng.')) {
        showNotification('Đang thêm sản phẩm vào giỏ hàng...', 'info');
        window.location.href = 'order?action=reorder&orderId=' + orderId;
    }
}

// Show notification
function showNotification(message, type = 'success') {
    // Remove existing notifications
    const existingNotification = document.querySelector('.order-notification');
    if (existingNotification) {
        existingNotification.remove();
    }
    
    // Create notification
    const notification = document.createElement('div');
    notification.className = `order-notification notification-${type}`;
    
    let icon = 'fa-check-circle';
    let bgColor = '#27ae60';
    
    if (type === 'error') {
        icon = 'fa-exclamation-circle';
        bgColor = '#e74c3c';
    } else if (type === 'info') {
        icon = 'fa-info-circle';
        bgColor = '#3498db';
    } else if (type === 'warning') {
        icon = 'fa-exclamation-triangle';
        bgColor = '#f39c12';
    }
    
    notification.innerHTML = `
        <i class="fas ${icon}"></i>
        <span>${message}</span>
    `;
    
    notification.style.cssText = `
        position: fixed;
        top: 90px;
        right: 20px;
        background-color: ${bgColor};
        color: white;
        padding: 15px 25px;
        border-radius: 8px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        z-index: 9999;
        display: flex;
        align-items: center;
        gap: 12px;
        font-weight: 500;
        animation: slideInRight 0.4s ease;
        max-width: 400px;
    `;
    
    document.body.appendChild(notification);
    
    // Auto remove after 4 seconds
    setTimeout(() => {
        notification.style.animation = 'slideOutRight 0.4s ease';
        setTimeout(() => notification.remove(), 400);
    }, 4000);
}

// Check URL parameters for messages
function checkUrlParams() {
    const urlParams = new URLSearchParams(window.location.search);
    
    if (urlParams.has('success')) {
        showNotification(decodeURIComponent(urlParams.get('success')), 'success');
        // Remove parameter from URL
        window.history.replaceState({}, document.title, window.location.pathname);
    }
    
    if (urlParams.has('error')) {
        showNotification(decodeURIComponent(urlParams.get('error')), 'error');
        window.history.replaceState({}, document.title, window.location.pathname);
    }
}

// Print order
function printOrder() {
    window.print();
}

// Export order to PDF (placeholder - requires backend implementation)
function exportOrderPDF(orderId) {
    showNotification('Đang tạo file PDF...', 'info');
    // This would typically call a backend endpoint to generate PDF
    // window.location.href = 'order?action=exportPDF&orderId=' + orderId;
}

// Track order (placeholder - can be extended)
function trackOrder(orderId) {
    viewOrderDetail(orderId);
    showNotification('Xem chi tiết đơn hàng để theo dõi trạng thái', 'info');
}

// Contact support for order
function contactSupport(orderId) {
    if (confirm('Bạn muốn liên hệ hỗ trợ về đơn hàng #' + orderId + '?')) {
        window.location.href = 'contact.jsp?orderId=' + orderId;
    }
}

// Rate order (placeholder)
function rateOrder(orderId) {
    showNotification('Tính năng đánh giá đang được phát triển', 'info');
    // Can be extended with a rating modal
}

// Format currency
function formatCurrency(amount) {
    return new Intl.NumberFormat('vi-VN', {
        style: 'currency',
        currency: 'VND'
    }).format(amount);
}

// Copy order ID to clipboard
function copyOrderId(orderId) {
    const tempInput = document.createElement('input');
    tempInput.value = orderId;
    document.body.appendChild(tempInput);
    tempInput.select();
    document.execCommand('copy');
    document.body.removeChild(tempInput);
    
    showNotification('Đã sao chép mã đơn hàng: #' + orderId, 'success');
}

// Add loading state to buttons
function setButtonLoading(button, isLoading) {
    if (isLoading) {
        button.disabled = true;
        button.dataset.originalText = button.innerHTML;
        button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Đang xử lý...';
    } else {
        button.disabled = false;
        button.innerHTML = button.dataset.originalText;
    }
}

// Animate order cards on load
function animateOrderCards() {
    const cards = document.querySelectorAll('.order-card');
    cards.forEach((card, index) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        
        setTimeout(() => {
            card.style.transition = 'all 0.4s ease';
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, index * 100);
    });
}

// Call animation on page load
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', animateOrderCards);
} else {
    animateOrderCards();
}

// Add CSS animations
const style = document.createElement('style');
style.textContent = `
    @keyframes slideInRight {
        from {
            transform: translateX(100%);
            opacity: 0;
        }
        to {
            transform: translateX(0);
            opacity: 1;
        }
    }
    
    @keyframes slideOutRight {
        from {
            transform: translateX(0);
            opacity: 1;
        }
        to {
            transform: translateX(100%);
            opacity: 0;
        }
    }
    
    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }
    
    @keyframes pulse {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.05); }
    }
    
    .order-card {
        transition: all 0.3s ease;
    }
    
    .order-notification {
        animation: slideInRight 0.4s ease;
    }
`;
document.head.appendChild(style);

// Export functions for global use
window.orderFunctions = {
    viewOrderDetail,
    closeModal,
    cancelOrder,
    reorder,
    printOrder,
    trackOrder,
    contactSupport,
    rateOrder,
    copyOrderId,
    showNotification,
    formatCurrency
};