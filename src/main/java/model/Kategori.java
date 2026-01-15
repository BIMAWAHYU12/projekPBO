/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class Kategori {
    private int idKategori;
    private String nama;

    // Constructor Kosong
    public Kategori() {
    }

    // Constructor Full
    public Kategori(int idKategori, String nama) {
        this.idKategori = idKategori;
        this.nama = nama;
    }

    // Getter & Setter
    public int getIdKategori() {
        return idKategori;
    }

    public void setIdKategori(int idKategori) {
        this.idKategori = idKategori;
    }

    public String getNama() {
        return nama;
    }

    public void setNama(String nama) {
        this.nama = nama;
    }
}