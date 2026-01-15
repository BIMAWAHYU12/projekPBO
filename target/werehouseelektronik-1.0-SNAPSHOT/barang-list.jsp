<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<% if (session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; } %>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Master Barang - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Oswald:wght@700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        .search-box { background: white; border-radius: 50px; padding: 5px 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); display: flex; align-items: center; transition: 0.3s; }
        .search-box:focus-within { box-shadow: 0 5px 15px rgba(183, 28, 28, 0.15); transform: translateY(-2px); }
        .search-box input { border: none; outline: none; width: 200px; }
        .table-card { background: white; border-radius: 16px; box-shadow: 0 10px 30px rgba(0,0,0,0.03); overflow: hidden; border: 1px solid rgba(0,0,0,0.02); }
        .table thead th { background: #f8fafc; font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1px; padding: 18px; color: #64748b; font-weight: 700; }
        .table tbody td { padding: 15px 18px; vertical-align: middle; border-bottom: 1px solid #f1f5f9; transition: 0.2s; }
        .table tbody tr:hover td { background-color: #fef2f2; }
        .thumb-img { width: 45px; height: 45px; object-fit: cover; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .btn-add { background: var(--primary); color: white; padding: 10px 24px; border-radius: 50px; font-weight: 600; text-decoration: none; transition: 0.3s; box-shadow: 0 4px 10px rgba(183, 28, 28, 0.3); }
        .btn-add:hover { background: #991b1b; transform: translateY(-3px); box-shadow: 0 8px 20px rgba(183, 28, 28, 0.4); color: white; }
    </style>
</head>
<body>

    <jsp:include page="components/sidebar.jsp">
        <jsp:param name="active" value="barang" />
    </jsp:include>

    <div class="main-content animate-fade-in">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold m-0" style="font-family:'Oswald'; color:#1e293b">MASTER BARANG</h2>
                <p class="text-muted small m-0">Kelola inventaris dan stok fisik.</p>
            </div>
            <div class="d-flex gap-3">
                <form action="barang" method="get" class="search-box">
                    <input type="text" name="q" placeholder="Cari barang..." value="${param.q}">
                    <button type="submit" class="btn btn-sm border-0"><i class="bi bi-search text-muted"></i></button>
                </form>
                <c:if test="${sessionScope.role == 'admin'}">
                    <a href="barang?action=new" class="btn-add"><i class="bi bi-plus-lg me-2"></i>BARU</a>
                </c:if>
            </div>
        </div>

        <div class="table-card">
            <table class="table mb-0">
                <thead>
                    <tr>
                        <th class="ps-4">PRODUK</th>
                        <th>KATEGORI</th>
                        <th>LOKASI</th>
                        <th>STOK</th>
                        <th class="text-end pe-4">AKSI</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="b" items="${listBarang}">
                        <tr>
                            <td class="ps-4">
                                <div class="d-flex align-items-center gap-3">
                                    <img src="uploads/${b.gambar != null ? b.gambar : 'default.png'}" class="thumb-img" onerror="this.src='https://placehold.co/100x100/eee/ccc?text=IMG'">
                                    <div>
                                        <div class="fw-bold text-dark" style="font-size: 0.95rem;">${b.nama}</div>
                                        <div class="small text-muted" style="font-size: 0.75rem;">ID: #${b.idBarang}</div>
                                    </div>
                                </div>
                            </td>
                            <td><span class="badge bg-light text-dark border">${b.namaKategori}</span></td>
                            <td><div class="d-flex align-items-center gap-1 text-secondary small fw-bold"><i class="bi bi-geo-alt-fill text-danger"></i>${b.lokasi}</div></td>
                            <td>
                                <span class="fw-bold fs-6 ${b.stok < 5 ? 'text-danger' : 'text-success'}">${b.stok}</span>
                                <small class="text-muted ms-1">Unit</small>
                            </td>
                            <td class="text-end pe-4">
                                <a href="label.jsp?id=${b.idBarang}&nama=${b.nama}&lokasi=${b.lokasi}" target="_blank" class="btn btn-sm btn-light text-primary"><i class="bi bi-qr-code"></i></a>
                                <c:if test="${sessionScope.role == 'admin'}">
                                    <a href="barang?action=edit&id=${b.idBarang}" class="btn btn-sm btn-light text-warning"><i class="bi bi-pencil-fill"></i></a>
                                    <a href="barang?action=delete&id=${b.idBarang}" class="btn btn-sm btn-light text-danger" onclick="return confirm('Hapus data ini?')"><i class="bi bi-trash-fill"></i></a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>