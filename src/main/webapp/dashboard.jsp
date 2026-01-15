<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %> <%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.util.Locale" %>

<%
    // 1. Cek Login
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 2. Format Tanggal
    LocalDate today = LocalDate.now();
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("EEEE, dd MMMM yyyy", new Locale("id", "ID"));
    String formattedDate = today.format(formatter);
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Dashboard - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=Oswald:wght@500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        /* Menggunakan variabel dari sidebar.jsp, kita tambahkan style khusus dashboard */
        
        /* 1. GLASSMORPHISM NAVBAR (Header Atas) */
        .glass-header {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            padding: 15px 40px;
            position: sticky; top: 0; z-index: 900;
            display: flex; justify-content: space-between; align-items: center;
        }

        /* 2. HERO SECTION */
        .hero-card {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            border-radius: 20px;
            padding: 40px;
            color: white;
            position: relative; overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin-bottom: 30px;
        }
        .hero-pattern {
            position: absolute; top: 0; right: 0; bottom: 0; width: 60%;
            background-image: radial-gradient(circle at 80% 20%, rgba(183, 28, 28, 0.3) 0%, transparent 60%);
        }

        /* 3. PREMIUM STAT CARDS */
        .stat-card {
            background: white; border-radius: 16px; padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.03);
            border: 1px solid rgba(0,0,0,0.02);
            transition: 0.3s; position: relative; overflow: hidden;
            height: 100%;
        }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 15px 30px rgba(0,0,0,0.08); }
        
        .stat-value {
            font-family: 'Oswald', sans-serif; font-size: 2.8rem; font-weight: 700;
            color: #1e293b; line-height: 1; margin: 10px 0;
            background: -webkit-linear-gradient(45deg, #1e293b, #475569);
            -webkit-background-clip: text;
        }
        .stat-icon-bg {
            position: absolute; right: -10px; bottom: -15px; font-size: 6rem;
            opacity: 0.05; transform: rotate(-10deg); transition: 0.3s;
        }
        .stat-card:hover .stat-icon-bg { transform: rotate(0deg) scale(1.1); opacity: 0.1; }

        /* Pulse Animation untuk Stok Tipis */
        .pulse-dot {
            width: 10px; height: 10px; background: #dc3545; border-radius: 50%;
            box-shadow: 0 0 0 rgba(220, 53, 69, 0.4);
            animation: pulse 2s infinite; display: inline-block; margin-right: 8px;
        }
        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(220, 53, 69, 0.4); }
            70% { box-shadow: 0 0 0 10px rgba(220, 53, 69, 0); }
            100% { box-shadow: 0 0 0 0 rgba(220, 53, 69, 0); }
        }

        /* 4. CHARTS & INVENTORY */
        .chart-card {
            background: white; border-radius: 20px; padding: 30px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.03); height: 100%;
        }
        
        .inventory-item {
            background: white; border-radius: 16px; overflow: hidden;
            transition: 0.3s; border: 1px solid transparent;
            box-shadow: 0 5px 15px rgba(0,0,0,0.03);
        }
        .inventory-item:hover {
            transform: translateY(-5px); box-shadow: 0 15px 30px rgba(0,0,0,0.08);
            border-color: var(--primary);
        }
        .item-img-box {
            height: 180px; background: #f8fafc; position: relative;
            display: flex; align-items: center; justify-content: center;
        }
        .item-img { max-height: 80%; max-width: 80%; mix-blend-mode: multiply; }
        
        .badge-stock {
            position: absolute; top: 10px; right: 10px;
            padding: 5px 12px; border-radius: 30px; font-size: 0.7rem; font-weight: 700;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        /* Animation Entry */
        .reveal { opacity: 0; transform: translateY(30px); animation: revealAnim 0.8s cubic-bezier(0.2, 0.8, 0.2, 1) forwards; }
        .delay-1 { animation-delay: 0.1s; }
        .delay-2 { animation-delay: 0.2s; }
        .delay-3 { animation-delay: 0.3s; }
        @keyframes revealAnim { to { opacity: 1; transform: translateY(0); } }

    </style>
</head>
<body>

    <jsp:include page="components/sidebar.jsp">
        <jsp:param name="active" value="dashboard" />
    </jsp:include>

    <div class="main-content">
        
        <div class="glass-header mb-4">
            <div class="d-flex align-items-center gap-3">
                <i class="bi bi-calendar-event text-danger"></i>
                <span class="fw-bold text-secondary text-uppercase" style="font-size: 0.85rem;"><%= formattedDate %></span>
            </div>
            <div class="d-flex align-items-center gap-3">
                <div class="position-relative">
                    <i class="bi bi-bell-fill fs-5 text-secondary"></i>
                    <span class="position-absolute top-0 start-100 translate-middle p-1 bg-danger border border-light rounded-circle"></span>
                </div>
            </div>
        </div>

        <c:if test="${empty searchKeyword}">
            <div class="hero-card reveal">
                <div class="hero-pattern"></div>
                <div class="position-relative z-2">
                    <h1 class="display-6 fw-bold font-heading mb-2">Selamat Datang, ${sessionScope.user.username}!</h1>
                    <p class="opacity-75 fs-5 mb-0">Sistem manajemen gudang siap digunakan. Cek notifikasi stok di bawah.</p>
                </div>
            </div>

            <div class="row g-4 mb-5">
                <div class="col-md-6 col-xl-3 reveal delay-1">
                    <div class="stat-card">
                        <div class="text-uppercase text-muted small fw-bold ls-1">Total SKU</div>
                        <div class="stat-value counter" data-target="${totalJenis}">0</div>
                        <div class="text-success small fw-bold"><i class="bi bi-check-lg"></i> Item Terdaftar</div>
                        <i class="bi bi-upc-scan stat-icon-bg text-primary"></i>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3 reveal delay-1">
                    <div class="stat-card">
                        <div class="text-uppercase text-muted small fw-bold ls-1">Stok Fisik</div>
                        <div class="stat-value counter" data-target="${totalStok}">0</div>
                        <div class="text-primary small fw-bold"><i class="bi bi-box-seam"></i> Unit Ready</div>
                        <i class="bi bi-boxes stat-icon-bg text-info"></i>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3 reveal delay-2">
                    <div class="stat-card" style="border-bottom: 4px solid #dc3545;">
                        <div class="d-flex justify-content-between">
                            <div class="text-uppercase text-danger small fw-bold ls-1">Perlu Restock</div>
                            <c:if test="${stokTipis > 0}"><div class="pulse-dot"></div></c:if>
                        </div>
                        <div class="stat-value text-danger counter" data-target="${stokTipis}">0</div>
                        <div class="text-danger small fw-bold">Stok Menipis (< 5)</div>
                        <i class="bi bi-exclamation-triangle stat-icon-bg text-danger"></i>
                    </div>
                </div>
                <div class="col-md-6 col-xl-3 reveal delay-2">
                    <div class="stat-card">
                        <div class="text-uppercase text-muted small fw-bold ls-1">Valuasi Aset</div>
                        <div class="stat-value text-secondary">IDR <span class="counter" data-target="85">0</span>jt</div>
                        <div class="text-muted small fw-bold">Estimasi Nilai</div>
                        <i class="bi bi-currency-dollar stat-icon-bg text-success"></i>
                    </div>
                </div>
            </div>

            <div class="row g-4 mb-5 reveal delay-3">
                <div class="col-lg-8">
                    <div class="chart-card">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h5 class="fw-bold m-0"><i class="bi bi-bar-chart-fill text-danger me-2"></i>ANALITIK STOK (TOP 5)</h5>
                        </div>
                        <div style="height: 300px;">
                            <canvas id="barChart"></canvas>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="chart-card d-flex flex-column align-items-center justify-content-center">
                        <h5 class="fw-bold mb-4 align-self-start">
                            <i class="bi bi-activity text-danger me-2"></i>KESEHATAN STOK
                        </h5>
                        
                        <div style="height: 220px; width: 220px; position: relative;">
                            <canvas id="donutChart"></canvas>
                            <div class="position-absolute top-50 start-50 translate-middle text-center">
                                <c:set var="totalAman" value="${totalJenis - stokTipis}" />
                                <c:set var="rawPersen" value="${totalJenis > 0 ? (totalAman / totalJenis) * 100 : 0}" />
                                
                                <fmt:formatNumber var="persenBulat" value="${rawPersen}" maxFractionDigits="0" />
                                
                                <h2 class="fw-bold m-0 text-success counter" data-target="${persenBulat}">0</h2>
                                <small class="text-muted fw-bold small">% Aman</small>
                            </div>
                        </div>

                        <div class="mt-4 w-100 px-2">
                            <div class="d-flex justify-content-between align-items-center mb-3 p-2 rounded bg-light border">
                                <div class="d-flex align-items-center gap-2">
                                    <i class="bi bi-circle-fill text-success" style="font-size: 0.6rem;"></i>
                                    <span class="text-muted small fw-bold">AMAN (>5 Unit)</span>
                                </div>
                                <span class="fw-bold text-success">${totalJenis - stokTipis} SKU</span>
                            </div>
                            
                            <div class="d-flex justify-content-between align-items-center p-2 rounded bg-danger-subtle border border-danger-subtle">
                                <div class="d-flex align-items-center gap-2">
                                    <div class="pulse-dot mb-0 me-0" style="width: 8px; height: 8px;"></div>
                                    <span class="text-danger small fw-bold">KRITIS (<5 Unit)</span>
                                </div>
                                <span class="fw-bold text-danger">${stokTipis} SKU</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>

        <div id="inventory" class="mb-5 reveal delay-3">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-end mb-4 border-bottom pb-3 gap-3">
                <h4 class="fw-bold m-0 font-monospace text-uppercase" style="color:#1e293b">
                    <i class="bi bi-grid-fill text-danger me-2"></i>KATALOG LIVE
                </h4>
                <form action="dashboard#inventory" method="get" class="d-flex gap-2">
                    <input type="text" name="q" class="form-control rounded-pill px-4" placeholder="Cari barang..." value="${searchKeyword}" style="width: 250px;">
                    <button class="btn btn-dark rounded-circle"><i class="bi bi-search"></i></button>
                    <c:if test="${not empty searchKeyword}">
                        <a href="dashboard" class="btn btn-outline-danger rounded-circle"><i class="bi bi-x-lg"></i></a>
                    </c:if>
                </form>
            </div>

            <div class="row g-3">
                <c:if test="${empty previewBarang}">
                    <div class="col-12 text-center py-5">
                        <h3 class="text-muted opacity-25 fw-bold">DATA TIDAK DITEMUKAN</h3>
                    </div>
                </c:if>

                <c:forEach var="b" items="${previewBarang}">
                    <div class="col-6 col-md-4 col-lg-3 col-xl-2">
                        <a href="barang" class="text-decoration-none">
                            <div class="inventory-item h-100">
                                <div class="item-img-box">
                                    <span class="badge-stock ${b.stok < 5 ? 'bg-danger text-white' : 'bg-white text-dark'}">
                                        ${b.stok} Unit
                                    </span>
                                    <img src="uploads/${b.gambar != null ? b.gambar : 'default.png'}" 
                                         class="item-img" onerror="this.src='https://placehold.co/200x200/f1f5f9/94a3b8?text=IMG'">
                                </div>
                                <div class="p-3">
                                    <div class="text-uppercase text-muted small fw-bold" style="font-size:0.65rem;">${b.namaKategori}</div>
                                    <h6 class="fw-bold text-dark text-truncate mb-2" title="${b.nama}">${b.nama}</h6>
                                    
                                    <div class="progress" style="height: 4px;">
                                        <c:set var="pct" value="${(b.stok / 20.0) * 100}" />
                                        <div class="progress-bar ${b.stok < 5 ? 'bg-danger' : 'bg-success'}" 
                                             style="width: ${b.stok < 5 ? pct : 100}%"></div>
                                    </div>
                                </div>
                            </div>
                        </a>
                    </div>
                </c:forEach>
            </div>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // 1. ANIMASI ANGKA (COUNTER UP)
        const counters = document.querySelectorAll('.counter');
        const animateCounters = () => {
            counters.forEach(counter => {
                const updateCount = () => {
                    const target = +counter.getAttribute('data-target');
                    const count = +counter.innerText;
                    const inc = target / 50; 
                    if (count < target) {
                        counter.innerText = Math.ceil(count + inc);
                        setTimeout(updateCount, 20);
                    } else {
                        counter.innerText = target;
                    }
                };
                updateCount();
            });
        };
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if(entry.isIntersecting) { animateCounters(); observer.disconnect(); }
            });
        });
        if(document.querySelector('.counter')) observer.observe(document.querySelector('.counter'));

        // 2. CHART CONFIGURATION
        <c:if test="${empty searchKeyword}">
            // A. BAR CHART (KIRI)
            const ctxBar = document.getElementById('barChart').getContext('2d');
            const gradBar = ctxBar.createLinearGradient(0, 0, 0, 400);
            gradBar.addColorStop(0, '#b71c1c');
            gradBar.addColorStop(1, '#ef4444');

            new Chart(ctxBar, {
                type: 'bar',
                data: {
                    labels: [${chartLabels}],
                    datasets: [{
                        label: 'Stok Unit',
                        data: [${chartData}],
                        backgroundColor: gradBar,
                        borderRadius: 8,
                        barPercentage: 0.6
                    }]
                },
                options: {
                    responsive: true, maintainAspectRatio: false,
                    plugins: { legend: { display: false } },
                    scales: {
                        y: { beginAtZero: true, grid: { borderDash: [5, 5] } },
                        x: { grid: { display: false } }
                    }
                }
            });

            // B. DONUT CHART (KANAN - KESEHATAN STOK)
            const ctxDonut = document.getElementById('donutChart').getContext('2d');
            
            // Hitung data dinamis (Javascript)
            const totalItem = ${totalJenis};
            const itemKritis = ${stokTipis};
            const itemAman = totalItem - itemKritis;

            new Chart(ctxDonut, {
                type: 'doughnut',
                data: {
                    labels: ['Stok Aman', 'Perlu Restock'],
                    datasets: [{
                        data: [itemAman, itemKritis], // Data Dinamis
                        backgroundColor: ['#198754', '#dc3545'], // Hijau & Merah
                        borderWidth: 0,
                        cutout: '75%'
                    }]
                },
                options: { 
                    responsive: true, 
                    maintainAspectRatio: false, 
                    plugins: { legend: { display: false } },
                    animation: { animateScale: true, animateRotate: true }
                }
            });
        </c:if>

        // 3. AUTO SCROLL
        if(window.location.hash === "#inventory") {
            setTimeout(() => document.getElementById("inventory").scrollIntoView({behavior: "smooth"}), 500);
        }
    </script>
</body>
</html>