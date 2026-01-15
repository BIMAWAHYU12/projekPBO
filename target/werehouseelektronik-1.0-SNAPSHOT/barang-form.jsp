<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<%-- 1. CEK SESSION --%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Form Barang - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Oswald:wght@500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        /* Menggunakan Variabel Sidebar agar konsisten */
        :root { --primary: #b71c1c; --sidebar-width: 260px; --bg-body: #f3f4f6; }
        
        body { font-family: 'Inter', sans-serif; background-color: var(--bg-body); margin: 0; padding-bottom: 50px; }

        /* Layout Content */
        .main-content { margin-left: var(--sidebar-width); padding: 40px; width: calc(100% - var(--sidebar-width)); }
        
        /* Form Card Styling */
        .card-form {
            background: white; border-radius: 16px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); border: 1px solid rgba(0,0,0,0.02);
            overflow: hidden;
        }
        .card-header-custom {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            padding: 25px 30px; border-bottom: 1px solid rgba(255,255,255,0.1);
            color: white; display: flex; justify-content: space-between; align-items: center;
        }

        /* Input Styling */
        .form-label { font-weight: 600; font-size: 0.85rem; color: #64748b; margin-bottom: 8px; text-transform: uppercase; letter-spacing: 0.5px; }
        .form-control, .form-select {
            padding: 12px 15px; border-radius: 8px; border: 1px solid #e2e8f0;
            font-size: 0.95rem; transition: 0.3s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--primary); box-shadow: 0 0 0 4px rgba(183, 28, 28, 0.1);
        }

        /* Upload Area Keren */
        .upload-area {
            border: 2px dashed #cbd5e1; border-radius: 12px;
            padding: 30px; text-align: center; cursor: pointer;
            background: #f8fafc; transition: 0.3s; position: relative;
        }
        .upload-area:hover { border-color: var(--primary); background: #fff5f5; }
        .upload-icon { font-size: 2.5rem; color: #94a3b8; margin-bottom: 10px; transition: 0.3s; }
        .upload-area:hover .upload-icon { color: var(--primary); transform: scale(1.1); }
        
        .preview-container { margin-top: 15px; display: none; text-align: center; }
        .preview-img { max-height: 200px; border-radius: 8px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); border: 1px solid #eee; }

        /* Button */
        .btn-submit {
            background: var(--primary); color: white; width: 100%;
            padding: 14px; border-radius: 8px; border: none;
            font-family: 'Oswald', sans-serif; font-size: 1.1rem; letter-spacing: 1px;
            transition: 0.3s; display: flex; align-items: center; justify-content: center; gap: 10px;
        }
        .btn-submit:hover { background: #991b1b; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(183, 28, 28, 0.3); }
        .btn-submit:disabled { background: #ccc; cursor: not-allowed; transform: none; }

        /* Animation */
        .animate-up { animation: fadeInUp 0.5s ease-out forwards; opacity: 0; transform: translateY(20px); }
        @keyframes fadeInUp { to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>

    <jsp:include page="components/sidebar.jsp">
        <jsp:param name="active" value="barang" />
    </jsp:include>

    <div class="main-content animate-up">
        
        <div class="row justify-content-center">
            <div class="col-lg-8">
                
                <div class="mb-4">
                    <a href="barang" class="text-decoration-none text-muted fw-bold small">
                        <i class="bi bi-arrow-left me-1"></i> KEMBALI KE DAFTAR
                    </a>
                </div>

                <div class="card-form">
                    <div class="card-header-custom">
                        <div>
                            <h4 class="m-0 fw-bold font-monospace text-uppercase">
                                ${barang != null ? 'EDIT DATA BARANG' : 'INPUT BARANG BARU'}
                            </h4>
                            <small class="opacity-75">Isi formulir di bawah dengan lengkap.</small>
                        </div>
                        <i class="bi bi-pencil-square fs-3 opacity-50"></i>
                    </div>

                    <div class="p-4 p-md-5">
                        <form action="${pageContext.request.contextPath}/barang" method="post" enctype="multipart/form-data" id="formBarang">
                            
                            <c:if test="${barang != null}">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="id" value="${barang.idBarang}">
                                <input type="hidden" name="gambarLama" value="${barang.gambar}">
                            </c:if>
                            <c:if test="${barang == null}">
                                <input type="hidden" name="action" value="insert">
                            </c:if>

                            <div class="mb-4">
                                <label class="form-label">Nama Produk / Barang</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white border-end-0"><i class="bi bi-tag text-muted"></i></span>
                                    <input type="text" name="nama" class="form-control border-start-0 ps-0" 
                                           placeholder="Contoh: Laptop Asus ROG Zephyrus..." 
                                           value="${barang.nama}" required autofocus>
                                </div>
                            </div>

                            <div class="row g-4 mb-4">
                                <div class="col-md-6">
                                    <label class="form-label">Kategori</label>
                                    <select name="kategori_id" class="form-select" required>
                                        <option value="" disabled selected>-- Pilih Kategori --</option>
                                        <c:forEach var="k" items="${listKategori}">
                                            <option value="${k.idKategori}" ${k.idKategori == barang.kategoriId ? 'selected' : ''}>
                                                ${k.nama}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Lokasi Rak</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-white border-end-0"><i class="bi bi-geo-alt text-muted"></i></span>
                                        <input type="text" name="lokasi" class="form-control border-start-0 ps-0" 
                                               placeholder="Kode Rak (Misal: A-01)" 
                                               value="${barang.lokasi}" required>
                                    </div>
                                </div>
                            </div>

                            <div class="mb-5">
                                <label class="form-label">Foto Produk</label>
                                
                                <input type="file" name="foto" id="fileInput" class="d-none" accept="image/*" onchange="previewFile(event)">
                                
                                <label for="fileInput" class="d-block w-100">
                                    <div class="upload-area">
                                        <i class="bi bi-cloud-arrow-up-fill upload-icon"></i>
                                        <h6 class="fw-bold text-dark mb-1">Klik untuk Upload Foto</h6>
                                        <small class="text-muted">Format JPG/PNG. Maksimal 2MB.</small>
                                        
                                        <div id="previewBox" class="preview-container ${barang.gambar != null ? 'd-block' : ''}">
                                            <div class="text-success small fw-bold mb-2"><i class="bi bi-check-circle-fill"></i> Foto Terpilih:</div>
                                            <img id="imgPreview" 
                                                 src="${barang.gambar != null ? 'uploads/'.concat(barang.gambar) : ''}" 
                                                 class="preview-img" alt="Preview">
                                        </div>
                                    </div>
                                </label>
                            </div>

                            <button type="submit" class="btn-submit" id="btnSave">
                                <span id="btnText">SIMPAN DATA BARANG</span>
                                <span id="btnSpinner" class="spinner-border spinner-border-sm d-none" role="status" aria-hidden="true"></span>
                            </button>

                        </form>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-4 mt-4 mt-lg-0">
                <div class="bg-white p-4 rounded-4 shadow-sm border border-light">
                    <h6 class="fw-bold mb-3"><i class="bi bi-info-circle-fill text-primary me-2"></i>INSTRUKSI</h6>
                    <ul class="ps-3 mb-0 text-muted small d-flex flex-column gap-2">
                        <li><strong>Nama Barang:</strong> Gunakan nama lengkap agar mudah dicari (Merk + Tipe + Spesifikasi).</li>
                        <li><strong>Kategori:</strong> Pastikan kategori sesuai untuk laporan yang akurat.</li>
                        <li><strong>Lokasi:</strong> Gunakan kode rak fisik yang ada di gudang.</li>
                        <li><strong>Foto:</strong> Disarankan rasio 1:1 (Persegi) dengan latar belakang putih/bersih.</li>
                    </ul>
                </div>
            </div>
        </div>

    </div>

    <script>
        // Preview Image Logic
        function previewFile(event) {
            const input = event.target;
            const previewBox = document.getElementById('previewBox');
            const imgElem = document.getElementById('imgPreview');

            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    imgElem.src = e.target.result;
                    previewBox.style.display = 'block';
                }
                reader.readAsDataURL(input.files[0]);
            }
        }

        // Loading Button Logic
        document.getElementById('formBarang').addEventListener('submit', function() {
            const btn = document.getElementById('btnSave');
            const txt = document.getElementById('btnText');
            const spin = document.getElementById('btnSpinner');

            // Disable button & show spinner
            btn.disabled = true;
            txt.innerText = "MENYIMPAN...";
            spin.classList.remove('d-none');
        });
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>