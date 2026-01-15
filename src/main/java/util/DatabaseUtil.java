/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseUtil {

    // Pastikan nama DB, user, password benar
    private static final String URL = "jdbc:postgresql://localhost:5432/toko_elektronik";
    private static final String USER = "postgres";
    private static final String PASSWORD = "bima"; // <--- CEK INI LAGI

    // Load Driver manual untuk memastikan Tomcat membacanya
    static {
        try {
            Class.forName("org.postgresql.Driver");
            System.out.println("Driver PostgreSQL Ditemukan!");
        } catch (ClassNotFoundException e) {
            System.err.println("FATAL: Driver PostgreSQL TIDAK Ditemukan di Library Tomcat!");
            e.printStackTrace();
        }
    }

    public static Connection getConnection() {
        try {
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Tomcat Berhasil Connect ke Database!"); // Cek tulisan ini di Output nanti
            return conn;
        } catch (SQLException e) {
            System.err.println("FATAL: Gagal Connect ke Database!");
            System.err.println("Penyebab: " + e.getMessage()); // Ini akan memberitahu kita error aslinya
            e.printStackTrace();
            return null; // Ini yang bikin error 500 di browser
        }
    }

    // Main method untuk tes manual (seperti yang kamu lakukan tadi)
    public static void main(String[] args) {
        getConnection();
    }
}
