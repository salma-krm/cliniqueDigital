<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@500;600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root{--blue:#1e6fd6;--blue-d:#1550a8;--green:#12b981;--green-d:#0e9a6c;--ink:#0f2742;--muted:#5c6b7f;--line:#e7eef6;--soft:#f6faff}
        *{box-sizing:border-box;margin:0;padding:0}
        body{font-family:'Inter',sans-serif;color:var(--ink);background:var(--soft)}
        .auth{display:grid;grid-template-columns:1.05fr .95fr;min-height:100vh}
        /* Left visual panel */
        .auth-visual{position:relative;color:#fff;padding:56px;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden}
        .auth-visual::before{content:"";position:absolute;inset:0;z-index:-1;
            background:linear-gradient(150deg,rgba(11,37,70,.92),rgba(20,71,127,.82) 55%,rgba(14,120,110,.6)),
            url('https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?auto=format&fit=crop&w=1200&q=75') center/cover}
        .av-brand{display:flex;align-items:center;gap:10px;font-family:'Lora',serif;font-size:26px;font-weight:700}
        .av-brand .logo{width:40px;height:40px;border-radius:12px;background:linear-gradient(135deg,var(--blue),var(--green));display:flex;align-items:center;justify-content:center}
        .av-brand span{color:#7ff0c6}
        .av-mid h2{font-family:'Lora',serif;font-size:40px;line-height:1.2;margin-bottom:16px}
        .av-mid p{font-size:17px;color:rgba(255,255,255,.85);max-width:420px}
        .av-points{display:flex;flex-direction:column;gap:12px;margin-top:26px}
        .av-points div{display:flex;align-items:center;gap:10px;font-size:15px;color:rgba(255,255,255,.92)}
        .av-points svg{color:#7ff0c6;flex-shrink:0}
        .av-foot{font-size:13px;color:rgba(255,255,255,.7)}
        /* Right form panel */
        .auth-form{display:flex;align-items:center;justify-content:center;padding:40px}
        .form-card{width:100%;max-width:420px}
        .form-card h1{font-family:'Lora',serif;font-size:30px;margin-bottom:8px}
        .form-card .sub{color:var(--muted);font-size:15px;margin-bottom:30px}
        .form-group{margin-bottom:20px}
        label{display:block;margin-bottom:8px;font-weight:600;font-size:14px}
        input{width:100%;padding:14px 16px;border:1.5px solid var(--line);border-radius:12px;font-size:15px;font-family:inherit;background:var(--soft);transition:all .25s;color:var(--ink)}
        input:focus{outline:none;border-color:var(--blue);background:#fff;box-shadow:0 0 0 3px rgba(30,111,214,.12)}
        .btn-submit{width:100%;padding:15px;border:none;border-radius:12px;background:var(--blue);color:#fff;font-size:16px;font-weight:600;cursor:pointer;font-family:inherit;box-shadow:0 12px 26px -12px rgba(30,111,214,.7);transition:all .25s}
        .btn-submit:hover{background:var(--blue-d);transform:translateY(-2px)}
        .register-link{margin-top:22px;text-align:center;font-size:14px;color:var(--muted)}
        .register-link a{color:var(--green-d);text-decoration:none;font-weight:600}
        .register-link a:hover{text-decoration:underline}
        .back-home{display:inline-flex;align-items:center;gap:6px;font-size:13px;color:var(--muted);text-decoration:none;margin-bottom:26px}
        .back-home:hover{color:var(--blue)}
        .error-message{background:#fdecea;color:#c0392b;padding:12px 14px;border-radius:10px;margin-bottom:20px;font-size:14px}
        .success-message{background:#e6f8f1;color:var(--green-d);padding:12px 14px;border-radius:10px;margin-bottom:20px;font-size:14px}
        @media(max-width:860px){.auth{grid-template-columns:1fr}.auth-visual{display:none}.auth-form{padding:40px 24px}}
    </style>
</head>
<body>
<div class="auth">
    <!-- Visual -->
    <div class="auth-visual">
        <a href="${ctx}/" class="av-brand"><span class="logo"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg></span>Kaoutar<span>Care</span></a>
        <div class="av-mid">
            <h2>Your Health,<br>Our Priority</h2>
            <p>Access your health space to manage appointments, records and communicate with your care team.</p>
            <div class="av-points">
                <div><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg> Secure &amp; confidential medical records</div>
                <div><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg> Book appointments in a few clicks</div>
                <div><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg> 24/7 access to your care team</div>
            </div>
        </div>
        <div class="av-foot">© 2026 KaoutarCare Medical Clinic</div>
    </div>

    <!-- Form -->
    <div class="auth-form">
        <div class="form-card">
            <a href="${ctx}/" class="back-home"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M15 18l-6-6 6-6"/></svg> Back to home</a>
            <h1>Welcome back</h1>
            <p class="sub">Sign in to access your health space.</p>

            <c:if test="${not empty error}">
                <div class="error-message">${error}</div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="success-message">${success}</div>
            </c:if>

            <form action="${ctx}/login" method="post">
                <div class="form-group">
                    <label for="email">Email address</label>
                    <input type="email" id="email" name="email" required placeholder="you@example.com" />
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required placeholder="••••••••" />
                </div>
                <button type="submit" class="btn-submit">Sign In</button>
            </form>

            <div class="register-link">
                Don't have an account yet? <a href="${ctx}/register-patient">Create an account</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
