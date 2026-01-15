<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Login - Werehouse Pro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&family=Oswald:wght@500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        /* --- THEME: INDUSTRIAL CORPORATE --- */
        :root {
            --primary: #b71c1c;       /* Merah Crimson */
            --primary-dark: #8e0000;
            --dark: #121212;          /* Hitam Pekat */
            --bg-body: #f4f6f8;       /* Abu Putih */
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-body);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-card {
            background: #ffffff;
            padding: 40px;
            border-radius: 8px;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border-top: 5px solid var(--primary); /* Aksen Merah di Atas */
        }

        /* LOGO BRANDING */
        .brand-icon {
            font-size: 3rem;
            color: var(--primary);
            margin-bottom: 10px;
            display: inline-block;
        }
        .brand-text {
            font-family: 'Oswald', sans-serif;
            font-weight: 700;
            font-size: 1.8rem;
            color: var(--dark);
            letter-spacing: 1px;
            margin-bottom: 5px;
            text-transform: uppercase;
        }
        .login-subtitle {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 30px;
        }

        /* FORM INPUTS */
        .form-label {
            font-weight: 600;
            font-size: 0.85rem;
            color: #444;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .form-control {
            background: #fdfdfd;
            border: 1px solid #ced4da;
            padding: 12px;
            border-radius: 6px;
            transition: 0.2s;
        }
        .form-control:focus {
            background: #fff;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(183, 28, 28, 0.1);
        }

        /* BUTTON */
        .btn-login {
            background-color: var(--primary);
            color: #fff;
            font-family: 'Oswald', sans-serif;
            font-weight: 600;
            letter-spacing: 1px;
            padding: 12px;
            border: none;
            width: 100%;
            border-radius: 6px;
            margin-top: 20px;
            transition: 0.3s;
            text-transform: uppercase;
        }
        .btn-login:hover {
            background-color: var(--primary-dark);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(183, 28, 28, 0.2);
        }

        /* ALERT */
        .alert-danger {
            background-color: #fef2f2;
            border-color: #fee2e2;
            color: #991b1b;
            font-size: 0.9rem;
            border-radius: 6px;
        }
    </style>
</head>
<body>

    <div class="login-card">
        
        <div class="text-center">
            <i class="bi bi-box-seam-fill brand-icon"></i>
            <h1 class="brand-text">WEREHOUSE PRO</h1>
            <p class="login-subtitle">Masuk untuk mengelola sistem gudang</p>
        </div>
        
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger text-center py-2">
                <i class="bi bi-exclamation-circle-fill me-2"></i>Username atau Password Salah!
            </div>
        <% } %>

        <form action="auth" method="post">
            <input type="hidden" name="action" value="login">
            
            <div class="mb-3">
                <label class="form-label">Username</label>
                <div class="input-group">
                    <span class="input-group-text bg-white border-end-0"><i class="bi bi-person text-muted"></i></span>
                    <input type="text" name="username" class="form-control border-start-0" placeholder="Masukkan username" required autofocus>
                </div>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-white border-end-0"><i class="bi bi-lock text-muted"></i></span>
                    <input type="password" name="password" class="form-control border-start-0" placeholder="•••••••" required>
                </div>
            </div>
            
            <button type="submit" class="btn btn-login">
                MASUK SEKARANG <i class="bi bi-arrow-right ms-2"></i>
            </button>
        </form>

        <div class="text-center mt-4 border-top pt-3">
            <small class="text-muted" style="font-size: 0.75rem;">
                &copy; 2025 PT. Logistik Maju Jaya. All Rights Reserved.
            </small>
        </div>
    </div>

</body>
</html>