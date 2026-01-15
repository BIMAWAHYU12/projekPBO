package controller;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate(); // Hapus semua session
            }
            response.sendRedirect("login.jsp");
        } else {
            response.sendRedirect("login.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String u = request.getParameter("username");
        String p = request.getParameter("password");

        // Cek login ke Database
        User user = userDAO.login(u, p);

        if (user != null) {
            // 1. Set Session Utama
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("role", user.getRole());
            
            // ---------------------------------------------------------
            // 2. LOGIKA SMART REDIRECT (Cek Titipan URL)
            // ---------------------------------------------------------
            String savedUrl = (String) session.getAttribute("redirectUrl");

            if (savedUrl != null && !savedUrl.isEmpty()) {
                // Hapus titipan biar gak nyangkut terus
                session.removeAttribute("redirectUrl");
                
                // Lempar ke tujuan awal (Misal: Transaksi Scan QR)
                response.sendRedirect(savedUrl);
            } else {
                // Kalau login biasa (Manual), masuk ke dashboard
                response.sendRedirect("dashboard");
            }
            // ---------------------------------------------------------

        } else {
            // Login Gagal
            request.setAttribute("error", "Username atau Password salah!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}