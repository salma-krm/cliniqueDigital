<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="path" value="${pageContext.request.servletPath}" />
<c:set var="role" value="${sessionScope.role}" />

<link href="https://fonts.googleapis.com/css2?family=Lora:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<!-- ===== KaoutarCare unified dashboard theme (medical: blue #2563EB / emerald #10B981) ===== -->
<style>
    :root{
        --kc-blue:#2563EB;--kc-blue-d:#1d4ed8;--kc-blue-soft:#eff4ff;
        --kc-green:#10B981;--kc-green-d:#059669;--kc-green-soft:#e7f8f1;
        --kc-ink:#0f1e34;--kc-slate:#475569;--kc-muted:#64748b;--kc-line:#e8edf5;--kc-soft:#f6f8fc;
    }
    body{font-family:'Inter',-apple-system,BlinkMacSystemFont,sans-serif;background:var(--kc-soft)!important}
    h1,h2,h3,h4,.page-title,.sidebar-brand{font-family:'Lora',Georgia,serif}

    /* ---- Sidebar shell ---- */
    .dashboard-container .sidebar{
        width:270px;background:#0d1b31!important;color:#fff;padding:26px 18px;flex-shrink:0;
        box-shadow:1px 0 0 rgba(255,255,255,.04),8px 0 34px -22px rgba(13,27,49,.9);
        display:flex;flex-direction:column;
    }
    .dashboard-container .sidebar-brand{
        display:flex;align-items:center;justify-content:flex-start;gap:11px;font-size:1.35rem;font-weight:700;
        color:#fff!important;text-decoration:none;margin-bottom:28px;letter-spacing:-.3px;padding:0 6px;
    }
    .dashboard-container .sidebar-brand .kc-logo{
        width:40px;height:40px;border-radius:12px;flex-shrink:0;display:flex;align-items:center;justify-content:center;
        background:linear-gradient(135deg,var(--kc-blue),var(--kc-green));box-shadow:0 8px 20px -8px rgba(37,99,235,.8);
    }
    .dashboard-container .sidebar-brand span{color:#6ee7b7!important}
    .dashboard-container .sidebar-nav{list-style:none;display:flex;flex-direction:column;gap:3px}
    .dashboard-container .nav-link{
        display:flex;align-items:center;gap:13px;padding:.72rem .9rem;border-radius:11px;
        color:#aeb9cc!important;text-decoration:none;font-weight:500;font-size:.94rem;
        transition:background .2s,color .2s,transform .2s;position:relative;
    }
    .dashboard-container .nav-link svg{width:19px;height:19px;flex-shrink:0;stroke-width:2}
    .dashboard-container .nav-link:hover{background:rgba(255,255,255,.06)!important;color:#fff!important}
    .dashboard-container .nav-link.active{
        background:linear-gradient(90deg,rgba(37,99,235,.22),rgba(16,185,129,.14))!important;color:#fff!important;
    }
    .dashboard-container .nav-link.active::before{
        content:"";position:absolute;left:-18px;top:50%;transform:translateY(-50%);
        width:4px;height:22px;border-radius:0 4px 4px 0;background:var(--kc-green);
    }
    .dashboard-container .nav-sep{margin:18px 8px 8px;font-size:.68rem;font-weight:600;letter-spacing:.13em;text-transform:uppercase;color:#5b6b85}
    .dashboard-container .sidebar-nav .logout{color:#fca5a5!important;margin-top:2px}
    .dashboard-container .sidebar-nav .logout:hover{background:rgba(239,68,68,.12)!important;color:#fecaca!important}

    /* ---- Floating toggle (mobile) ---- */
    .sidebar-toggle{
        position:fixed;top:1.1rem;left:1.1rem;z-index:1100;background:var(--kc-blue);border:none;color:#fff;
        border-radius:11px;padding:.6rem .85rem;cursor:pointer;box-shadow:0 8px 20px -8px rgba(37,99,235,.8);
        display:none;align-items:center;justify-content:center;transition:background .2s,transform .2s;
    }
    .sidebar-toggle:hover{background:var(--kc-blue-d);transform:scale(1.05)}
    .sidebar-toggle svg{width:20px;height:20px;stroke-width:2.2}

    /* ---- Main content ---- */
    .dashboard-container .main-content{background:var(--kc-soft)!important;padding:2.2rem 2.4rem}
    .dashboard-container .page-header{border-bottom:1px solid var(--kc-line)!important;padding-bottom:1.1rem;margin-bottom:1.8rem}
    .dashboard-container .page-title{color:var(--kc-ink)!important;font-weight:700}

    /* ---- Buttons (legacy pages) ---- */
    .dashboard-container .btn,.dashboard-container a.btn,.dashboard-container .btn-primary,.dashboard-container .btn-save{
        background:var(--kc-blue)!important;color:#fff!important;border:none!important;border-radius:12px;
        box-shadow:0 10px 22px -12px rgba(37,99,235,.8);transition:all .2s ease;font-weight:600;
    }
    .dashboard-container .btn:hover,.dashboard-container a.btn:hover,.dashboard-container .btn-primary:hover,.dashboard-container .btn-save:hover{
        background:var(--kc-blue-d)!important;transform:translateY(-2px)
    }
    .dashboard-container .btn-save{background:var(--kc-green)!important;box-shadow:0 10px 22px -12px rgba(16,185,129,.8)}
    .dashboard-container .btn-save:hover{background:var(--kc-green-d)!important}
    .dashboard-container .btn-cancel{background:#eef2f7!important;color:var(--kc-slate)!important;border:none!important;border-radius:12px;font-weight:600}
    .dashboard-container .btn-cancel:hover{background:#e2e8f0!important}

    /* ---- Tables (legacy pages) ---- */
    .dashboard-container table,.dashboard-container .data-table{
        border-collapse:separate;border-spacing:0;background:#fff;border-radius:16px;overflow:hidden;
        box-shadow:0 10px 30px -20px rgba(15,30,52,.3);border:1px solid var(--kc-line);
    }
    .dashboard-container th,.dashboard-container .data-table th{
        background:var(--kc-blue-soft)!important;color:var(--kc-blue-d)!important;font-weight:700;
        text-transform:uppercase;font-size:.76rem;letter-spacing:.5px;padding:1rem;
    }
    .dashboard-container td,.dashboard-container .data-table td{border-bottom:1px solid var(--kc-line)!important;color:var(--kc-ink)}
    .dashboard-container tbody tr:hover{background:var(--kc-soft)!important}

    /* ---- Cards / stats (legacy pages) ---- */
    .dashboard-container .stat-card,.dashboard-container .action-card,.dashboard-container .form-container{
        background:#fff;border:1px solid var(--kc-line)!important;border-radius:18px;box-shadow:0 12px 30px -20px rgba(15,30,52,.28);
    }
    .dashboard-container .stat-card:hover,.dashboard-container .action-card:hover{transform:translateY(-6px);box-shadow:0 20px 40px -20px rgba(15,30,52,.34)}
    .dashboard-container .stat-icon,.dashboard-container .s-ic,.dashboard-container .stat-card .s-ic{background:var(--kc-blue-soft)!important;color:var(--kc-blue)!important}
    .dashboard-container .stat-card:nth-child(even) .stat-icon,.dashboard-container .stat-card:nth-child(even) .s-ic{background:var(--kc-green-soft)!important;color:var(--kc-green-d)!important}
    .dashboard-container .stat-value,.dashboard-container .stat-number,.dashboard-container .num{color:var(--kc-ink)!important}
    .dashboard-container .action-card:hover{background:var(--kc-blue)!important;color:#fff!important;border-color:var(--kc-blue)!important}
    .dashboard-container .section-title{color:var(--kc-ink)!important}

    /* ---- Forms ---- */
    .dashboard-container .form-group label{color:var(--kc-ink);font-weight:600}
    .dashboard-container .form-group input,.dashboard-container .form-group textarea,.dashboard-container .form-group select{
        border:1.5px solid var(--kc-line)!important;border-radius:11px;background:var(--kc-soft);transition:all .2s;
    }
    .dashboard-container .form-group input:focus,.dashboard-container .form-group textarea:focus,.dashboard-container .form-group select:focus{
        outline:none;border-color:var(--kc-blue)!important;background:#fff;box-shadow:0 0 0 3px rgba(37,99,235,.14)!important;
    }

    /* ---- Modals ---- */
    .modal-content{border-radius:20px!important;box-shadow:0 30px 70px -20px rgba(15,30,52,.5)!important}
    .modal-header{color:var(--kc-ink)!important}

    /* ---- Alerts ---- */
    .dashboard-container .alert-success{background:var(--kc-green-soft)!important;color:var(--kc-green-d)!important}
    .dashboard-container .alert-error{background:#fdecea!important;color:#c0392b!important}

    @media(max-width:1024px){.dashboard-container .main-content{padding:1.5rem}}
    @media(max-width:768px){
        .sidebar-toggle{display:flex}
        .dashboard-container .sidebar{position:fixed;left:-300px;top:0;height:100vh;z-index:1000;transition:left .3s ease}
        .dashboard-container .sidebar.active{left:0}
    }
</style>

<!-- Mobile toggle + overlay -->
<button class="sidebar-toggle" id="sidebarToggle" aria-label="Toggle menu">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round"><path d="M4 6h16M4 12h16M4 18h16"/></svg>
</button>
<div class="overlay" id="overlay"></div>

<!-- Sidebar -->
<aside class="sidebar" id="sidebar">
    <a href="${ctx}/" class="sidebar-brand">
        <span class="kc-logo">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
        </span>
        Kaoutar<span>Care</span>
    </a>

    <nav class="sidebar-nav">
        <c:if test="${role == 'ADMIN'}">
            <a href="${ctx}/admin" class="nav-link ${path == '/admin' || path == '/dashboard' ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="9" rx="1.5"/><rect x="14" y="3" width="7" height="5" rx="1.5"/><rect x="14" y="12" width="7" height="9" rx="1.5"/><rect x="3" y="16" width="7" height="5" rx="1.5"/></svg>
                Dashboard
            </a>
        </c:if>

        <c:if test="${role == 'ADMIN' || role == 'STAFF'}">
            <div class="nav-sep">Management</div>
            <a href="${ctx}/patient" class="nav-link ${path.startsWith('/patient') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                Patients
            </a>
        </c:if>
        <c:if test="${role == 'ADMIN'}">
            <a href="${ctx}/doctor" class="nav-link ${path.startsWith('/doctor') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M8 2v4a4 4 0 0 0 8 0V2"/><path d="M6 4a4 4 0 0 0-2 3.5V11a6 6 0 0 0 12 0V7.5A4 4 0 0 0 14 4"/><circle cx="18" cy="16" r="3"/><path d="M18 19v2"/></svg>
                Doctors
            </a>
            <a href="${ctx}/staff" class="nav-link ${path.startsWith('/staff') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                Staff
            </a>
            <a href="${ctx}/speciality" class="nav-link ${path.startsWith('/speciality') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M4 3v7a5 5 0 0 0 10 0V3"/><path d="M4 3h3M11 3h3"/><path d="M14 8a5 5 0 0 0 5 5v2a4 4 0 0 1-4 4h-2"/><circle cx="20" cy="8" r="2"/></svg>
                Specialities
            </a>
            <a href="${ctx}/department" class="nav-link ${path.startsWith('/department') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M3 21h18"/><path d="M5 21V7l7-4 7 4v14"/><path d="M12 9v6M9 12h6"/></svg>
                Departments
            </a>
        </c:if>

        <c:if test="${role == 'ADMIN' || role == 'DOCTOR' || role == 'STAFF'}">
            <div class="nav-sep">Scheduling</div>
        </c:if>
        <c:if test="${role == 'DOCTOR'}">
            <a href="${ctx}/availability" class="nav-link ${path.startsWith('/availability') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>
                My Availabilities
            </a>
        </c:if>
        <c:if test="${role == 'DOCTOR'}">
            <a href="${ctx}/medical-note" class="nav-link ${path.startsWith('/medical-note') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6M9 13h6M9 17h4"/></svg>
                Medical Notes
            </a>
        </c:if>
        <c:if test="${role == 'ADMIN' || role == 'DOCTOR' || role == 'STAFF'}">
            <a href="${ctx}/appointment" class="nav-link ${path.startsWith('/appointment') ? 'active' : ''}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/><path d="m9 16 2 2 4-4"/></svg>
                Appointments
            </a>
        </c:if>

        <div class="nav-sep">Account</div>
        <a href="${ctx}/logout" class="nav-link logout">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="m16 17 5-5-5-5M21 12H9"/></svg>
            Logout
        </a>
    </nav>
</aside>

<script>
    (function(){
        var sidebar=document.getElementById('sidebar'),
            toggle=document.getElementById('sidebarToggle'),
            overlay=document.getElementById('overlay');
        if(toggle&&sidebar){
            toggle.addEventListener('click',function(){
                sidebar.classList.toggle('active');
                if(overlay)overlay.classList.toggle('active');
            });
        }
        if(overlay){overlay.addEventListener('click',function(){
            sidebar.classList.remove('active');overlay.classList.remove('active');
        });}
    })();
</script>
