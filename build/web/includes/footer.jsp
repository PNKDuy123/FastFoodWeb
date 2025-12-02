<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy");
String currentYear = sdf.format(new java.util.Date());
%>

<footer class="footer">
    <div class="container">
        <div class="footer-content">
            <!-- About -->
            <div class="footer-section">
                <h3>Về FastFood</h3>
                <p>Chúng tôi cung cấp các món ăn nhanh chất lượng cao với giá cả phải chăng...</p>
            </div>

            <!-- Contact -->
            <div class="footer-section">
                <h3>Thông tin thành viên nhóm</h3>
                <ul>
                    <li><i class="fas fa-user-circle"></i> PHẠM NGỌC KHƯƠNG DUY - 20/01/2004</li>
                    <li><i class="fas fa-user-circle"></i> CAO XUÂN LÂM - 09/12/2004</li>
                    <li><i class="fas fa-user-circle"></i> TỪ ĐỨC MẠNH HÙNG - 01/06/2004</li>
                </ul>
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <div class="container">
            <p>&copy; <%= currentYear %> FastFood. All rights reserved.</p>
        </div>
    </div>
</footer>
