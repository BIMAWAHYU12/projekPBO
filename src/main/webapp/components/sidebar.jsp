<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Logika untuk mendeteksi menu aktif berdasarkan parameter "active"
    String activePage = request.getParameter("active");
    if (activePage == null)
        activePage = "";
%>

<style>
    /* GLOBAL STYLE UNTUK SIDEBAR & LAYOUT */
    :root {
        --primary: #b71c1c;
        --sidebar-bg: #111827;
        --sidebar-width: 260px;
        --bg-body: #f3f4f6;
    }

    /* Reset Dasar */
    body {
        font-family: 'Inter', sans-serif;
        background-color: var(--bg-body);
        margin: 0;
        padding-bottom: 50px;
    }

    /* Sidebar Container */
    .sidebar {
        width: var(--sidebar-width);
        height: 100vh;
        position: fixed;
        top: 0;
        left: 0;
        background: var(--sidebar-bg);
        color: white;
        padding: 25px;
        display: flex;
        flex-direction: column;
        z-index: 1000;
        box-shadow: 5px 0 15px rgba(0,0,0,0.05);
        transition: 0.3s;
    }

    /* Brand */
    .sidebar-brand {
        font-family: 'Oswald', sans-serif;
        font-size: 1.5rem;
        color: white;
        text-decoration: none;
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 40px;
        padding-bottom: 20px;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }

    /* Nav Items */
    .nav-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 14px 15px;
        color: #9ca3af;
        text-decoration: none;
        border-radius: 10px;
        margin-bottom: 8px;
        font-weight: 500;
        transition: all 0.3s ease;
    }
    .nav-item:hover {
        background: rgba(255,255,255,0.1);
        color: white;
        transform: translateX(5px);
    }

    /* Active State (Merah) */
    .nav-item.active {
        background: var(--primary);
        color: white;
        box-shadow: 0 4px 15px rgba(183, 28, 28, 0.4);
    }

    /* User Profile di Bawah */
    .user-profile {
        margin-top: auto;
        padding-top: 20px;
        border-top: 1px solid rgba(255,255,255,0.1);
        display: flex;
        align-items: center;
        gap: 12px;
    }

    /* Layout Content Utama */
    .main-content {
        margin-left: var(--sidebar-width);
        padding: 40px;
        width: calc(100% - var(--sidebar-width));
        min-height: 100vh;
    }

    /* Animasi Masuk */
    .animate-fade-in {
        animation: fadeIn 0.5s ease-out forwards;
        opacity: 0;
    }
    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(15px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Print Setting */
    @media print {
        .sidebar {
            display: none !important;
        }
        .main-content {
            margin-left: 0;
            width: 100%;
            padding: 0;
        }
    }
</style>

<div class="sidebar">
    <a href="dashboard" class="sidebar-brand">
        <i class="bi bi-box-seam-fill text-danger"></i> WEREHOUSE PRO
    </a>

    <a href="dashboard" class="nav-item <%= "dashboard".equals(activePage) ? "active" : ""%>">
        <i class="bi bi-grid-1x2-fill"></i> Dashboard
    </a>

    <a href="transaksi?action=form" class="nav-item <%= "transaksi".equals(activePage) ? "active" : ""%>">
        <i class="bi bi-arrow-left-right"></i> Transaksi
    </a>

    <a href="barang" class="nav-item <%= "barang".equals(activePage) ? "active" : ""%>">
        <i class="bi bi-box-fill"></i> Data Barang
    </a>

    <a href="transaksi?action=riwayat" class="nav-item <%= "laporan".equals(activePage) ? "active" : ""%>">
        <i class="bi bi-file-earmark-text-fill"></i> Laporan
    </a>

    <a href="skema-database.jsp" class="nav-item <%= "skema".equals(activePage) ? "active" : ""%>">
        <i class="bi bi-info-circle-fill"></i> Skema Database
    </a>

    <a href="tentang-kami.jsp" class="nav-item <%= "tentang".equals(activePage) ? "active" : ""%>">
        <i class="bi bi-info-circle-fill"></i> Tentang Kami
    </a>


    <div class="user-profile">
        <div class="rounded-circle bg-secondary d-flex align-items-center justify-content-center text-white fw-bold shadow-sm"
             style="width:40px; height:40px; font-size:0.9rem;">
            ${sessionScope.user.username != null ? sessionScope.user.username.substring(0,1).toUpperCase() : 'U'}
        </div>
        <div class="flex-grow-1" style="line-height: 1.2;">
            <div class="fw-bold text-white small">${sessionScope.user.username}</div>
            <div class="text-muted" style="font-size: 0.75rem;">
                ${sessionScope.role != null ? sessionScope.role.toUpperCase() : 'STAFF'}
            </div>
        </div>
        <a href="auth?action=logout" class="text-danger" title="Logout"><i class="bi bi-box-arrow-right fs-5"></i></a>
    </div>
</div>