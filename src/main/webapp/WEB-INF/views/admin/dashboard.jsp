<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Administration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', 'Inter', sans-serif; }

        body {
            background: #f4f6fa;
            color: #2c3e50;
            display: flex;
            height: 100vh;
            overflow: hidden;
        }

        .dashboard-container { display: flex; width: 100%; height: 100vh; }

        /* SIDEBAR (shared include styling) */
        .sidebar {
            width: 280px;
            background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%);
            color: white;
            padding: 2rem 1rem;
            position: relative;
            transition: all 0.3s ease;
            flex-shrink: 0;
        }
        .sidebar-brand {
            display: block; font-size: 1.5rem; font-weight: 700; color: white;
            text-decoration: none; margin-bottom: 2rem; text-align: center;
        }
        .sidebar-brand span { color: #00bfa6; }
        .sidebar-nav { list-style: none; }
        .nav-link {
            display: flex; align-items: center; gap: 1rem; color: white; text-decoration: none;
            padding: 0.8rem 1rem; border-radius: 10px; transition: background 0.3s ease; margin-bottom: 0.5rem;
        }
        .nav-link:hover, .nav-link.active { background: rgba(255,255,255,0.1); }

        .sidebar-toggle {
            position: fixed; top: 1rem; left: 1rem; background: #00bfa6; border: none;
            color: white; border-radius: 10px; padding: 0.7rem 1rem; cursor: pointer; z-index: 1100;
            display: none;
        }

        /* MAIN */
        .main-content {
            flex: 1; width: 100%; height: 100vh; overflow-y: auto;
            padding: 2rem 2.5rem; background: #fff; display: flex; flex-direction: column;
        }
        .page-header {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 2rem; border-bottom: 2px solid #ecf0f1; padding-bottom: 1rem;
        }
        .page-title { font-size: 1.6rem; font-weight: 700; }
        .page-subtitle { color: #7f8c8d; font-size: 0.95rem; margin-top: 0.3rem; }

        /* STAT CARDS */
        .stats-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem; margin-bottom: 2.5rem;
        }
        .stat-card {
            background: #fff; border: 1px solid #ecf0f1; border-radius: 16px;
            padding: 1.5rem; box-shadow: 0 4px 14px rgba(0,0,0,0.05);
            display: flex; align-items: center; gap: 1rem; transition: transform 0.25s ease;
        }
        .stat-card:hover { transform: translateY(-5px); }
        .stat-icon {
            width: 56px; height: 56px; border-radius: 14px; display: flex;
            align-items: center; justify-content: center; font-size: 1.6rem; flex-shrink: 0;
        }
        .stat-info .num { font-size: 1.8rem; font-weight: 700; line-height: 1; }
        .stat-info .label { color: #7f8c8d; font-size: 0.9rem; margin-top: 0.3rem; }

        .c-patients   { background: #e6f3f3; color: #0A7373; }
        .c-doctors    { background: #e8f0fe; color: #1a73e8; }
        .c-staff      { background: #fef3e6; color: #E07856; }
        .c-depts      { background: #f0e6fe; color: #7b3fe4; }
        .c-specs      { background: #e6fef0; color: #10a35a; }
        .c-appts      { background: #fee6ee; color: #d6336c; }

        /* QUICK ACTIONS */
        .section-title { font-size: 1.15rem; font-weight: 700; margin-bottom: 1.2rem; }
        .actions-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.2rem;
        }
        .action-card {
            display: flex; align-items: center; gap: 1rem; text-decoration: none;
            background: #f9fafb; border: 1px solid #ecf0f1; border-radius: 14px;
            padding: 1.2rem 1.4rem; color: #2c3e50; transition: all 0.25s ease;
        }
        .action-card:hover { background: #00bfa6; color: #fff; border-color: #00bfa6; }
        .action-card .a-icon { font-size: 1.5rem; }
        .action-card .a-text strong { display: block; font-size: 1rem; }
        .action-card .a-text small { opacity: 0.8; font-size: 0.82rem; }

        .alert {
            background: #fdecea; color: #c0392b; padding: 1rem 1.2rem;
            border-radius: 10px; margin-bottom: 1.5rem;
        }

        @media (max-width: 1024px) {
            .sidebar { position: fixed; left: 0; top: 0; height: 100%; z-index: 1001; transform: translateX(-100%); }
            .sidebar.active { transform: translateX(0); }
            .sidebar-toggle { display: block; }
            .main-content { padding: 1.5rem; }
        }
    </style>
</head>
<body>
<button class="sidebar-toggle" id="sidebarToggle">☰</button>

<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />

    <main class="main-content" id="mainContent">
        <header class="page-header">
            <div>
                <h1 class="page-title">🛠️ Espace Administrateur</h1>
                <p class="page-subtitle">
                    Bienvenue <c:out value="${sessionScope.user.firstName}" default="Admin"/>,
                    voici une vue d'ensemble de la clinique.
                </p>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="nav-link"
               style="background:#E07856; color:#fff;">🔓 Déconnexion</a>
        </header>

        <c:if test="${not empty error}">
            <div class="alert">${error}</div>
        </c:if>

        <!-- STATISTIQUES -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon c-patients">👥</div>
                <div class="stat-info">
                    <div class="num">${totalPatients}</div>
                    <div class="label">Patients</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon c-doctors">🩺</div>
                <div class="stat-info">
                    <div class="num">${totalDoctors}</div>
                    <div class="label">Médecins</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon c-staff">👨‍⚕️</div>
                <div class="stat-info">
                    <div class="num">${totalStaff}</div>
                    <div class="label">Personnel</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon c-depts">🏥</div>
                <div class="stat-info">
                    <div class="num">${totalDepartments}</div>
                    <div class="label">Départements</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon c-specs">🧬</div>
                <div class="stat-info">
                    <div class="num">${totalSpecialities}</div>
                    <div class="label">Spécialités</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon c-appts">📅</div>
                <div class="stat-info">
                    <div class="num">${totalAppointments}</div>
                    <div class="label">Rendez-vous</div>
                </div>
            </div>
        </div>

        <!-- ACTIONS DE GESTION -->
        <h2 class="section-title">Gestion</h2>
        <div class="actions-grid">
            <a class="action-card" href="${pageContext.request.contextPath}/patient">
                <span class="a-icon">👥</span>
                <span class="a-text"><strong>Patients</strong><small>Gérer les patients</small></span>
            </a>
            <a class="action-card" href="${pageContext.request.contextPath}/doctor">
                <span class="a-icon">🩺</span>
                <span class="a-text"><strong>Médecins</strong><small>Gérer les médecins</small></span>
            </a>
            <a class="action-card" href="${pageContext.request.contextPath}/staff">
                <span class="a-icon">👨‍⚕️</span>
                <span class="a-text"><strong>Personnel</strong><small>Gérer le personnel</small></span>
            </a>
            <a class="action-card" href="${pageContext.request.contextPath}/department">
                <span class="a-icon">🏥</span>
                <span class="a-text"><strong>Départements</strong><small>Gérer les départements</small></span>
            </a>
            <a class="action-card" href="${pageContext.request.contextPath}/speciality">
                <span class="a-icon">🧬</span>
                <span class="a-text"><strong>Spécialités</strong><small>Gérer les spécialités</small></span>
            </a>
            <a class="action-card" href="${pageContext.request.contextPath}/appointment">
                <span class="a-icon">📅</span>
                <span class="a-text"><strong>Rendez-vous</strong><small>Consulter les rendez-vous</small></span>
            </a>
        </div>
    </main>
</div>

<script>
    (function () {
        const sidebar = document.getElementById('sidebar');
        const toggle = document.getElementById('sidebarToggle');
        if (toggle && sidebar) {
            toggle.addEventListener('click', () => sidebar.classList.toggle('active'));
        }
    })();
</script>
</body>
</html>
