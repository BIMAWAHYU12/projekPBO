/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import dao.BarangDAO;
import dao.TransaksiDAO;
import model.Barang;
import model.StokTransaksi;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/transaksi")
public class TransaksiServlet extends HttpServlet {

    private BarangDAO barangDAO = new BarangDAO();
    private TransaksiDAO transaksiDAO = new TransaksiDAO();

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
            case "form":
                request.setAttribute("listBarang", barangDAO.getAllBarang());
                request.getRequestDispatcher("transaksi-form.jsp").forward(request, response);
                break;

            case "riwayat":
                // --- LOGIC FILTER TANGGAL ---
                String start = request.getParameter("start");
                String end = request.getParameter("end");
                List<StokTransaksi> listRiwayat;

                if (start != null && !start.isEmpty() && end != null && !end.isEmpty()) {
                    // Jika user pilih tanggal, panggil method filter
                    listRiwayat = transaksiDAO.getRiwayatByDate(start, end);
                    request.setAttribute("filterStart", start); // Kirim balik biar input date tetap terisi
                    request.setAttribute("filterEnd", end);
                } else {
                    // Jika tidak, tampilkan semua
                    listRiwayat = transaksiDAO.getAllRiwayat();
                }

                request.setAttribute("listRiwayat", listRiwayat);
                request.getRequestDispatcher("laporan.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("dashboard");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Ambil data dari Form
            int idBarang = Integer.parseInt(request.getParameter("id_barang"));
            String tipe = request.getParameter("tipe"); // "IN" atau "OUT"
            int jumlah = Integer.parseInt(request.getParameter("jumlah"));
            String keterangan = request.getParameter("keterangan");

            // Validasi sederhana
            if (jumlah <= 0) {
                response.sendRedirect("transaksi?error=jumlah_invalid");
                return;
            }

            // Panggil DAO untuk eksekusi atomik (Update stok & Insert history)
            boolean sukses = transaksiDAO.addTransaksi(idBarang, tipe, jumlah, keterangan);

            if (sukses) {
                // Jika sukses, kembali ke list barang untuk melihat stok berubah
                response.sendRedirect("barang");
            } else {
                response.sendRedirect("transaksi?error=gagal_db");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("transaksi?error=format_salah");
        }
    }
}
