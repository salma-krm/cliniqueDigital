
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Ajouter Personnel</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        /* --- Reset & Dashboard CSS --- */
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Inter', 'Segoe UI', sans-serif; }
        body { background:#f8f9fc; color:#1e293b; display:flex; height:100vh; overflow:hidden; }
        .dashboard-container { display:flex; width:100%; height:100vh; }
        .sidebar { width:280px; background:linear-gradient(180deg,#2c3e50 0%,#34495e 100%); color:white; padding:2rem 1rem; flex-shrink:0; box-shadow:4px 0 20px rgba(0,0,0,0.1); }
        .sidebar-brand { display:flex; align-items:center; justify-content:center; font-size:1.6rem; font-weight:800; color:white; text-decoration:none; margin-bottom:2.5rem; }
        .sidebar-brand span { color:#00bfa6; margin-left:0.3rem; }
        .nav-link { display:flex; align-items:center; padding:0.9rem 1.2rem; color:rgba(255,255,255,0.9); text-decoration:none; border-radius:12px; margin-bottom:0.6rem; transition:all 0.3s ease; font-weight:500; }
        .nav-link:hover { background:rgba(255,255,255,0.15); transform:translateX(4px); }
        .nav-link.active { background:rgba(255,255,255,0.2); box-shadow:0 4px 12px rgba(0,0,0,0.1); }
        .sidebar-toggle { position:fixed; top:1.5rem; left:1.5rem; background:#00bfa6; border:none; color:white; border-radius:12px; padding:0.8rem 1.1rem; cursor:pointer; z-index:1100; box-shadow:0 4px 12px rgba(0,191,166,0.3); transition:all 0.3s; }
        .sidebar-toggle:hover { background:#009e8b; transform:scale(1.05); }
        .main-content { flex:1; width:100%; height:100vh; margin-left:0; padding:2.5rem; overflow-y:auto; background:#fff; display:flex; flex-direction:column; }
        .page-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:2.5rem; padding-bottom:1.5rem; border-bottom:3px solid #ecf0f1; }
        .page-title { font-size:2rem; font-weight:800; color:#2c3e50; display:flex; align-items:center; gap:0.5rem; }

        /* Form Card */
        .form-card { background:#fff; border-radius:20px; padding:2.5rem; box-shadow:0 8px 24px rgba(0,0,0,0.08); max-width:700px; margin:0 auto; width:100%; }
        .form-card h2 { font-size:1.5rem; font-weight:700; color:#2c3e50; margin-bottom:2rem; display:flex; align-items:center; gap:0.5rem; }

        .form-group { margin-bottom:1.5rem; }
        .form-group label { display:block; margin-bottom:0.6rem; font-weight:600; color:#475569; font-size:0.95rem; }
        .form-group label span.required { color:#e74c3c; margin-left:0.2rem; }
        .form-group input, .form-group textarea, .form-group select { width:100%; padding:0.9rem 1.2rem; border:2px solid #e2e8f0; border-radius:12px; font-size:1rem; transition:all 0.3s; background:#fff; }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus { outline:none; border-color:#00bfa6; box-shadow:0 0 0 4px rgba(0,191,166,0.1); }
        .form-group textarea { resize:vertical; min-height:100px; font-family:inherit; }

        .form-row { display:grid; grid-template-columns:1fr 1fr; gap:1.5rem; }

        .checkbox-group { display:flex; align-items:center; gap:0.8rem; margin-top:1rem; }
        .checkbox-group input[type="checkbox"] { width:20px; height:20px; cursor:pointer; accent-color:#00bfa6; }
        .checkbox-group label { margin:0; cursor:pointer; }

        .form-actions { display:flex; gap:1rem; margin-top:2.5rem; justify-content:flex-end; }
        .btn { padding:0.9rem 2rem; border-radius:12px; font-weight:600; cursor:pointer; transition:all 0.3s; text-decoration:none; border:none; font-size:1rem; display:inline-flex; align-items:center; gap:0.5rem; }
        .btn-primary { background:#00bfa6; color:white; box-shadow:0 4px 12px rgba(0,191,166,0.3); }
        .btn-primary:hover { transform:translateY(-2px); box-shadow:0 6px 20px rgba(0,191,166,0.4); background:#009e8b; }
        .btn-secondary { background:#e2e8f0; color:#475569; }
        .btn-secondary:hover { background:#cbd5e1; transform:translateY(-1px); }

        .alert { padding:1rem 1.2rem; border-radius:12px; margin-bottom:1.5rem; font-weight:500; }
        .alert-error { background:#fee; color:#c00; border-left:4px solid #c00; }
        .alert-success { background:#d4edda; color:#155724; border-left:4px solid #28a745; }

        /* Password strength indicator */
        .password-strength { margin-top:0.5rem; height:4px; background:#e2e8f0; border-radius:2px; overflow:hidden; }
        .password-strength-bar { height:100%; transition:all 0.3s; width:0; }
        .password-strength-text { font-size:0.85rem; margin-top:0.3rem; font-weight:500; }

        /* --- Responsive Design --- */
        @media (max-width: 1024px) {
            .sidebar { width:240px; }
            .main-content { padding:2rem; }
            .page-title { font-size:1.7rem; }
            .form-card { padding:2rem; }
        }

        @media (max-width: 768px) {
            .sidebar { position:fixed; left:-280px; top:0; height:100vh; z-index:1000; transition:left 0.3s ease; width:280px; }
            .sidebar.active { left:0; box-shadow:4px 0 20px rgba(0,0,0,0.3); }
            .sidebar-toggle { display:block; }
            .main-content { padding:1.5rem; margin-left:0; }
            .page-header { flex-direction:column; align-items:flex-start; gap:1rem; }
            .page-title { font-size:1.5rem; }
            .form-card { padding:1.5rem; }
            .form-row { grid-template-columns:1fr; gap:1rem; }
            .form-actions { flex-direction:column; }
            .btn { width:100%; justify-content:center; }
        }

        @media (max-width: 480px) {
            .main-content { padding:1rem; }
            .page-title { font-size:1.3rem; }
            .form-card { padding:1.2rem; }
            .form-card h2 { font-size:1.3rem; }
        }

        .overlay { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:999; }
        .overlay.active { display:block; }
    </style>
</head>
<body>
<button class="sidebar-toggle" id="sidebarToggle">☰</button>
<div class="overlay" id="overlay"></div>

<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />
    <main class="main-content">
        <header class="page-header">
            <h1 class="page-title">➕ Ajouter Personnel</h1>
        </header>

        <div class="form-card">
            <h2>👤 Informations du Personnel</h2>

            <c:if test="${not empty error}">
                <div class="alert alert-error">⚠️ ${error}</div>
            </c:if>

            <c:if test="${not empty success}">
                <div class="alert alert-success">✓ ${success}</div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/staff/create" id="staffForm">
                <div class="form-row">
                    <div class="form-group">
                        <label>Prénom <span class="required">*</span></label>
                        <input type="text" name="firstName" id="firstName" placeholder="Entrez le prénom" required>
                    </div>

                    <div class="form-group">
                        <label>Nom <span class="required">*</span></label>
                        <input type="text" name="lastName" id="lastName" placeholder="Entrez le nom" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Email <span class="required">*</span></label>
                    <input type="email" name="email" id="email" placeholder="exemple@kaoutarcare.com" required>
                </div>

                <div class="form-group">
                    <label>Mot de passe <span class="required">*</span></label>
                    <input type="password" name="password" id="password" placeholder="Minimum 8 caractères" required minlength="8">
                    <div class="password-strength">
                        <div class="password-strength-bar" id="strengthBar"></div>
                    </div>
                    <div class="password-strength-text" id="strengthText"></div>
                </div>

                <div class="form-group">
                    <label>Confirmer le mot de passe <span class="required">*</span></label>
                    <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Répétez le mot de passe" required>
                    <small id="passwordMatch" style="color:#e74c3c; display:none; margin-top:0.3rem;">⚠️ Les mots de passe ne correspondent pas</small>
                </div>

                <div class="form-group">
                    <label>Poste <span class="required">*</span></label>
                    <input type="text" name="position" id="position" placeholder="Ex: Médecin, Infirmier, Réceptionniste" required>
                </div>



                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/staff" class="btn btn-secondary">❌ Annuler</a>
                    <button type="submit" class="btn btn-primary" id="submitBtn">💾 Enregistrer</button>
                </div>
            </form>
        </div>
    </main>
</div>

<script>
    const sidebar = document.getElementById('sidebar');
    const sidebarToggle = document.getElementById('sidebarToggle');
    const overlay = document.getElementById('overlay');

    sidebarToggle.addEventListener('click', () => {
        sidebar.classList.toggle('active');
        overlay.classList.toggle('active');
    });

    overlay.addEventListener('click', () => {
        sidebar.classList.remove('active');
        overlay.classList.remove('active');
    });

    // Password strength checker
    const password = document.getElementById('password');
    const strengthBar = document.getElementById('strengthBar');
    const strengthText = document.getElementById('strengthText');

    password.addEventListener('input', () => {
        const val = password.value;
        let strength = 0;

        if (val.length >= 8) strength++;
        if (val.match(/[a-z]+/)) strength++;
        if (val.match(/[A-Z]+/)) strength++;
        if (val.match(/[0-9]+/)) strength++;
        if (val.match(/[$@#&!]+/)) strength++;

        switch(strength) {
            case 0:
            case 1:
                strengthBar.style.width = '20%';
                strengthBar.style.background = '#e74c3c';
                strengthText.textContent = 'Très faible';
                strengthText.style.color = '#e74c3c';
                break;
            case 2:
                strengthBar.style.width = '40%';
                strengthBar.style.background = '#f39c12';
                strengthText.textContent = 'Faible';
                strengthText.style.color = '#f39c12';
                break;
            case 3:
                strengthBar.style.width = '60%';
                strengthBar.style.background = '#f1c40f';
                strengthText.textContent = 'Moyen';
                strengthText.style.color = '#f1c40f';
                break;
            case 4:
                strengthBar.style.width = '80%';
                strengthBar.style.background = '#2ecc71';
                strengthText.textContent = 'Fort';
                strengthText.style.color = '#2ecc71';
                break;
            case 5:
                strengthBar.style.width = '100%';
                strengthBar.style.background = '#27ae60';
                strengthText.textContent = 'Très fort';
                strengthText.style.color = '#27ae60';
                break;
        }
    });

    // Password match validation
    const confirmPassword = document.getElementById('confirmPassword');
    const passwordMatch = document.getElementById('passwordMatch');
    const submitBtn = document.getElementById('submitBtn');

    function checkPasswordMatch() {
        if (confirmPassword.value && password.value !== confirmPassword.value) {
            passwordMatch.style.display = 'block';
            confirmPassword.style.borderColor = '#e74c3c';
            return false;
        } else {
            passwordMatch.style.display = 'none';
            confirmPassword.style.borderColor = '#e2e8f0';
            return true;
        }
    }

    confirmPassword.addEventListener('input', checkPasswordMatch);
    password.addEventListener('input', checkPasswordMatch);

    // Form validation
    document.getElementById('staffForm').addEventListener('submit', (e) => {
        if (!checkPasswordMatch()) {
            e.preventDefault();
            alert('Les mots de passe ne correspondent pas !');
            return false;
        }

        if (password.value.length < 8) {
            e.preventDefault();
            alert('Le mot de passe doit contenir au moins 8 caractères !');
            return false;
        }
    });

    // Email validation
    const emailInput = document.getElementById('email');
    emailInput.addEventListener('blur', () => {
        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (emailInput.value && !emailPattern.test(emailInput.value)) {
            emailInput.style.borderColor = '#e74c3c';
            alert('Veuillez entrer une adresse email valide');
        } else {
            emailInput.style.borderColor = '#e2e8f0';
        }
    });


    document.getElementById('firstName').focus();
</script>
</body>
</html>