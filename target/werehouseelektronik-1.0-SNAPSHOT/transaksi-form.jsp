<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<% if (session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; } %>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Transaksi - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Oswald:wght@700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        .glass-panel { background: white; border-radius: 20px; box-shadow: 0 20px 40px rgba(0,0,0,0.05); overflow: hidden; border: 1px solid rgba(0,0,0,0.02); }
        .product-select-box { border: 2px dashed #cbd5e1; border-radius: 12px; padding: 25px; text-align: center; cursor: pointer; transition: 0.3s; background: #f8fafc; min-height: 140px; display: flex; align-items: center; justify-content: center; }
        .product-select-box:hover { border-color: var(--primary); background: #fff5f5; transform: translateY(-2px); }
        .product-select-box.filled { border-style: solid; background: white; border-color: #22c55e; }
        .custom-radio-card { border: 1px solid #e2e8f0; border-radius: 12px; padding: 20px; cursor: pointer; text-align: center; transition: 0.3s; background: white; height: 100%; display: flex; flex-direction: column; align-items: center; justify-content: center; }
        .custom-radio-card:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .type-selector { display: none; }
        #typeIn:checked ~ .row .col-6:first-child .custom-radio-card { border-color: #22c55e; background: #f0fdf4; color: #166534; box-shadow: 0 0 0 2px #22c55e; }
        #typeOut:checked ~ .row .col-6:last-child .custom-radio-card { border-color: #ef4444; background: #fef2f2; color: #991b1b; box-shadow: 0 0 0 2px #ef4444; }
        .btn-submit { background: #334155; color: white; width: 100%; padding: 15px; border-radius: 50px; border: none; font-weight: 700; letter-spacing: 1px; transition: 0.3s; font-family: 'Oswald'; font-size: 1.1rem; }
        .btn-submit:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        .item-grid { cursor: pointer; transition: 0.2s; border: 1px solid #eee; border-radius: 8px; overflow: hidden; }
        .item-grid:hover { border-color: var(--primary); transform: scale(1.03); box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
    </style>
</head>
<body>

    <jsp:include page="components/sidebar.jsp">
        <jsp:param name="active" value="transaksi" />
    </jsp:include>

    <div class="main-content animate-fade-in">
        <div class="row g-0 glass-panel">
            <div class="col-lg-7 p-5">
                <h3 class="fw-bold mb-4 font-monospace text-uppercase" style="color:#1e293b">INPUT MUTASI</h3>
                
                <form action="transaksi" method="post" id="transaksiForm">
                    <input type="hidden" name="action" value="simpan">
                    <input type="hidden" name="id_barang" id="selectedIdBarang" required>

                    <div class="mb-4">
                        <label class="form-label text-muted small fw-bold mb-2">1. PILIH BARANG</label>
                        <div class="product-select-box" id="visualSelector" data-bs-toggle="modal" data-bs-target="#modalPilihBarang">
                            <div id="placeholderView" class="text-muted">
                                <i class="bi bi-search display-6 mb-2 d-block opacity-50"></i> 
                                <span class="fw-bold small">KLIK UNTUK CARI BARANG</span>
                            </div>
                            <div id="selectedView" class="d-none w-100 h-100 d-flex align-items-center gap-4 px-3">
                                <img src="" id="displayImg" style="width:80px; height:80px; object-fit:cover; border-radius:8px; border:1px solid #eee;" onerror="this.src='https://placehold.co/100x100?text=IMG'">
                                <div class="text-start flex-grow-1">
                                    <div class="fw-bold fs-5 text-dark" id="displayName">Nama Barang</div>
                                    <div class="d-flex gap-3 mt-1">
                                        <span class="badge bg-light text-dark border">Stok: <span id="displayStok">0</span></span>
                                        <span class="badge bg-light text-dark border"><i class="bi bi-geo-alt me-1"></i><span id="displayRak">-</span></span>
                                    </div>
                                </div>
                                <div class="text-success"><i class="bi bi-check-circle-fill fs-3"></i></div>
                            </div>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label text-muted small fw-bold mb-2">2. JENIS TRANSAKSI</label>
                        <input type="radio" name="tipe" value="IN" id="typeIn" class="type-selector" required onchange="updateUI('IN')">
                        <input type="radio" name="tipe" value="OUT" id="typeOut" class="type-selector" onchange="updateUI('OUT')">
                        
                        <div class="row g-3">
                            <div class="col-6">
                                <label for="typeIn" class="w-100 h-100 m-0">
                                    <div class="custom-radio-card">
                                        <i class="bi bi-box-arrow-in-down display-6 mb-2"></i>
                                        <div class="fw-bold">BARANG MASUK</div>
                                        <small class="opacity-75">Pembelian / Retur</small>
                                    </div>
                                </label>
                            </div>
                            <div class="col-6">
                                <label for="typeOut" class="w-100 h-100 m-0">
                                    <div class="custom-radio-card">
                                        <i class="bi bi-box-arrow-up display-6 mb-2"></i>
                                        <div class="fw-bold">BARANG KELUAR</div>
                                        <small class="opacity-75">Penjualan / Rusak</small>
                                    </div>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="row mb-4">
                        <div class="col-6">
                            <label class="form-label text-muted small fw-bold">3. JUMLAH UNIT</label>
                            <input type="number" name="jumlah" class="form-control fs-5 fw-bold" min="1" placeholder="0" required>
                        </div>
                        <div class="col-6">
                            <label class="form-label text-muted small fw-bold">KETERANGAN</label>
                            <input type="text" name="keterangan" class="form-control fs-5" placeholder="Opsional...">
                        </div>
                    </div>

                    <button type="submit" id="btnSubmit" class="btn-submit shadow-sm">SIMPAN DATA</button>
                </form>
            </div>

            <div class="col-lg-5 text-white p-5 d-flex flex-column justify-content-center" style="background: #1e293b; position:relative;">
                <i class="bi bi-clipboard-data" style="position:absolute; right:-30px; bottom:-30px; font-size:15rem; opacity:0.05;"></i>
                <h2 class="fw-bold mb-4" style="font-family:'Oswald'">GUIDELINE</h2>
                <div class="d-flex flex-column gap-4" style="position:relative; z-index:2;">
                    <div class="d-flex gap-3">
                        <div class="rounded-circle bg-success d-flex align-items-center justify-content-center flex-shrink-0" style="width:40px; height:40px;"><i class="bi bi-check-lg"></i></div>
                        <div>
                            <h6 class="fw-bold text-success-emphasis">BARANG MASUK (IN)</h6>
                            <p class="small opacity-75 m-0">Pilih opsi ini jika stok bertambah di gudang fisik.</p>
                        </div>
                    </div>
                    <div class="d-flex gap-3">
                        <div class="rounded-circle bg-danger d-flex align-items-center justify-content-center flex-shrink-0" style="width:40px; height:40px;"><i class="bi bi-x-lg"></i></div>
                        <div>
                            <h6 class="fw-bold text-danger-emphasis">BARANG KELUAR (OUT)</h6>
                            <p class="small opacity-75 m-0">Pilih opsi ini jika barang berkurang (Terjual/Hilang).</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalPilihBarang" tabindex="-1">
        <div class="modal-dialog modal-lg modal-dialog-scrollable">
            <div class="modal-content border-0">
                <div class="modal-header border-0"><h5 class="fw-bold">Cari Data Barang</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
                <div class="modal-body pt-0">
                    <input type="text" id="modalSearch" class="form-control mb-3" placeholder="Ketik nama barang..." onkeyup="filterBarang()">
                    <div class="row g-3" id="itemsContainer">
                        <c:forEach var="b" items="${listBarang}">
                            <div class="col-6 col-md-4 item-col" data-name="${b.nama.toLowerCase()}">
                                <div class="item-grid p-2 h-100" onclick="pilihBarang('${b.idBarang}', '${b.nama}', '${b.stok}', '${b.lokasi}', '${b.gambar != null ? b.gambar : ''}')">
                                    <div class="bg-light rounded d-flex align-items-center justify-content-center mb-2" style="height:120px;">
                                        <img src="uploads/${b.gambar != null ? b.gambar : 'default.png'}" style="max-height:100px; max-width:100%;" onerror="this.src='https://placehold.co/100?text=IMG'">
                                    </div>
                                    <div class="fw-bold text-dark small text-truncate px-1">${b.nama}</div>
                                    <div class="d-flex justify-content-between px-1 mt-1">
                                        <small class="text-muted">Stok: ${b.stok}</small>
                                        <small class="badge bg-light text-dark border">${b.lokasi}</small>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function updateUI(type) {
            const btn = document.getElementById('btnSubmit');
            if(type === 'IN') { 
                btn.style.backgroundColor = '#166534'; // Green
                btn.innerHTML = '<i class="bi bi-arrow-down-circle me-2"></i>SIMPAN STOK MASUK';
            } else { 
                btn.style.backgroundColor = '#991b1b'; // Red
                btn.innerHTML = '<i class="bi bi-arrow-up-circle me-2"></i>SIMPAN STOK KELUAR';
            }
        }

        function pilihBarang(id, nama, stok, rak, img) {
            document.getElementById('selectedIdBarang').value = id;
            document.getElementById('displayName').innerText = nama;
            document.getElementById('displayStok').innerText = stok;
            document.getElementById('displayRak').innerText = rak;
            
            // PERBAIKAN LOGIKA GAMBAR DISINI
            const imgElement = document.getElementById('displayImg');
            if (img && img.trim() !== '' && img !== 'null') {
                imgElement.src = 'uploads/' + img;
            } else {
                imgElement.src = 'https://placehold.co/100x100?text=No+Img';
            }
            
            // Toggle Visual
            document.getElementById('placeholderView').classList.add('d-none');
            document.getElementById('selectedView').classList.remove('d-none');
            document.getElementById('visualSelector').classList.add('filled');
            
            bootstrap.Modal.getInstance(document.getElementById('modalPilihBarang')).hide();
        }

        function filterBarang() {
            let val = document.getElementById('modalSearch').value.toLowerCase();
            document.querySelectorAll('.item-col').forEach(el => {
                el.style.display = el.getAttribute('data-name').includes(val) ? '' : 'none';
            });
        }
    </script>
</body>
</html>