<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    :root {
        --teal: #0A7373;
        --teal-dark: #085858;
        --teal-light: #E6F3F3;
        --charcoal: #2D2D2D;
        --coral: #E07856;
        --coral-dark: #C96543;
        --radius: 8px;
    }

    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
        font-family: 'Inter', sans-serif;
        background: #FAF8F5;
        color: var(--charcoal);
        line-height: 1.7;
        font-size: 16px;
    }

    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 32px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 24px 0;
    }

    .brand {
        font-family: 'Lora', serif;
        font-weight: 600;
        font-size: 24px;
        color: var(--charcoal);
        text-decoration: none;
    }

    nav.primary {
        display: flex;
        gap: 40px;
        align-items: center;
    }

    nav.primary a {
        color: #6B7280;
        text-decoration: none;
        font-weight: 400;
        font-size: 15px;
        transition: color 0.3s;
    }

    nav.primary a:hover { color: var(--charcoal); }

    .header-actions {
        display: flex;
        gap: 16px;
        align-items: center;
    }

    .user-badge {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 8px 16px;
        background: var(--teal-light);
        border-radius: 24px;
    }

    .user-avatar-small {
        width: 32px;
        height: 32px;
        border-radius: 50%;
        background: var(--teal);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: 600;
        font-size: 14px;
    }

    .user-name {
        color: var(--teal-dark);
        font-weight: 500;
        font-size: 14px;
    }

    .btn-logout {
        background: var(--coral);
        color: var(--white);
        padding: 12px 28px;
        border-radius: var(--radius);
        border: none;
        font-weight: 500;
        cursor: pointer;
        text-decoration: none;
        font-size: 15px;
    }

    .btn-logout:hover { background: var(--coral-dark); }

    .mobile-toggle {
        display: none;
        width: 44px;
        height: 44px;
        border-radius: var(--radius);
        border: 1px solid #E5E7EB;
        background: transparent;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        color: var(--charcoal);
    }

    @media (max-width: 768px) {
        nav.primary { display: none; }
        .mobile-toggle { display: flex; }
        .user-badge { display: none; }
    }
</style>

<div class="container nav-wrap">
    <a href="${pageContext.request.contextPath}/patient/dashboard" class="brand">KaoutarCare</a>

    <nav class="primary" role="navigation">
        <a href="${pageContext.request.contextPath}/availability/search">Rechercher</a>
        <a href="${pageContext.request.contextPath}/mes-appointments">Mes rendez-vous</a>
        <a href="#evaluation">Évaluations</a>
        <a href="#statistics">Statistiques</a>
    </nav>

    <div class="header-actions">
        <div class="user-badge">
            <div class="user-avatar-small">
                <c:out value="${sessionScope.user.firstName.substring(0,1)}" default="P"/>
            </div>
            <span class="user-name">
                <c:out value="${sessionScope.user.firstName}" default="Patient"/>
            </span>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Déconnexion</a>

        <button class="mobile-toggle" id="mobileToggle" aria-label="Menu">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M4 6h16M4 12h16M4 18h16" stroke-linecap="round"/>
            </svg>
        </button>
    </div>
</div>
