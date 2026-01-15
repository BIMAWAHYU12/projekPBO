/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class Barang {

    private int idBarang;
    private String nama;
    private int kategoriId;
    private int stok;
    private String lokasi;
    private String gambar;

    // Field Tambahan (Bukan dari tabel barang, tapi untuk display hasil join kategori)
    private String namaKategori;

    // Constructor Kosong
    public Barang() {
    }

    // Constructor Full
    public Barang(int idBarang, String nama, int kategoriId, int stok, String lokasi) {
        this.idBarang = idBarang;
        this.nama = nama;
        this.kategoriId = kategoriId;
        this.stok = stok;
        this.lokasi = lokasi;
    }

    // Getter & Setter
    public int getIdBarang() {
        return idBarang;
    }

    public void setIdBarang(int idBarang) {
        this.idBarang = idBarang;
    }

    public String getNama() {
        return nama;
    }

    public void setNama(String nama) {
        this.nama = nama;
    }

    public int getKategoriId() {
        return kategoriId;
    }

    public void setKategoriId(int kategoriId) {
        this.kategoriId = kategoriId;
    }

    public int getStok() {
        return stok;
    }

    public void setStok(int stok) {
        this.stok = stok;
    }

    public String getLokasi() {
        return lokasi;
    }

    public void setLokasi(String lokasi) {
        this.lokasi = lokasi;
    }

    public String getNamaKategori() {
        return namaKategori;
    }

    public void setNamaKategori(String namaKategori) {
        this.namaKategori = namaKategori;
    }

    public String getGambar() {
        return gambar;
    }

    public void setGambar(String gambar) {
        this.gambar = gambar;
    }
}
