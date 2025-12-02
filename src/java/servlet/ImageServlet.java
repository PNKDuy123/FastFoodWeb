
package servlet;

import java.io.IOException;
import java.io.OutputStream;
import java.sql.*;
import dao.ProductDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/image")
public class ImageServlet extends HttpServlet {
    private ProductDAO dao = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        byte[] imgData = dao.getImageById(id);

        if (imgData != null) {
            response.setContentType("image/jpeg"); // Thay đổi type tùy theo định dạng ảnh
            OutputStream out = response.getOutputStream();
            out.write(imgData);
            out.close();
        }
    }
}