package controller;

import dao.BarangDAO;
import dao.KategoriDAO;
import model.Barang;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig; // WAJIB ADA untuk upload file
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;
import java.util.UUID;

@WebServlet("/barang")
@MultipartConfig( // Konfigurasi agar servlet bisa menangani request multipart/form-data
        fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50 // 50MB
)
public class BarangServlet extends HttpServlet {

    private BarangDAO barangDAO = new BarangDAO();
    private KategoriDAO kategoriDAO = new KategoriDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "new":
                showNewForm(request, response);
                break;
            case "edit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteBarang(request, response);
                break;
            default:
                listBarang(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("insert".equals(action)) {
            insertBarang(request, response);
        } else if ("update".equals(action)) {
            updateBarang(request, response);
        }
    }

    // --- LOGIC UPLOAD FILE ---
    private String uploadFile(HttpServletRequest request) throws IOException, ServletException {
        Part filePart = request.getPart("foto"); // Ambil dari input type="file" name="foto"

        // Cek apakah user upload file?
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            // Bikin nama unik biar gak bentrok (pake UUID)
            String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;

            // Simpan di folder "uploads" di dalam project web
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdir(); // Buat folder kalau belum ada
            }
            filePart.write(uploadPath + File.separator + uniqueFileName);
            return uniqueFileName; // Kembalikan nama file baru
        }
        return null; // Tidak ada file yg diupload
    }

    private void insertBarang(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String nama = request.getParameter("nama");
        int kategoriId = Integer.parseInt(request.getParameter("kategori_id"));
        String lokasi = request.getParameter("lokasi");

        // PROSES UPLOAD
        String namaGambar = uploadFile(request);
        if (namaGambar == null) {
            namaGambar = "default.png"; // Gambar default jika kosong
        }
        Barang newBarang = new Barang();
        newBarang.setNama(nama);
        newBarang.setKategoriId(kategoriId);
        newBarang.setLokasi(lokasi);
        newBarang.setGambar(namaGambar);

        barangDAO.insertBarang(newBarang);
        response.sendRedirect("barang");
    }

    private void updateBarang(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nama = request.getParameter("nama");
        int kategoriId = Integer.parseInt(request.getParameter("kategori_id"));
        String lokasi = request.getParameter("lokasi");
        String gambarLama = request.getParameter("gambarLama"); // Ambil nama gambar lama dari hidden input

        // PROSES UPLOAD BARU
        String namaGambarBaru = uploadFile(request);

        Barang b = new Barang();
        b.setIdBarang(id);
        b.setNama(nama);
        b.setKategoriId(kategoriId);
        b.setLokasi(lokasi);

        // Kalau user upload baru, pakai yang baru. Kalau tidak, pakai yang lama.
        if (namaGambarBaru != null) {
            b.setGambar(namaGambarBaru);
        } else {
            b.setGambar(gambarLama);
        }

        barangDAO.updateBarang(b);
        response.sendRedirect("barang");
    }

    // --- Helper Methods Lain Tetap Sama ---
    // --- UPDATE BAGIAN INI AGAR SEARCH BERFUNGSI ---
    private void listBarang(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 1. Cek apakah ada request pencarian? (name="q" dari form di JSP)
        String keyword = request.getParameter("q");

        List<Barang> listBarang;

        // 2. Logika Pemilihan
        if (keyword != null && !keyword.trim().isEmpty()) {
            // Kalau ada kata kunci, panggil method SEARCH
            listBarang = barangDAO.searchBarang(keyword);
        } else {
            // Kalau kosong, panggil method GET ALL (Semua Data)
            listBarang = barangDAO.getAllBarang();
        }

        request.setAttribute("listBarang", listBarang);
        request.getRequestDispatcher("barang-list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("listKategori", kategoriDAO.getAllKategori());
        request.getRequestDispatcher("barang-form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("barang", barangDAO.getBarangById(id));
            request.setAttribute("listKategori", kategoriDAO.getAllKategori());
            request.getRequestDispatcher("barang-form.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect("barang");
        }
    }

    private void deleteBarang(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            barangDAO.deleteBarang(Integer.parseInt(request.getParameter("id")));
        } catch (Exception e) {
        }
        response.sendRedirect("barang");
    }
}