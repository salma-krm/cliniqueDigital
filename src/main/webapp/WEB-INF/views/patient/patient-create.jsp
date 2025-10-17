<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Nouveau Patient</title>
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

        /* Page Header */
        .page-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:2.5rem; padding-bottom:1.5rem; border-bottom:3px solid #ecf0f1; }
        .page-title { font-size:2rem; font-weight:800; color:#2c3e50; display:flex; align-items:center; gap:0.5rem; }
        .back-btn { background:#e2e8f0; color:#475569; padding:0.8rem 1.5rem; border-radius:12px; text-decoration:none; font-weight:600; transition:all 0.3s; display:inline-flex; align-items:center; gap:0.5rem; }
        .back-btn:hover { background:#cbd5e1; transform:translateY(-2px); }

        /* Form Container */
        .form-container { background:white; border-radius:16px; padding:2.5rem; box-shadow:0 8px 24px rgba(0,0,0,0.08); max-width:900px; margin:0 auto; }
        .form-section { margin-bottom:2rem; }
        .section-title { font-size:1.3rem; font-weight:700; color:#2c3e50; margin-bottom:1.5rem; padding-bottom:0.8rem; border-bottom:2px solid #ecf0f1; display:flex; align-items:center; gap:0.5rem; }
        .form-row { display:grid; grid-template-columns:1fr 1fr; gap:1.5rem; margin-bottom:1.2rem; }
        .form-group { margin-bottom:1.2rem; }
        .form-group label { display:block; margin-bottom:0.5rem; font-weight:600; color:#475569; font-size:0.9rem; }
        .form-group label span.required { color:#e74c3c; margin-left:0.2rem; }
        .form-group input, .form-group textarea, .form-group select { width:100%; padding:0.8rem 1rem; border:2px solid #e2e8f0; border-radius:10px; font-size:1rem; transition:all 0.3s; }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus { outline:none; border-color:#00bfa6; box-shadow:0 0 0 3px rgba(0,191,166,0.1); }
        .form-group textarea { resize:vertical; min-height:100px; }
        .form-group.full-width { grid-column:1 / -1; }

        /* Form Actions */
        .form-actions { display:flex; gap:1rem; justify-content:flex-end; margin-top:2rem; padding-top:2rem; border-top:2px solid #ecf0f1; }
        .btn { border:none; border-radius:10px; padding:0.9rem 2rem; font-size:1rem; font-weight:600; cursor:pointer; transition:all 0.3s ease; display:inline-flex; align-items:center; gap:0.5rem; }
        .btn-cancel { background:#e2e8f0; color:#475569; }
        .btn-cancel:hover { background:#cbd5e1; transform:translateY(-2px); }
        .btn-primary { background:#00bfa6; color:white; box-shadow:0 4px 12px rgba(0,191,166,0.3); }
        .btn-primary:hover { transform:translateY(-2px); box-shadow:0 6px 20px rgba(0,191,166,0.4); background:#009e8b; }

        /* Helper Text */
        .helper-text { font-size:0.85rem; color:#7f8c8d; margin-top:0.3rem; }
        .error-text { font-size:0.85rem; color:#e74c3c; margin-top:0.3rem; display:none; }
        .form-group.error input, .form-group.error select { border-color:#e74c3c; }
        .form-group.error .error-text { display:block; }

        /* --- Responsive Design --- */
        @media (max-width: 1024px) {
            .sidebar { width:240px; }
            .main-content { padding:2rem; }
            .form-container { padding:2rem; }
        }

        @media (max-width: 768px) {
            .sidebar { position:fixed; left:-280px; top:0; height:100vh; z-index:1000; transition:left 0.3s ease; width:280px; }
            .sidebar.active { left:0; box-shadow:4px 0 20px rgba(0,0,0,0.3); }
            .sidebar-toggle { display:block; }
            .main-content { padding:1.5rem; margin-left:0; }
            .page-header { flex-direction:column; align-items:flex-start; gap:1rem; }
            .page-title { font-size:1.5rem; }
            .form-row { grid-template-columns:1fr; gap:0; }
            .form-actions { flex-direction:column; }
            .btn { width:100%; justify-content:center; }
        }

        @media (max-width: 480px) {
            .main-content { padding:1rem; }
            .form-container { padding:1.5rem; }
            .page-title { font-size:1.3rem; }
            .section-title { font-size:1.1rem; }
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
            <h1 class="page-title">➕ Nouveau Patient</h1>
            <a href="${pageContext.request.contextPath}/patient" class="back-btn">← Retour</a>
        </header>

        <div class="form-container">
            <form id="createPatientForm" method="post" action="${pageContext.request.contextPath}/patient/create" onsubmit="return validateForm()">

                <!-- Section Informations Personnelles -->
                <div class="form-section">
                    <h2 class="section-title">👤 Informations Personnelles</h2>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Prénom <span class="required">*</span></label>
                            <input type="text" name="firstName" id="firstName" required>
                            <span class="error-text">Le prénom est requis</span>
                        </div>
                        <div class="form-group">
                            <label>Nom <span class="required">*</span></label>
                            <input type="text" name="lastName" id="lastName" required>
                            <span class="error-text">Le nom est requis</span>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>CIN <span class="required">*</span></label>
                            <input type="text" name="cin" id="cin" pattern="[A-Z]{1,2}[0-9]{5,6}" required>
                            <span class="helper-text">Format: AB123456 ou A123456</span>
                            <span class="error-text">CIN invalide</span>
                        </div>
                        <div class="form-group">
                            <label>Date de naissance <span class="required">*</span></label>
                            <input type="date" name="birthDate" id="birthDate" required>
                            <span class="error-text">La date de naissance est requise</span>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Sexe <span class="required">*</span></label>
                            <select name="sex" id="sex" required>
                                <option value="">Sélectionner...</option>
                                <option value="M">🚹 Masculin</option>
                                <option value="F">🚺 Féminin</option>
                            </select>
                            <span class="error-text">Le sexe est requis</span>
                        </div>
                        <div class="form-group">
                            <label>Groupe sanguin <span class="required">*</span></label>
                            <select name="blood" id="blood" required>
                                <option value="">Sélectionner...</option>
                                <option value="A_POSITIVE">A+</option>
                                <option value="A_NEGATIVE">A-</option>
                                <option value="B_POSITIVE">B+</option>
                                <option value="B_NEGATIVE">B-</option>
                                <option value="AB_POSITIVE">AB+</option>
                                <option value="AB_NEGATIVE">AB-</option>
                                <option value="O_POSITIVE">O+</option>
                                <option value="O_NEGATIVE">O-</option>
                            </select>
                            <span class="error-text">Le groupe sanguin est requis</span>
                        </div>
                    </div>
                </div>

                <!-- Section Contact -->
                <div class="form-section">
                    <h2 class="section-title">📞 Contact</h2>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Email <span class="required">*</span></label>
                            <input type="email" name="email" id="email" required>
                            <span class="helper-text">Format: exemple@email.com</span>
                            <span class="error-text">Email invalide</span>
                        </div>
                        <div class="form-group">
                            <label>Téléphone <span class="required">*</span></label>
                            <input type="tel" name="phone" id="phone" pattern="0[5-7][0-9]{8}" required>
                            <span class="helper-text">Format: 0612345678</span>
                            <span class="error-text">Téléphone invalide</span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Adresse <span class="required">*</span></label>
                        <textarea name="address" id="address" required></textarea>
                        <span class="helper-text">Adresse complète du patient</span>
                        <span class="error-text">L'adresse est requise</span>
                    </div>
                </div>

                <!-- Section Sécurité -->
                <div class="form-section">
                    <h2 class="section-title">🔒 Sécurité</h2>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Mot de passe <span class="required">*</span></label>
                            <input type="password" name="password" id="password" minlength="6" required>
                            <span class="helper-text">Minimum 6 caractères</span>
                            <span class="error-text">Mot de passe trop court</span>
                        </div>
                        <div class="form-group">
                            <label>Confirmer mot de passe <span class="required">*</span></label>
                            <input type="password" name="confirmPassword" id="confirmPassword" minlength="6" required>
                            <span class="error-text">Les mots de passe ne correspondent pas</span>
                        </div>
                    </div>
                </div>

                <!-- Actions -->
                <div class="form-actions">
                    <button type="button" class="btn btn-cancel" onclick="window.location.href='${pageContext.request.contextPath}/patient'">Annuler</button>
                    <button type="submit" class="btn btn-primary">✅ Créer le patient</button>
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

    // Set max date to today for birth date
    document.getElementById('birthDate').max = new Date().toISOString().split('T')[0];

    // Real-time validation
    const fields = ['firstName', 'lastName', 'cin', 'birthDate', 'sex', 'blood', 'email', 'phone', 'address', 'password'];

    fields.forEach(fieldId => {
        const field = document.getElementById(fieldId);
        if (field) {
            field.addEventListener('blur', () => validateField(field));
            field.addEventListener('input', () => {
                if (field.parentElement.classList.contains('error')) {
                    validateField(field);
                }
            });
        }
    });

    // Password confirmation validation
    document.getElementById('confirmPassword').addEventListener('input', function() {
        const password = document.getElementById('password').value;
        const confirmPassword = this.value;
        const formGroup = this.parentElement;

        if (confirmPassword && password !== confirmPassword) {
            formGroup.classList.add('error');
        } else {
            formGroup.classList.remove('error');
        }
    });

    function validateField(field) {
        const formGroup = field.parentElement;

        if (!field.value.trim()) {
            formGroup.classList.add('error');
            return false;
        }

        if (field.type === 'email' && !field.validity.valid) {
            formGroup.classList.add('error');
            return false;
        }

        if (field.pattern && !new RegExp(field.pattern).test(field.value)) {
            formGroup.classList.add('error');
            return false;
        }

        formGroup.classList.remove('error');
        return true;
    }

    function validateForm() {
        let isValid = true;

        // Validate all fields
        fields.forEach(fieldId => {
            const field = document.getElementById(fieldId);
            if (field && !validateField(field)) {
                isValid = false;
            }
        });

        // Validate password confirmation
        const password = document.getElementById('password').value;
        const confirmPassword = document.getElementById('confirmPassword').value;
        const confirmFormGroup = document.getElementById('confirmPassword').parentElement;

        if (password !== confirmPassword) {
            confirmFormGroup.classList.add('error');
            isValid = false;
        } else {
            confirmFormGroup.classList.remove('error');
        }

        if (!isValid) {
            alert('Veuillez corriger les erreurs dans le formulaire');
        }

        return isValid;
    }

    // Auto-uppercase CIN
    document.getElementById('cin').addEventListener('input', function(e) {
        this.value = this.value.toUpperCase();
    });
</script>
</body>
</html>