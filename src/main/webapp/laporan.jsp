<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<% if (session.getAttribute("user") == null) { response.sendRedirect("login.jsp"); return; } %>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Laporan - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Oswald:wght@700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        .filter-card { background: white; border-radius: 16px; padding: 25px; box-shadow: 0 5px 20px rgba(0,0,0,0.03); margin-bottom: 25px; }
        .table-card { background: white; border-radius: 16px; box-shadow: 0 10px 30px rgba(0,0,0,0.03); overflow: hidden; border: 1px solid rgba(0,0,0,0.02); }
        .badge-status { padding: 6px 12px; border-radius: 50px; font-size: 0.75rem; font-weight: 700; letter-spacing: 0.5px; }
        .badge-in { background: #dcfce7; color: #15803d; }
        .badge-out { background: #fee2e2; color: #b91c1c; }
        @media print { .no-print { display: none !important; } .main-content { margin: 0; padding: 0; width: 100%; } .filter-card, .table-card { box-shadow: none; border: none; } }
    </style>
</head>
<body>

    <jsp:include page="components/sidebar.jsp">
        <jsp:param name="active" value="laporan" />
    </jsp:include>

    <div class="main-content animate-fade-in">
        <div class="d-flex justify-content-between align-items-end mb-4 no-print">
            <div>
                <h6 class="text-uppercase text-muted fw-bold small mb-1">LOG AKTIVITAS</h6>
                <h2 class="fw-bold m-0" style="font-family:'Oswald'; color:#1e293b">RIWAYAT MUTASI</h2>
            </div>
            <button onclick="window.print()" class="btn btn-dark rounded-pill px-4 shadow-sm fw-bold"><i class="bi bi-printer-fill me-2"></i>CETAK PDF</button>
        </div>

        <div class="filter-card no-print">
            <form action="transaksi" method="get" class="row g-3 align-items-end">
                <input type="hidden" name="action" value="riwayat">
                <div class="col-md-4">
                    <label class="small fw-bold text-muted mb-1">DARI TANGGAL</label>
                    <input type="date" name="start" class="form-control" value="${filterStart}" required>
                </div>
                <div class="col-md-4">
                    <label class="small fw-bold text-muted mb-1">SAMPAI TANGGAL</label>
                    <input type="date" name="end" class="form-control" value="${filterEnd}" required>
                </div>
                <div class="col-md-4">
                    <button type="submit" class="btn btn-primary w-100 fw-bold shadow-sm" style="background-color: var(--primary); border:none;">
                        <i class="bi bi-funnel-fill me-2"></i>FILTER DATA
                    </button>
                </div>
            </form>
        </div>

        <div class="table-card p-0">
            <table class="table mb-0">
                <thead class="bg-light">
                    <tr>
                        <th class="ps-4 py-3 text-secondary">TANGGAL</th>
                        <th class="text-secondary">BARANG</th>
                        <th class="text-center text-secondary">TIPE</th>
                        <th class="text-center text-secondary">JUMLAH</th>
                        <th class="text-secondary">KETERANGAN</th>
                    </tr>
                </thead>
                <tbody>
                    <c:if test="${empty listRiwayat}">
                        <tr><td colspan="5" class="text-center py-5 text-muted fst-italic">Belum ada data transaksi pada periode ini.</td></tr>
                    </c:if>
                    <c:forEach var="t" items="${listRiwayat}">
                        <tr style="border-bottom: 1px solid #f1f5f9;">
                            <td class="ps-4 fw-bold text-dark">${t.tanggal}</td>
                            <td class="fw-bold" style="color:#475569">${t.namaBarang}</td>
                            <td class="text-center"><span class="badge-status ${t.tipe == 'IN' ? 'badge-in' : 'badge-out'}">${t.tipe}</span></td>
                            <td class="text-center fw-bold fs-6">${t.tipe == 'IN' ? '+' : '-'}${t.jumlah}</td>
                            <td class="text-muted small">"${t.keterangan}"</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>