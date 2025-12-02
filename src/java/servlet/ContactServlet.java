package servlet;

import java.io.IOException;


import com.fastfood.dao.ContactDAO;
import model.Contact;
import model.User;
import util.ValidationUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {
    private ContactDAO contactDAO;

    @Override
    public void init() throws ServletException {
        contactDAO = new ContactDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("contact.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");
        
        // Validate dữ liệu
        if (!ValidationUtil.isNotEmpty(name, email, message)) {
            request.setAttribute("error", "Vui lòng điền đầy đủ thông tin!");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("message", message);
            request.getRequestDispatcher("contact.jsp").forward(request, response);
            return;
        }
        
        if (!ValidationUtil.isValidEmail(email)) {
            request.setAttribute("error", "Email không hợp lệ!");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("message", message);
            request.getRequestDispatcher("contact.jsp").forward(request, response);
            return;
        }
        
        // Lấy userId nếu đã đăng nhập
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        Integer userId = (user != null) ? user.getUserId() : null;
        
        // Tạo contact
        Contact contact = new Contact(userId, name, email, message);
        
        // Lưu vào database
        if (contactDAO.addContact(contact)) {
            request.setAttribute("success", "Cảm ơn bạn đã liên hệ! Chúng tôi sẽ phản hồi sớm nhất.");
            request.getRequestDispatcher("contact.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Có lỗi xảy ra! Vui lòng thử lại.");
            request.setAttribute("name", name);
            request.setAttribute("email", email);
            request.setAttribute("message", message);
            request.getRequestDispatcher("contact.jsp").forward(request, response);
        }
    }
}