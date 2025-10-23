<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- Sidebar Toggle Button -->
<button class="sidebar-toggle" id="sidebarToggle">☰</button>
<div class="overlay" id="overlay"></div>

<!-- Sidebar -->
<aside class="sidebar" id="sidebar">
    <a href="${pageContext.request.contextPath}/" class="sidebar-brand">
        Kaoutar<span>Care</span>
    </a>

    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/dashboard"
           class="nav-link ${pageContext.request.servletPath.contains('/dashboard') ? 'active' : ''}">
            🏠 Tableau de bord
        </a>

        <a href="${pageContext.request.contextPath}/patient"
           class="nav-link ${pageContext.request.servletPath.contains('/patient') ? 'active' : ''}">
            👥 Patients
        </a>

        <a href="${pageContext.request.contextPath}/staff"
           class="nav-link ${pageContext.request.servletPath.contains('/staff') ? 'active' : ''}">
            👨‍⚕️ Personnel
        </a>

        <a href="${pageContext.request.contextPath}/speciality"
           class="nav-link ${pageContext.request.servletPath.contains('/speciality') ? 'active' : ''}">
            🩺 Spécialités
        </a>

        <a href="${pageContext.request.contextPath}/department"
           class="nav-link ${pageContext.request.servletPath.contains('/department') ? 'active' : ''}">
            🏥 Départements
        </a>

        <!-- 🔹 Logout link -->
        <a href="${pageContext.request.contextPath}/logout" class="nav-link">
            🔓 Déconnexion
        </a>
    </nav>
</aside>

<!-- Sidebar Script -->
<script>
    (function() {
        const sidebar = document.getElementById('sidebar');
        const sidebarToggle = document.getElementById('sidebarToggle');
        const overlay = document.getElementById('overlay');

        if (sidebarToggle && sidebar && overlay) {
            sidebarToggle.addEventListener('click', () => {
                sidebar.classList.toggle('active');
                overlay.classList.toggle('active');
            });

            overlay.addEventListener('click', () => {
                sidebar.classList.remove('active');
                overlay.classList.remove('active');
            });
        }
    })();
</script>
