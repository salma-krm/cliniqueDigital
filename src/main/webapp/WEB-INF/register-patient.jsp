<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription Patient — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@500;600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root{--blue:#2563EB;--blue-d:#1d4ed8;--green:#10B981;--green-d:#059669;--ink:#0f1e34;--muted:#64748b;--line:#e8edf5;--soft:#f6f8fc}
        *{box-sizing:border-box;margin:0;padding:0}
        body{font-family:'Inter',sans-serif;color:var(--ink);background:var(--soft)}
        .auth{display:grid;grid-template-columns:.92fr 1.08fr;min-height:100vh}

        /* Left visual */
        .auth-visual{position:relative;color:#fff;padding:56px;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;position:sticky;top:0;height:100vh}
        .auth-visual::before{content:"";position:absolute;inset:0;z-index:-1;
            background:linear-gradient(150deg,rgba(11,27,49,.93),rgba(20,71,127,.85) 55%,rgba(5,150,105,.6)),
            url('https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&w=1200&q=75') center/cover}
        .av-brand{display:flex;align-items:center;gap:10px;font-family:'Lora',serif;font-size:26px;font-weight:700}
        .av-brand .logo{width:40px;height:40px;border-radius:12px;background:linear-gradient(135deg,var(--blue),var(--green));display:flex;align-items:center;justify-content:center}
        .av-brand span{color:#6ee7b7}
        .av-mid h2{font-family:'Lora',serif;font-size:38px;line-height:1.2;margin-bottom:16px}
        .av-mid p{font-size:17px;color:rgba(255,255,255,.85);max-width:400px}
        .av-points{display:flex;flex-direction:column;gap:12px;margin-top:26px}
        .av-points div{display:flex;align-items:center;gap:10px;font-size:15px;color:rgba(255,255,255,.92)}
        .av-points svg{color:#6ee7b7;flex-shrink:0;width:18px;height:18px}
        .av-foot{font-size:13px;color:rgba(255,255,255,.7)}

        /* Right form */
        .auth-form{display:flex;align-items:flex-start;justify-content:center;padding:48px 40px}
        .form-card{width:100%;max-width:520px}
        .back-home{display:inline-flex;align-items:center;gap:6px;font-size:13px;color:var(--muted);text-decoration:none;margin-bottom:22px}
        .back-home:hover{color:var(--blue)}
        .back-home svg{width:15px;height:15px}
        .form-card h1{font-family:'Lora',serif;font-size:30px;margin-bottom:8px}
        .form-card .sub{color:var(--muted);font-size:15px;margin-bottom:28px}
        .row{display:grid;grid-template-columns:1fr 1fr;gap:16px}
        .fg{margin-bottom:18px}
        .fg label{display:block;margin-bottom:8px;font-weight:600;font-size:13.5px;color:var(--ink)}
        .fg input,.fg select{width:100%;padding:13px 15px;border:1.5px solid var(--line);border-radius:11px;font-size:14.5px;font-family:inherit;background:var(--soft);color:var(--ink);transition:all .2s}
        .fg select{appearance:none;-webkit-appearance:none;cursor:pointer;
            background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%2364748b' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='m6 9 6 6 6-6'/%3E%3C/svg%3E");
            background-repeat:no-repeat;background-position:right 14px center;padding-right:40px}
        .fg input:focus,.fg select:focus{outline:none;border-color:var(--blue);background:#fff;box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .submit-btn{width:100%;margin-top:6px;padding:15px;border:none;border-radius:12px;background:var(--blue);color:#fff;font-size:15.5px;font-weight:600;cursor:pointer;font-family:inherit;box-shadow:0 14px 28px -14px rgba(37,99,235,.85);transition:all .2s}
        .submit-btn:hover{background:var(--blue-d);transform:translateY(-2px)}
        .login-link{margin-top:22px;text-align:center;font-size:14px;color:var(--muted)}
        .login-link a{color:var(--green-d);text-decoration:none;font-weight:600}
        .login-link a:hover{text-decoration:underline}
        .alert{display:flex;align-items:center;gap:10px;padding:12px 15px;border-radius:11px;margin-bottom:20px;font-size:14px}
        .alert svg{width:18px;height:18px;flex-shrink:0}
        .alert-error{background:#fef2f2;color:#c0392b;border:1px solid #fbd5d5}
        .alert-success{background:#e7f8f1;color:var(--green-d);border:1px solid #cdeede}

        @media(max-width:920px){.auth{grid-template-columns:1fr}.auth-visual{display:none}.auth-form{padding:40px 22px}}
        @media(max-width:520px){.row{grid-template-columns:1fr}}
    </style>
</head>
<body>
<div class="auth">
    <!-- Visual -->
    <div class="auth-visual">
        <a href="${ctx}/" class="av-brand"><span class="logo"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg></span>Kaoutar<span>Care</span></a>
        <div class="av-mid">
            <h2>Créez votre espace santé</h2>
            <p>Rejoignez KaoutarCare pour prendre rendez-vous, suivre votre dossier et échanger avec vos praticiens.</p>
            <div class="av-points">
                <div><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Prise de rendez-vous en ligne 24/7</div>
                <div><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Données médicales sécurisées</div>
                <div><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg> Suivi personnalisé de votre santé</div>
            </div>
        </div>
        <div class="av-foot">© 2026 KaoutarCare Medical Clinic</div>
    </div>

    <!-- Form -->
    <div class="auth-form">
        <div class="form-card">
            <a href="${ctx}/" class="back-home"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M15 18l-6-6 6-6"/></svg> Retour à l'accueil</a>
            <h1>Inscription patient</h1>
            <p class="sub">Remplissez le formulaire pour créer votre compte.</p>

            <c:if test="${not empty error}">
                <div class="alert alert-error"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></svg>${error}</div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="alert alert-success"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg>${success}</div>
            </c:if>

            <form method="post" action="${ctx}/register-patient">
                <div class="row">
                    <div class="fg"><label for="firstName">Prénom</label><input type="text" id="firstName" name="firstName" required placeholder="Votre prénom"></div>
                    <div class="fg"><label for="lastName">Nom</label><input type="text" id="lastName" name="lastName" required placeholder="Votre nom"></div>
                </div>
                <div class="fg"><label for="email">Adresse email</label><input type="email" id="email" name="email" required placeholder="email@exemple.com"></div>
                <div class="fg"><label for="password">Mot de passe</label><input type="password" id="password" name="password" required placeholder="Minimum 8 caractères"></div>
                <div class="row">
                    <div class="fg"><label for="cin">Numéro CIN</label><input type="text" id="cin" name="cin" required placeholder="Ex: AB123456"></div>
                    <div class="fg"><label for="birthDate">Date de naissance</label><input type="date" id="birthDate" name="birthDate" required></div>
                </div>
                <div class="row">
                    <div class="fg"><label for="sex">Sexe</label>
                        <select id="sex" name="sex" required>
                            <option value="">Sélectionnez</option>
                            <option value="M">Masculin</option>
                            <option value="F">Féminin</option>
                        </select>
                    </div>
                    <div class="fg"><label for="blood">Groupe sanguin</label>
                        <select id="blood" name="blood" required>
                            <option value="">Sélectionnez</option>
                            <option value="O_POSITIVE">O+</option>
                            <option value="O_NEGATIVE">O-</option>
                            <option value="A_POSITIVE">A+</option>
                            <option value="A_NEGATIVE">A-</option>
                            <option value="B_POSITIVE">B+</option>
                            <option value="B_NEGATIVE">B-</option>
                            <option value="AB_POSITIVE">AB+</option>
                            <option value="AB_NEGATIVE">AB-</option>
                        </select>
                    </div>
                </div>
                <div class="fg"><label for="phone">Téléphone</label><input type="text" id="phone" name="phone" required placeholder="+212 6XX XXX XXX"></div>
                <div class="fg"><label for="address">Adresse complète</label><input type="text" id="address" name="address" required placeholder="Rue, ville, code postal"></div>

                <button type="submit" class="submit-btn">Créer mon compte</button>
            </form>

            <div class="login-link">Déjà inscrit ? <a href="${ctx}/login">Se connecter</a></div>
        </div>
    </div>
</div>
</body>
</html>
