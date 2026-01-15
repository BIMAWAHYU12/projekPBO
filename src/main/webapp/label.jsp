<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.net.URLEncoder" %>

<%-- 1. Cek Session --%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<%
    // 2. Ambil Data
    String id = request.getParameter("id");
    String nama = request.getParameter("nama");
    String lokasi = request.getParameter("lokasi");
    
    // -----------------------------------------------------------
    // KONFIGURASI LINK (Sesuaikan IP Laptop Anda)
    // -----------------------------------------------------------
    String myIP = "192.168.1.10"; 
    String myPort = "8080";
    String appName = request.getContextPath(); 

    // Link saat discan
    String linkUrl = "http://" + myIP + ":" + myPort + appName + "/transaksi?action=form&scanId=" + id;
    
    // Generate QR
    String qrImageUrl = "https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=" + URLEncoder.encode(linkUrl, "UTF-8");
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Label Aset - <%= nama %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Oswald:wght@700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <style>
        /* --- THEME: INDUSTRIAL LABEL --- */
        :root {
            --primary: #b71c1c;
            --dark: #121212;
        }

        body { 
            background: #f0f2f5; 
            display: flex; flex-direction: column; justify-content: center; align-items: center; 
            min-height: 100vh; margin: 0; font-family: 'Inter', sans-serif;
        }
        
        /* CARD STIKER */
        .label-card {
            background: white;
            width: 350px;
            border: 2px solid var(--dark);
            border-top: 12px solid var(--primary); /* Ciri Khas Industrial */
            border-radius: 8px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            position: relative;
        }

        /* Header Label */
        .label-brand {
            font-family: 'Oswald', sans-serif;
            font-size: 1rem; color: #555; letter-spacing: 2px;
            text-transform: uppercase; margin-bottom: 5px;
            display: flex; align-items: center; justify-content: center; gap: 8px;
        }

        /* Info Utama */
        .item-title { 
            font-family: 'Oswald', sans-serif; font-size: 1.6rem; 
            font-weight: 700; line-height: 1.2; color: var(--dark);
            text-transform: uppercase; margin: 10px 0;
            border-bottom: 2px solid #eee; padding-bottom: 10px;
        }
        
        .item-id { 
            font-family: 'Inter', monospace; font-weight: 600; 
            background: #eee; padding: 2px 8px; border-radius: 4px; font-size: 0.9rem;
        }

        /* QR Area */
        .qr-box {
            margin: 15px auto;
            padding: 10px;
            border: 2px dashed #ccc;
            border-radius: 8px;
            display: inline-block;
        }
        .qr-img { width: 140px; height: 140px; mix-blend-mode: multiply; }

        /* Lokasi */
        .loc-badge {
            background: var(--dark); color: white;
            padding: 6px 15px; border-radius: 50px;
            font-family: 'Oswald', sans-serif; font-size: 1.1rem; letter-spacing: 1px;
        }

        /* Buttons */
        .btn-print {
            background: var(--dark); color: white; border: none;
            padding: 12px 30px; border-radius: 50px; font-weight: 600;
            font-family: 'Oswald'; letter-spacing: 1px; transition: 0.2s;
        }
        .btn-print:hover { background: black; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(0,0,0,0.2); }

        /* PRINT CONFIG */
        @media print {
            body { background: white; -webkit-print-color-adjust: exact; }
            .no-print { display: none !important; }
            .label-card { 
                box-shadow: none; margin: 0; position: absolute; top: 0; left: 0;
                border: 2px solid black; border-top: 12px solid #b71c1c !important; /* Force Color */
            }
        }
    </style>
</head>
<body>

    <div class="label-card">
        <div class="label-brand">
            <i class="bi bi-box-seam-fill text-danger"></i> WEREHOUSE PRO ASSET
        </div>
        
        <div class="item-title"><%= nama %></div>
        
        <div class="d-flex justify-content-center gap-2 mb-2">
            <span class="item-id">ID: #<%= id %></span>
        </div>
        
        <div class="qr-box">
            <img src="<%= qrImageUrl %>" class="qr-img" alt="QR Code">
        </div>
        
        <div class="mt-2">
            <div style="font-size:0.7rem; text-transform:uppercase; color:#888; margin-bottom:5px;">LOKASI PENYIMPANAN</div>
            <span class="loc-badge"><%= lokasi %></span>
        </div>
        
        <div style="font-size: 0.65rem; color: #999; margin-top: 20px;">
            Scan untuk update mutasi stok (In/Out)
        </div>
    </div>

    <div class="mt-5 d-flex gap-3 no-print">
        <a href="barang" class="btn btn-outline-secondary px-4 rounded-pill fw-bold">Kembali</a>
        <button onclick="window.print()" class="btn-print">
            <i class="bi bi-printer-fill me-2"></i>CETAK LABEL
        </button>
    </div>

</body>
</html>