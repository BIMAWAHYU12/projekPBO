<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<%-- 1. CEK SESSION (Keamanan) --%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <title>Tentang Kami - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Oswald:wght@500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        /* VARIABEL GLOBAL (Harus sama dengan sidebar) */
        :root { 
            --primary: #b71c1c; 
            --sidebar-width: 260px; 
            --bg-body: #f3f4f6; 
        }
        
        body { 
            font-family: 'Inter', sans-serif; 
            background-color: var(--bg-body); 
            margin: 0; 
            padding-bottom: 50px;
        }
        
        /* Layout Content (Memberi jarak untuk Sidebar) */
        .main-content { 
            margin-left: var(--sidebar-width); 
            padding: 40px; 
            width: calc(100% - var(--sidebar-width)); 
            min-height: 100vh;
        }

        /* Animasi Masuk */
        .animate-fade-in { animation: fadeIn 0.6s ease-out forwards; opacity: 0; }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }

        /* --- 1. COMPANY PROFILE CARD --- */
        .company-card {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            border-radius: 20px; 
            padding: 50px; 
            color: white;
            position: relative; 
            overflow: hidden; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin-bottom: 50px;
        }
        /* Hiasan Background Pattern */
        .bg-pattern {
            position: absolute; top: -50px; right: -50px; 
            width: 400px; height: 400px;
            background: radial-gradient(circle, rgba(183, 28, 28, 0.3) 0%, transparent 70%);
            border-radius: 50%;
        }

        /* --- 2. TEAM MEMBER CARDS --- */
        .team-card {
            background: white; 
            border-radius: 16px; 
            padding: 30px 20px;
            text-align: center; 
            border: 1px solid rgba(0,0,0,0.05);
            box-shadow: 0 5px 15px rgba(0,0,0,0.03); 
            transition: 0.3s;
            height: 100%; 
            position: relative; 
            overflow: hidden;
        }
        .team-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(183, 28, 28, 0.1);
            border-color: rgba(183, 28, 28, 0.3);
        }
        /* Garis Merah di Atas saat Hover */
        .team-card::before {
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 4px;
            background: var(--primary); transform: scaleX(0); transition: 0.3s;
        }
        .team-card:hover::before { transform: scaleX(1); }

        /* Foto Profil Bulat */
        .profile-img {
            width: 110px; height: 110px; 
            border-radius: 50%; object-fit: cover;
            border: 4px solid #f8fafc; 
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 20px; 
            transition: 0.3s;
        }
        .team-card:hover .profile-img { 
            transform: scale(1.1); 
            border-color: var(--primary); 
        }

        /* Badge Role */
        .role-badge {
            background: #f1f5f9; color: #475569; 
            padding: 5px 15px; border-radius: 50px; 
            font-size: 0.7rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 1px; 
            display: inline-block; margin-bottom: 12px;
        }

        /* Responsif untuk Print */
        @media print {
            .sidebar { display: none !important; }
            .main-content { margin-left: 0; width: 100%; padding: 0; }
        }
    </style>
</head>
<body>

    <jsp:include page="components/sidebar.jsp">
        <jsp:param name="active" value="tentang" />
    </jsp:include>

    <div class="main-content animate-fade-in">
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold m-0" style="font-family:'Oswald'; color:#1e293b">TENTANG KAMI</h2>
                <p class="text-muted small m-0">Profil perusahaan dan tim pengembang sistem.</p>
            </div>
        </div>

        <div class="company-card text-center text-md-start">
            <div class="bg-pattern"></div> <div class="row align-items-center position-relative z-2">
                <div class="col-md-8">
                    <h1 class="display-5 fw-bold font-monospace mb-3">
                        <i class="bi bi-box-seam-fill text-danger me-2"></i>WEREHOUSE PRO
                    </h1>
                    <p class="lead opacity-75 mb-4" style="line-height: 1.8;">
                        Sistem manajemen inventaris berbasis web yang dirancang khusus untuk 
                        efisiensi gudang elektronik. Kami menghadirkan solusi pelacakan stok real-time, 
                        mutasi barang yang akurat, dan pelaporan otomatis untuk mendukung keputusan bisnis Anda.
                    </p>
                    
                    <div class="d-flex gap-5 justify-content-center justify-content-md-start mt-4">
                        <div>
                            <h2 class="fw-bold m-0 text-warning" style="font-family:'Oswald'">2025</h2>
                            <small class="opacity-75 text-uppercase ls-1">Versi Sistem</small>
                        </div>
                        <div class="border-start border-secondary opacity-50"></div>
                        <div>
                            <h2 class="fw-bold m-0 text-warning" style="font-family:'Oswald'">v1.0</h2>
                            <small class="opacity-75 text-uppercase ls-1">Enterprise Edition</small>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4 text-center mt-5 mt-md-0">
                    <i class="bi bi-buildings-fill" style="font-size: 10rem; opacity: 0.1; color: white;"></i>
                </div>
            </div>
        </div>

        <div class="text-center mb-5">
            <h4 class="fw-bold mb-2" style="font-family:'Oswald'; letter-spacing:2px; color:#1e293b">TIM PENGEMBANG</h4>
            <div style="height: 4px; width: 60px; background: var(--primary); margin: 0 auto; border-radius: 2px;"></div>
        </div>
        
        <div class="row g-4 justify-content-center">
            
            <div class="col-md-6 col-lg-4 col-xl-2">
                <div class="team-card">
                    <img src="https://ui-avatars.com/api/?name=Bima+&background=b71c1c&color=fff&size=150&font-size=0.4" class="profile-img" alt="Bima">
                    <h6 class="fw-bold text-dark mb-1">BIMA.</h6>
                    <span class="role-badge">Project Manager</span>
                    <p class="small text-muted mb-0">Memimpin arsitektur sistem dan manajemen proyek.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 col-xl-2">
                <div class="team-card">
                    <img src="https://ui-avatars.com/api/?name=Varrel+M&background=0f172a&color=fff&size=150&font-size=0.4" class="profile-img" alt="Rizky">
                    <h6 class="fw-bold text-dark mb-1">Muhamad Varrel Mahardika.</h6>
                    <span class="role-badge">Backend Dev</span>
                    <p class="small text-muted mb-0">Mengembangkan logika Java Servlet &amp; keamanan data.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 col-xl-2">
                <div class="team-card">
                    <img src="https://ui-avatars.com/api/?name=Angel+M&background=0f172a&color=fff&size=150&font-size=0.4" class="profile-img" alt="Siti">
                    <h6 class="fw-bold text-dark mb-1">Angeliq Mexgaputriprameswari.</h6>
                    <span class="role-badge">Frontend Dev</span>
                    <p class="small text-muted mb-0">Merancang antarmuka JSP yang responsif &amp; modern.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 col-xl-2">
                <div class="team-card">
                    <img src="https://ui-avatars.com/api/?name=Reza+A&background=0f172a&color=fff&size=150&font-size=0.4" class="profile-img" alt="Andi">
                    <h6 class="fw-bold text-dark mb-1">Reza Alfha Bani Pratama .</h6>
                    <span class="role-badge">Database Admin</span>
                    <p class="small text-muted mb-0">Optimasi struktur tabel PostgreSQL dan query data.</p>
                </div>
            </div>

            <div class="col-md-6 col-lg-4 col-xl-2">
                <div class="team-card">
                    <img src="https://ui-avatars.com/api/?name=Fathia+R&background=0f172a&color=fff&size=150&font-size=0.4" class="profile-img" alt="Dewi">
                    <h6 class="fw-bold text-dark mb-1">Fathia Ramadhani Al-Ghifari.</h6>
                    <span class="role-badge">UI/UX Designer</span>
                    <p class="small text-muted mb-0">Memastikan pengalaman pengguna yang nyaman.</p>
                </div>
            </div>

        </div>

        <div class="text-center mt-5 pt-4 border-top">
            <small class="text-muted opacity-75">
                &copy; 2025 Werehouse Pro System. Dibuat oleh Kelompok 17.
            </small>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>