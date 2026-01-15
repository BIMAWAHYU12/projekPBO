<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Skema Database - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        :root { --primary: #b71c1c; --sidebar-width: 260px; --bg-body: #f8fafc; }
        body { font-family: 'Inter', sans-serif; background-color: var(--bg-body); margin: 0; padding-bottom: 50px; }
        .main-content { margin-left: var(--sidebar-width); padding: 40px; width: calc(100% - var(--sidebar-width)); }
        
        /* Card Style - Lebih Flat & Bersih */
        .schema-card {
            background: white; border: 1px solid #e2e8f0; border-radius: 12px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.02); margin-bottom: 30px; /* Jarak antar tabel lebih jauh */
            transition: 0.3s;
        }
        .schema-card:hover { box-shadow: 0 10px 30px rgba(0,0,0,0.05); border-color: #cbd5e1; }

        /* Header Card */
        .schema-header {
            padding: 20px 25px; border-bottom: 1px solid #e2e8f0; background: #f8fafc;
            display: flex; justify-content: space-between; align-items: center;
        }
        .table-name { font-family: 'JetBrains Mono', monospace; font-weight: 700; color: #1e293b; font-size: 1.2rem; }
        .table-desc { font-size: 0.9rem; color: #64748b; margin-top: 4px; }

        /* Table Styling */
        .table-schema { width: 100%; margin-bottom: 0; }
        .table-schema th { 
            background: white; color: #64748b; font-size: 0.8rem; font-weight: 600;
            text-transform: uppercase; letter-spacing: 1px; padding: 15px 25px; border-bottom: 2px solid #f1f5f9; 
        }
        .table-schema td { padding: 15px 25px; vertical-align: middle; border-bottom: 1px solid #f1f5f9; font-size: 0.95rem; }
        .table-schema tr:last-child td { border-bottom: none; }

        /* Typography */
        .col-name { font-family: 'JetBrains Mono', monospace; font-weight: 600; color: #334155; }
        .col-type { color: #d97706; font-family: 'JetBrains Mono', monospace; font-size: 0.9rem; }
        .col-desc { color: #475569; font-size: 0.9rem; line-height: 1.5; }

        /* Badges */
        .badge-key { font-size: 0.7rem; padding: 5px 10px; border-radius: 6px; font-weight: 700; display: inline-block; min-width: 40px; text-align: center; }
        .pk { background: #fff7ed; color: #c2410c; border: 1px solid #ffedd5; }
        .fk { background: #eff6ff; color: #2563eb; border: 1px solid #dbeafe; }
        
        /* Nomor Urut Tabel */
        .table-num { 
            background: #e2e8f0; color: #64748b; width: 30px; height: 30px; 
            border-radius: 50%; display: flex; align-items: center; justify-content: center;
            font-weight: bold; font-size: 0.8rem; margin-right: 15px;
        }
    </style>
</head>
<body>

    <jsp:include page="components/sidebar.jsp">
        <jsp:param name="active" value="skema" />
    </jsp:include>

    <div class="main-content">
        
        <div class="mb-5 border-bottom pb-4">
            <h2 class="fw-bold m-0" style="font-family:'Oswald'; color:#1e293b">DOKUMENTASI SKEMA DATABASE</h2>
            <p class="text-muted mt-2">
                Struktur tabel PostgreSQL untuk sistem <strong>Werehouse Pro</strong>.
            </p>
            
            <div class="d-flex gap-3 mt-3">
                <span class="d-flex align-items-center gap-2 small text-muted"><span class="badge-key pk">PK</span> Primary Key</span>
                <span class="d-flex align-items-center gap-2 small text-muted"><span class="badge-key fk">FK</span> Foreign Key</span>
            </div>
        </div>

        <div class="row">
            
            <div class="col-12">
                <div class="schema-card">
                    <div class="schema-header">
                        <div class="d-flex align-items-center">
                            <div class="table-num">1</div>
                            <div>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="table-name">users</span>
                                    <i class="bi bi-shield-lock text-muted opacity-50"></i>
                                </div>
                                <div class="table-desc">Tabel untuk manajemen autentikasi pengguna.</div>
                            </div>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-schema table-hover">
                            <thead>
                                <tr>
                                    <th width="10%">Key</th>
                                    <th width="25%">Nama Kolom</th>
                                    <th width="15%">Tipe Data</th>
                                    <th width="50%">Fungsi / Keterangan</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><span class="badge-key pk">PK</span></td>
                                    <td><span class="col-name">id_user</span></td>
                                    <td><span class="col-type">serial</span></td>
                                    <td><span class="col-desc">ID unik pengguna (Auto Increment).</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">username</span></td>
                                    <td><span class="col-type">varchar(50)</span></td>
                                    <td><span class="col-desc">Nama akun untuk login.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">password</span></td>
                                    <td><span class="col-type">varchar(255)</span></td>
                                    <td><span class="col-desc">Kata sandi pengguna.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">role</span></td>
                                    <td><span class="col-type">varchar(20)</span></td>
                                    <td><span class="col-desc">Hak akses (Admin/Staff/Manager).</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-12">
                <div class="schema-card">
                    <div class="schema-header">
                        <div class="d-flex align-items-center">
                            <div class="table-num">2</div>
                            <div>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="table-name">kategori</span>
                                    <i class="bi bi-tag text-muted opacity-50"></i>
                                </div>
                                <div class="table-desc">Master data untuk jenis-jenis barang.</div>
                            </div>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-schema table-hover">
                            <thead>
                                <tr>
                                    <th width="10%">Key</th>
                                    <th width="25%">Nama Kolom</th>
                                    <th width="15%">Tipe Data</th>
                                    <th width="50%">Fungsi / Keterangan</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><span class="badge-key pk">PK</span></td>
                                    <td><span class="col-name">id_kategori</span></td>
                                    <td><span class="col-type">serial</span></td>
                                    <td><span class="col-desc">ID unik kategori.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">nama</span></td>
                                    <td><span class="col-type">varchar(100)</span></td>
                                    <td><span class="col-desc">Nama kategori (Contoh: Elektronik, Aksesoris).</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-12">
                <div class="schema-card border-primary" style="border-width: 1px;">
                    <div class="schema-header bg-primary bg-opacity-10">
                        <div class="d-flex align-items-center">
                            <div class="table-num bg-primary text-white">3</div>
                            <div>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="table-name text-primary">barang</span>
                                    <span class="badge bg-primary rounded-pill" style="font-size:0.7rem">MAIN TABLE</span>
                                </div>
                                <div class="table-desc text-dark">Penyimpanan utama data inventaris produk.</div>
                            </div>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-schema table-hover">
                            <thead>
                                <tr>
                                    <th width="10%">Key</th>
                                    <th width="25%">Nama Kolom</th>
                                    <th width="15%">Tipe Data</th>
                                    <th width="50%">Fungsi / Keterangan</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><span class="badge-key pk">PK</span></td>
                                    <td><span class="col-name">id_barang</span></td>
                                    <td><span class="col-type">serial</span></td>
                                    <td><span class="col-desc">Kode unik barang (Auto Increment).</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">nama</span></td>
                                    <td><span class="col-type">varchar(100)</span></td>
                                    <td><span class="col-desc">Nama produk lengkap.</span></td>
                                </tr>
                                <tr>
                                    <td><span class="badge-key fk">FK</span></td>
                                    <td><span class="col-name">kategori_id</span></td>
                                    <td><span class="col-type">integer</span></td>
                                    <td><span class="col-desc text-primary"><i class="bi bi-arrow-return-right"></i> Terhubung ke tabel <b>kategori (id_kategori)</b>.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">stok</span></td>
                                    <td><span class="col-type">integer</span></td>
                                    <td><span class="col-desc">Jumlah stok fisik saat ini.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">lokasi</span></td>
                                    <td><span class="col-type">varchar(100)</span></td>
                                    <td><span class="col-desc">Kode rak atau posisi gudang.</span></td>
                                </tr>
                                <tr class="bg-warning bg-opacity-10">
                                    <td></td>
                                    <td>
                                        <i class="bi bi-image text-warning me-1"></i>
                                        <span class="col-name text-dark">gambar</span>
                                    </td>
                                    <td><span class="col-type fw-bold text-dark">varchar(255)</span></td>
                                    <td><span class="col-desc fw-bold text-dark">Menyimpan nama file (UUID) saja. File fisik ada di folder <code>web/uploads</code>.</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div class="col-12">
                <div class="schema-card">
                    <div class="schema-header">
                        <div class="d-flex align-items-center">
                            <div class="table-num">4</div>
                            <div>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="table-name">stok_transaksi</span>
                                    <i class="bi bi-arrow-left-right text-muted opacity-50"></i>
                                </div>
                                <div class="table-desc">Pencatatan riwayat barang masuk dan keluar.</div>
                            </div>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-schema table-hover">
                            <thead>
                                <tr>
                                    <th width="10%">Key</th>
                                    <th width="25%">Nama Kolom</th>
                                    <th width="15%">Tipe Data</th>
                                    <th width="50%">Fungsi / Keterangan</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><span class="badge-key pk">PK</span></td>
                                    <td><span class="col-name">id</span></td>
                                    <td><span class="col-type">serial</span></td>
                                    <td><span class="col-desc">ID transaksi.</span></td>
                                </tr>
                                <tr>
                                    <td><span class="badge-key fk">FK</span></td>
                                    <td><span class="col-name">id_barang</span></td>
                                    <td><span class="col-type">integer</span></td>
                                    <td><span class="col-desc text-primary"><i class="bi bi-arrow-return-right"></i> Terhubung ke tabel <b>barang (id_barang)</b>.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">tipe</span></td>
                                    <td><span class="col-type">varchar(10)</span></td>
                                    <td><span class="col-desc">Nilai: <b>'IN'</b> (Masuk) atau <b>'OUT'</b> (Keluar).</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">jumlah</span></td>
                                    <td><span class="col-type">integer</span></td>
                                    <td><span class="col-desc">Jumlah unit yang dimutasi.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">tanggal</span></td>
                                    <td><span class="col-type">timestamp</span></td>
                                    <td><span class="col-desc">Waktu terjadinya transaksi.</span></td>
                                </tr>
                                <tr>
                                    <td></td>
                                    <td><span class="col-name">keterangan</span></td>
                                    <td><span class="col-type">text</span></td>
                                    <td><span class="col-desc">Catatan tambahan manual.</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>