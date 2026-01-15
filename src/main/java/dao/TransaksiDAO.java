package dao;

import model.StokTransaksi;
import util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TransaksiDAO {

    public boolean addTransaksi(int idBarang, String tipe, int jumlah, String keterangan) {
        Connection conn = null;
        PreparedStatement psUpdate = null;
        PreparedStatement psInsert = null;

        try {
            conn = DatabaseUtil.getConnection();
            conn.setAutoCommit(false); // Transaksi Atomik

            // 1. UPDATE STOK DI TABEL BARANG
            // Pastikan pakai logika: stok = stok + ? (Bukan stok = ?)
            String sqlUpdate = "";
            if ("IN".equalsIgnoreCase(tipe)) {
                sqlUpdate = "UPDATE barang SET stok = stok + ? WHERE id_barang = ?";
            } else {
                // Cek dulu biar stok gak minus (Opsional)
                sqlUpdate = "UPDATE barang SET stok = stok - ? WHERE id_barang = ?";
            }

            psUpdate = conn.prepareStatement(sqlUpdate);
            psUpdate.setInt(1, jumlah);
            psUpdate.setInt(2, idBarang);
            psUpdate.executeUpdate();

            // 2. INSERT HISTORY TRANSAKSI
            String sqlInsert = "INSERT INTO stok_transaksi (id_barang, tipe, jumlah, keterangan, tanggal) VALUES (?, ?, ?, ?, CURRENT_TIMESTAMP)";
            psInsert = conn.prepareStatement(sqlInsert);
            psInsert.setInt(1, idBarang);
            psInsert.setString(2, tipe);
            psInsert.setInt(3, jumlah);
            psInsert.setString(4, keterangan);
            psInsert.executeUpdate();

            conn.commit(); // Simpan permanen
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;
        } finally {
            try {
                if (psUpdate != null) {
                    psUpdate.close();
                }
                if (psInsert != null) {
                    psInsert.close();
                }
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public List<StokTransaksi> getAllRiwayat() {
        List<StokTransaksi> list = new ArrayList<>();
        String sql = "SELECT t.*, b.nama AS nama_barang FROM stok_transaksi t JOIN barang b ON t.id_barang = b.id_barang ORDER BY t.tanggal DESC";

        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                StokTransaksi t = new StokTransaksi();
                t.setId(rs.getInt("id"));
                t.setIdBarang(rs.getInt("id_barang"));
                t.setNamaBarang(rs.getString("nama_barang"));
                t.setTipe(rs.getString("tipe"));
                t.setJumlah(rs.getInt("jumlah"));
                t.setTanggal(rs.getTimestamp("tanggal"));
                t.setKeterangan(rs.getString("keterangan"));
                list.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // --- FITUR FILTER LAPORAN ---
    public List<StokTransaksi> getRiwayatByDate(String startDate, String endDate) {
        List<StokTransaksi> list = new ArrayList<>();
        // Kita gunakan CAST(tanggal AS DATE) supaya jam/menit diabaikan, fokus ke tanggalnya saja
        String sql = "SELECT t.*, b.nama AS nama_barang "
                + "FROM stok_transaksi t "
                + "JOIN barang b ON t.id_barang = b.id_barang "
                + "WHERE CAST(t.tanggal AS DATE) BETWEEN ? AND ? "
                + "ORDER BY t.tanggal DESC";

        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            // Konversi String "yyyy-mm-dd" ke SQL Date
            ps.setDate(1, Date.valueOf(startDate));
            ps.setDate(2, Date.valueOf(endDate));

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    StokTransaksi t = new StokTransaksi();
                    t.setId(rs.getInt("id"));
                    t.setIdBarang(rs.getInt("id_barang"));
                    t.setNamaBarang(rs.getString("nama_barang"));
                    t.setTipe(rs.getString("tipe"));
                    t.setJumlah(rs.getInt("jumlah"));
                    t.setTanggal(rs.getTimestamp("tanggal"));
                    t.setKeterangan(rs.getString("keterangan"));
                    list.add(t);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
