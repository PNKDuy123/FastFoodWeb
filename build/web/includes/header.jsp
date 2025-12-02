<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User"%>
<%@ page import="dao.CartDAO"%>

<%
User currentUser = (User) session.getAttribute("user");
int cartCount = (currentUser != null) 
                ? new CartDAO().getCartItemCount(currentUser.getUserId()) 
                : 0;
%>

<header class="header">
    <!-- Header Main -->
    <div class="header-main">
        <div class="container">
            <div class="logo">
                <a href="<%= request.getContextPath() %>/index.jsp">
                    <img src="<%= request.getContextPath() %>/images/Logo/Logo.png" alt="FastFood Logo" onerror="this.style.display='none'">
                </a>
            </div>

            <form class="search-form" action="<%= request.getContextPath() %>/search.jsp" method="GET" >
                <div class="search-box">
                    <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm...">
                    <button type="submit"><i class="fas fa-search"></i></button>
                </div>
            </form>
            <div class="header-user">
                <% if (currentUser != null) { %>
                    <span>Xin chào, <strong><%= currentUser.getFullName() %></strong></span>
                    <a href="<%= request.getContextPath() %>/order?action=history"><i class="fas fa-box"></i> Đơn hàng </a>
                    <a href="<%= request.getContextPath() %>/logout"><i class="fas fa-sign-out-alt"></i> Đăng xuất </a>
                <% } else { %>
                    <a href="<%= request.getContextPath() %>/login.jsp"><i class="fas fa-sign-in-alt"></i> Đăng nhập </a>
                    <a href="<%= request.getContextPath() %>/register.jsp"><i class="fas fa-user-plus"></i> Đăng ký </a>
                <% } %>
            </div>
            <div class="header-actions">
                <a href="<%= request.getContextPath() %>/cart" class="cart-icon">
                    <i class="fas fa-shopping-cart"></i>Giỏ Hàng
                    <span class="cart-count"><%= cartCount %></span>
                </a>
                <button class="mobile-menu-toggle"><i class="fas fa-bars"></i></button>
            </div>
        </div>
    </div>

    <!-- Top Menu -->
    <nav class="top-menu">
        <ul>
            <li><a href="<%= request.getContextPath() %>/index.jsp" ><i class="fas fa-home"></i> Trang chủ</a></li>
            <li><a href="<%= request.getContextPath() %>/products.jsp"><i class="fas fa-utensils"></i> Sản phẩm</a></li>
            <li><a href="<%= request.getContextPath() %>/about.jsp"><i class="fas fa-info-circle"></i> Giới thiệu</a></li>
            <li><a href="<%= request.getContextPath() %>/contact.jsp"><i class="fas fa-envelope"></i> Liên hệ</a></li>
        </ul>
    </nav>
</header>

<!-- Font Awesome CDN -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
