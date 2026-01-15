package controller;

import dao.BarangDAO;
import model.Barang;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private BarangDAO barangDAO = new BarangDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 1. Hitung Statistik Angka (Yang sudah ada)
        int totalJenis = barangDAO.getTotalJenisBarang();
        int totalStok = barangDAO.getTotalStokFisik();
        int stokTipis = barangDAO.getJumlahStokMenipis();

        request.setAttribute("totalJenis", totalJenis);
        request.setAttribute("totalStok", totalStok);
        request.setAttribute("stokTipis", stokTipis);

        // 2. SIAPKAN DATA UNTUK GRAFIK (CHART.JS)
        // Kita butuh format: "Label1, Label2" dan "10, 20"
        List<Barang> topBarang = barangDAO.getTop5Stok();

        StringBuilder labels = new StringBuilder(); // Untuk Nama Barang
        StringBuilder data = new StringBuilder();   // Untuk Jumlah Stok

        for (int i = 0; i < topBarang.size(); i++) {
            Barang b = topBarang.get(i);

            // Tambahkan tanda kutip untuk nama barang (karena string di JS butuh kutip)
            labels.append("'").append(b.getNama()).append("'");
            data.append(b.getStok());

            // Tambahkan koma jika bukan data terakhir
            if (i < topBarang.size() - 1) {
                labels.append(",");
                data.append(",");
            }
        }
        String keyword = request.getParameter("q"); // Ambil kata kunci dari search bar
        List<Barang> previewBarang;

        if (keyword != null && !keyword.trim().isEmpty()) {
            // A. Jika user sedang mencari:
            previewBarang = barangDAO.searchBarang(keyword);
            request.setAttribute("searchKeyword", keyword); // Kirim balik keyword biar input text gak hilang
        } else {
            // B. Jika user baru buka dashboard (Default):
            previewBarang = barangDAO.getBarangPreview();
        }

        // Kirim data mentah ini ke JSP
        request.setAttribute("chartLabels", labels.toString());
        request.setAttribute("chartData", data.toString());
        request.setAttribute("previewBarang", previewBarang);

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}
