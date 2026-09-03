<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>My Space — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        :root{--blue:#2563EB;--blue-d:#1d4ed8;--blue-soft:#eff4ff;--green:#10B981;--green-d:#059669;--green-soft:#e7f8f1;
            --ink:#0f1e34;--slate:#475569;--muted:#64748b;--line:#e8edf5;--soft:#f6f8fc}
        body{font-family:'Inter',sans-serif;background:var(--soft);color:var(--ink)}
        a{text-decoration:none;color:inherit}
        .container{max-width:1140px;margin:0 auto;padding:0 28px}
        .reveal{opacity:0;transform:translateY(28px);transition:opacity .7s ease,transform .7s ease}
        .reveal.visible{opacity:1;transform:none}

        /* Hero */
        .hero{position:relative;color:#fff;overflow:hidden;padding:60px 0 92px}
        .hero::before{content:"";position:absolute;inset:0;z-index:0;
            background:linear-gradient(150deg,rgba(11,27,49,.94),rgba(20,71,127,.86) 55%,rgba(5,150,105,.55)),
            url('https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?auto=format&fit=crop&w=1600&q=70') center/cover}
        .hero .container{position:relative;z-index:1}
        .badge{display:inline-flex;align-items:center;gap:8px;background:rgba(255,255,255,.16);color:#6ee7b7;font-weight:600;font-size:12.5px;
            letter-spacing:.1em;text-transform:uppercase;padding:7px 15px;border-radius:30px;margin-bottom:18px}
        .hero h1{font-family:'Lora',serif;font-size:2.7rem;letter-spacing:-.6px;margin-bottom:12px}
        .hero p{color:rgba(255,255,255,.86);font-size:1.08rem;max-width:540px;margin-bottom:28px}
        .hero-ctas{display:flex;gap:14px;flex-wrap:wrap}
        .btn{display:inline-flex;align-items:center;gap:9px;padding:14px 26px;border-radius:12px;font-weight:600;font-size:.96rem;cursor:pointer;transition:all .2s;border:1.5px solid transparent}
        .btn svg{width:18px;height:18px}
        .btn-green{background:var(--green);color:#fff;box-shadow:0 14px 28px -14px rgba(16,185,129,.85)}
        .btn-green:hover{background:var(--green-d);transform:translateY(-2px)}
        .btn-ghost{background:rgba(255,255,255,.12);color:#fff;border-color:rgba(255,255,255,.45)}
        .btn-ghost:hover{background:#fff;color:var(--blue)}

        /* Quick actions floating */
        .section{padding:64px 0}
        .section-head{text-align:center;max-width:640px;margin:0 auto 40px}
        .section-head h2{font-family:'Lora',serif;font-size:2rem;letter-spacing:-.4px;margin-bottom:10px}
        .section-head p{color:var(--muted);font-size:1.02rem}
        .actions-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:22px;margin-top:-58px;position:relative;z-index:2}
        .action-card{background:#fff;border:1px solid var(--line);border-radius:18px;padding:26px 22px;box-shadow:0 20px 44px -28px rgba(15,30,52,.45);
            transition:transform .25s,box-shadow .25s;display:block}
        .action-card:hover{transform:translateY(-8px);box-shadow:0 30px 56px -28px rgba(15,30,52,.4)}
        .action-ic{width:54px;height:54px;border-radius:15px;display:flex;align-items:center;justify-content:center;margin-bottom:16px}
        .action-ic svg{width:26px;height:26px;stroke-width:2}
        .action-card:nth-child(4n+1) .action-ic{background:var(--blue-soft);color:var(--blue)}
        .action-card:nth-child(4n+2) .action-ic{background:var(--green-soft);color:var(--green-d)}
        .action-card:nth-child(4n+3) .action-ic{background:#eef2ff;color:#4f46e5}
        .action-card:nth-child(4n) .action-ic{background:#fff7ed;color:#d97706}
        .action-card h3{font-size:1.1rem;margin-bottom:6px}
        .action-card p{color:var(--muted);font-size:.9rem;line-height:1.5}
        .action-card .go{display:inline-flex;align-items:center;gap:6px;margin-top:14px;color:var(--blue);font-weight:600;font-size:.88rem}
        .action-card .go svg{width:15px;height:15px}
        .soon{display:inline-block;margin-top:14px;font-size:.75rem;font-weight:600;color:var(--muted);background:var(--soft);padding:4px 10px;border-radius:20px}

        /* Highlights */
        .highlights{background:#fff;border-top:1px solid var(--line);border-bottom:1px solid var(--line)}
        .hl-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:26px}
        .hl{display:flex;gap:16px;align-items:flex-start}
        .hl-ic{width:50px;height:50px;flex-shrink:0;border-radius:14px;background:var(--green-soft);color:var(--green-d);display:flex;align-items:center;justify-content:center}
        .hl:nth-child(2) .hl-ic{background:var(--blue-soft);color:var(--blue)}
        .hl-ic svg{width:24px;height:24px}
        .hl h3{font-size:1.08rem;margin-bottom:5px}
        .hl p{color:var(--muted);font-size:.92rem;line-height:1.6}

        footer{background:#0c2036;color:#a9bace;text-align:center;padding:30px 0;font-size:.86rem}
        footer a{color:#6ee7b7}

        @media(max-width:1000px){.actions-grid{grid-template-columns:repeat(2,1fr)}.hl-grid{grid-template-columns:1fr}}
        @media(max-width:560px){.actions-grid{grid-template-columns:1fr}.hero h1{font-size:2rem}}
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/includes/navBar.jsp" />

<!-- Hero -->
<section class="hero">
    <div class="container">
        <span class="badge">Patient space</span>
        <h1>Welcome, <c:out value="${sessionScope.user.firstName}" default="Patient"/> 👋</h1>
        <p>Manage your appointments, find a specialist and stay on top of your health — all in one place.</p>
        <div class="hero-ctas">
            <a href="${ctx}/availability/search" class="btn btn-green">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                Book an appointment
            </a>
            <a href="${ctx}/mes-appointments" class="btn btn-ghost">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg>
                My appointments
            </a>
        </div>
    </div>
</section>

<!-- Quick actions -->
<section class="section" style="padding-top:0">
    <div class="container">
        <div class="actions-grid">
            <a href="${ctx}/availability/search" class="action-card reveal">
                <div class="action-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></svg></div>
                <h3>Find a doctor</h3>
                <p>Search specialists by specialty and available date.</p>
                <span class="go">Search <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14M13 5l7 7-7 7"/></svg></span>
            </a>
            <a href="${ctx}/mes-appointments" class="action-card reveal">
                <div class="action-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/><path d="m9 16 2 2 4-4"/></svg></div>
                <h3>My appointments</h3>
                <p>View, track and cancel your upcoming visits.</p>
                <span class="go">Open <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14M13 5l7 7-7 7"/></svg></span>
            </a>
            <div class="action-card reveal">
                <div class="action-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6M9 13h2v4H9zM13 13h2v4h-2z"/></svg></div>
                <h3>Medical record</h3>
                <p>Access your history, prescriptions and results.</p>
                <span class="soon">Coming soon</span>
            </div>
            <div class="action-card reveal">
                <div class="action-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg></div>
                <h3>Messaging</h3>
                <p>Securely reach out to your care team.</p>
                <span class="soon">Coming soon</span>
            </div>
        </div>
    </div>
</section>

<!-- Highlights -->
<section class="section highlights">
    <div class="container">
        <div class="section-head reveal">
            <h2>Care you can trust</h2>
            <p>A calm, secure and modern experience designed around your wellbeing.</p>
        </div>
        <div class="hl-grid">
            <div class="hl reveal">
                <div class="hl-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2 4 5v6c0 5 3.4 8.5 8 10 4.6-1.5 8-5 8-10V5l-8-3z"/><path d="m9 12 2 2 4-4"/></svg></div>
                <div><h3>Secure &amp; private</h3><p>Your medical data is encrypted and only accessible to you and your care team.</p></div>
            </div>
            <div class="hl reveal">
                <div class="hl-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg></div>
                <div><h3>Fast booking</h3><p>Find an available specialist and confirm your slot in just a few clicks.</p></div>
            </div>
            <div class="hl reveal">
                <div class="hl-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></svg></div>
                <div><h3>Expert doctors</h3><p>Board-certified specialists across every major medical field.</p></div>
            </div>
        </div>
    </div>
</section>

<footer>© 2026 KaoutarCare Medical Clinic — <a href="${ctx}/logout">Sign out</a></footer>

<script>
    var io=new IntersectionObserver(function(es){es.forEach(function(e){if(e.isIntersecting){e.target.classList.add('visible');io.unobserve(e.target);}});},{threshold:.12});
    document.querySelectorAll('.reveal').forEach(function(el){io.observe(el);});
</script>
</body>
</html>
