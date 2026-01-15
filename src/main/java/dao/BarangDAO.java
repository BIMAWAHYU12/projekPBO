package dao;

import model.Barang;
import util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BarangDAO {

    // --- FITUR SEARCH & LIST ---
    public List<Barang> getAllBarang() {
        // Query ini sudah benar (pakai JOIN)
        return getBarangByQuery("SELECT b.*, k.nama as nama_kategori FROM barang b JOIN kategori k ON b.kategori_id = k.id_kategori ORDER BY b.id_barang ASC");
    }

    public List<Barang> searchBarang(String keyword) {
        // Query ini juga sudah benar (pakai JOIN)
        String sql = "SELECT b.*, k.nama as nama_kategori FROM barang b JOIN kategori k ON b.kategori_id = k.id_kategori "
                + "WHERE LOWER(b.nama) LIKE ? OR LOWER(k.nama) LIKE ? ORDER BY b.id_barang ASC";
        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            String key = "%" + keyword.toLowerCase() + "%";
            ps.setString(1, key);
            ps.setString(2, key);
            return mapResultSet(ps.executeQuery());
        } catch (SQLException e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    // --- FITUR STATISTIK DASHBOARD ---
    public int getTotalJenisBarang() {
        return getSingleInt("SELECT COUNT(*) FROM barang");
    }

    public int getTotalStokFisik() {
        return getSingleInt("SELECT COALESCE(SUM(stok), 0) FROM barang");
    }

    public int getJumlahStokMenipis() {
        return getSingleInt("SELECT COUNT(*) FROM barang WHERE stok < 5");
    }

    // --- CRUD ---
    public Barang getBarangById(int id) {
        String sql = "SELECT * FROM barang WHERE id_barang = ?";
        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Barang b = new Barang();
                b.setIdBarang(rs.getInt("id_barang"));
                b.setNama(rs.getString("nama"));
                b.setKategoriId(rs.getInt("kategori_id"));
                b.setStok(rs.getInt("stok"));
                b.setLokasi(rs.getString("lokasi"));
                return b;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insertBarang(Barang b) {
        // Tambahkan kolom gambar
        String sql = "INSERT INTO barang (nama, kategori_id, stok, lokasi, gambar) VALUES (?, ?, 0, ?, ?)";
        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getNama());
            ps.setInt(2, b.getKategoriId());
            ps.setString(3, b.getLokasi());

            // TAMBAHAN
            ps.setString(4, b.getGambar());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            return false;
        }
    }

    // --- PENTING: METHOD INI TIDAK MENGUBAH STOK ---
    public boolean updateBarang(Barang b) {
        // Kita update gambar juga jika user mengupload baru
        String sql = "UPDATE barang SET nama=?, kategori_id=?, lokasi=?, gambar=? WHERE id_barang=?";
        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getNama());
            ps.setInt(2, b.getKategoriId());
            ps.setString(3, b.getLokasi());

            // TAMBAHAN
            ps.setString(4, b.getGambar());
            ps.setInt(5, b.getIdBarang());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            return false;
        }
    }

    public boolean deleteBarang(int id) {
        String sql = "DELETE FROM barang WHERE id_barang=?";
        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            return false;
        }
    }

    // --- Helper ---
    private List<Barang> getBarangByQuery(String sql) {
        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            return mapResultSet(rs);
        } catch (SQLException e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    // Helper ini mewajibkan kolom 'nama_kategori' ada di hasil query
    private List<Barang> mapResultSet(ResultSet rs) throws SQLException {
        List<Barang> list = new ArrayList<>();
        while (rs.next()) {
            Barang b = new Barang();
            b.setIdBarang(rs.getInt("id_barang"));
            b.setNama(rs.getString("nama"));
            b.setKategoriId(rs.getInt("kategori_id"));
            b.setNamaKategori(rs.getString("nama_kategori")); // <-- Ini biang kerok error sebelumnya
            b.setStok(rs.getInt("stok"));
            b.setLokasi(rs.getString("lokasi"));
            b.setGambar(rs.getString("gambar"));
            list.add(b);
        }
        return list;
    }

    private int getSingleInt(String sql) {
        try (Connection conn = DatabaseUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // --- FITUR CHART DASHBOARD ---
    // Mengambil 5 barang dengan stok terbanyak untuk ditampilkan di grafik
    public List<Barang> getTop5Stok() {
        // PERBAIKAN: Menambahkan JOIN agar kolom 'nama_kategori' tersedia
        String sql = "SELECT b.*, k.nama as nama_kategori "
                + "FROM barang b "
                + "JOIN kategori k ON b.kategori_id = k.id_kategori "
                + "ORDER BY b.stok DESC LIMIT 5";

        return getBarangByQuery(sql);
    }

    public List<Barang> getBarangPreview() {
        // Kita limit 8 saja biar dashboard gak berat
        String sql = "SELECT b.*, k.nama as nama_kategori "
                + "FROM barang b "
                + "JOIN kategori k ON b.kategori_id = k.id_kategori "
                + "ORDER BY b.id_barang DESC LIMIT 8";
        return getBarangByQuery(sql);
    }
}
