<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Rendez-vous - Clinique Digitale</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: #f5f7fa;
            min-height: 100vh;
            padding: 2rem;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Header */
        .page-header {
            background: #fff;
            border-radius: 16px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-header h1 {
            font-size: 2rem;
            color: #2c3e50;
        }

        .stats {
            display: flex;
            gap: 2rem;
        }

        .stat-item {
            text-align: center;
        }

        .stat-value {
            font-size: 2rem;
            font-weight: 700;
            color: #667eea;
        }

        .stat-label {
            font-size: 0.85rem;
            color: #6c757d;
            text-transform: uppercase;
        }

        /* Alerts */
        .alert {
            padding: 1rem;
            border-radius: 12px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            animation: slideIn 0.3s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .alert-success {
            background: #d4edda;
            color: #155724;
            border-left: 4px solid #28a745;
        }

        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border-left: 4px solid #dc3545;
        }

        /* Tabs */
        .tabs {
            background: #fff;
            border-radius: 16px;
            padding: 0.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            display: flex;
            gap: 0.5rem;
        }

        .tab {
            flex: 1;
            padding: 1rem;
            border: none;
            background: transparent;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s;
            color: #6c757d;
        }

        .tab.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        /* Appointments Grid */
        .appointments-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
            gap: 1.5rem;
        }

        .appointment-card {
            background: #fff;
            border-radius: 16px;
            padding: 1.5rem;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            transition: all 0.3s;
            border-left: 4px solid #667eea;
        }

        .appointment-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
        }

        .appointment-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 1rem;
        }

        .doctor-name {
            font-size: 1.2rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 0.25rem;
        }

        .specialty {
            color: #6c757d;
            font-size: 0.9rem;
        }

        .status-badge {
            padding: 0.4rem 0.8rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .status-pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-confirmed {
            background: #d4edda;
            color: #155724;
        }

        .status-cancelled {
            background: #f8d7da;
            color: #721c24;
        }

        .status-completed {
            background: #d1ecf1;
            color: #0c5460;
        }

        .appointment-details {
            margin: 1rem 0;
            padding: 1rem;
            background: #f8f9fa;
            border-radius: 12px;
        }

        .detail-row {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.5rem 0;
        }

        .detail-icon {
            font-size: 1.2rem;
        }

        .detail-text {
            color: #495057;
            font-size: 0.95rem;
        }

        .type-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.4rem 0.8rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .type-online {
            background: #e3f2fd;
            color: #1976d2;
        }

        .type-local {
            background: #fff3e0;
            color: #f57c00;
        }

        .appointment-actions {
            display: flex;
            gap: 0.75rem;
            margin-top: 1rem;
        }

        .btn {
            flex: 1;
            padding: 0.75rem;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-size: 0.9rem;
        }

        .btn-cancel {
            background: #f8d7da;
            color: #721c24;
        }

        .btn-cancel:hover {
            background: #f1aeb5;
            transform: translateY(-2px);
        }

        .btn-cancel:disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }

        .empty-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
        }

        .empty-state h3 {
            font-size: 1.5rem;
            color: #2c3e50;
            margin-bottom: 0.5rem;
        }

        .empty-state p {
            color: #6c757d;
            margin-bottom: 1.5rem;
        }

        .btn-primary {
            display: inline-block;
            padding: 1rem 2rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
            text-decoration: none;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(102, 126, 234, 0.4);
        }

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }

            .page-header {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }

            .appointments-grid {
                grid-template-columns: 1fr;
            }

            .tabs {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
<div class="container">

    <!-- HEADER -->
    <div class="page-header">
        <h1>📅 Mes Rendez-vous</h1>
        <div class="stats">
            <div class="stat-item">
                <div class="stat-value">${totalAppointments}</div>
                <div class="stat-label">Total</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">${upcomingAppointments.size()}</div>
                <div class="stat-label">À venir</div>
            </div>
        </div>
    </div>

    <!-- MESSAGES -->
    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success">✅ ${sessionScope.success}</div>
        <c:remove var="success" scope="session"/>
    </c:if>

    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error">❌ ${sessionScope.error}</div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <!-- TABS -->
    <div class="tabs">
        <button class="tab active" onclick="showTab('all')">Tous</button>
        <button class="tab" onclick="showTab('upcoming')">À venir</button>
        <button class="tab" onclick="showTab('past')">Passés</button>
    </div>

    <!-- TOUS LES RENDEZ-VOUS -->
    <div id="allTab" class="tab-content">
        <c:choose>
            <c:when test="${not empty appointments}">
                <div class="appointments-grid">
                    <c:forEach var="appointment" items="${appointments}">
                        <div class="appointment-card">
                            <div class="appointment-header">
                                <div>
                                    <div class="doctor-name">${appointment.doctorName}</div>
                                    <div class="specialty">${appointment.doctorSpecialty}</div>
                                </div>
                                <span class="status-badge status-${appointment.status.name().toLowerCase()}">
                                        ${appointment.statusLabel}
                                </span>
                            </div>

                            <div class="appointment-details">
                                <div class="detail-row">
                                    <span class="detail-icon">📅</span>
                                    <span class="detail-text">${appointment.formattedDate}</span>
                                </div>
                                <div class="detail-row">
                                    <span class="detail-icon">🕐</span>
                                    <span class="detail-text">${appointment.formattedTime}</span>
                                </div>
                                <div class="detail-row">
                                    <span class="detail-icon">
                                        <c:choose>
                                            <c:when test="${appointment.type.name() == 'ONLINE'}">💻</c:when>
                                            <c:otherwise>🏥</c:otherwise>
                                        </c:choose>
                                    </span>
                                    <span class="type-badge type-${appointment.type.name().toLowerCase()}">
                                            ${appointment.typeLabel}
                                    </span>
                                </div>
                            </div>

                            <c:if test="${appointment.status.name() != 'CANCELLED' && appointment.status.name() != 'COMPLETED'}">
                                <div class="appointment-actions">
                                    <form action="${pageContext.request.contextPath}/appointment/cancel"
                                          method="post" style="flex:1;"
                                          onsubmit="return confirm('Êtes-vous sûr de vouloir annuler ce rendez-vous ?');">
                                        <input type="hidden" name="id" value="${appointment.id}">
                                        <button type="submit" class="btn btn-cancel">
                                            🗑️ Annuler
                                        </button>
                                    </form>
                                </div>
                            </c:if>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <div class="empty-icon">📭</div>
                    <h3>Aucun rendez-vous</h3>
                    <p>Vous n'avez pas encore de rendez-vous</p>
                    <a href="${pageContext.request.contextPath}/availability/search" class="btn-primary">
                        🔍 Rechercher un médecin
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- RENDEZ-VOUS À VENIR -->
    <div id="upcomingTab" class="tab-content" style="display:none;">
        <c:choose>
            <c:when test="${not empty upcomingAppointments}">
                <div class="appointments-grid">
                    <c:forEach var="appointment" items="${upcomingAppointments}">
                        <div class="appointment-card">
                            <div class="appointment-header">
                                <div>
                                    <div class="doctor-name">${appointment.doctorName}</div>
                                    <div class="specialty">${appointment.doctorSpecialty}</div>
                                </div>
                                <span class="status-badge status-${appointment.status.name().toLowerCase()}">
                                        ${appointment.statusLabel}
                                </span>
                            </div>

                            <div class="appointment-details">
                                <div class="detail-row">
                                    <span class="detail-icon">📅</span>
                                    <span class="detail-text">${appointment.formattedDate}</span>
                                </div>
                                <div class="detail-row">
                                    <span class="detail-icon">🕐</span>
                                    <span class="detail-text">${appointment.formattedTime}</span>
                                </div>
                                <div class="detail-row">
                                    <span class="detail-icon">
                                        <c:choose>
                                            <c:when test="${appointment.type.name() == 'ONLINE'}">💻</c:when>
                                            <c:otherwise>🏥</c:otherwise>
                                        </c:choose>
                                    </span>
                                    <span class="type-badge type-${appointment.type.name().toLowerCase()}">
                                            ${appointment.typeLabel}
                                    </span>
                                </div>
                            </div>

                            <div class="appointment-actions">
                                <form action="${pageContext.request.contextPath}/appointment/cancel"
                                      method="post" style="flex:1;"
                                      onsubmit="return confirm('Êtes-vous sûr de vouloir annuler ce rendez-vous ?');">
                                    <input type="hidden" name="id" value="${appointment.id}">
                                    <button type="submit" class="btn btn-cancel">
                                        🗑️ Annuler
                                    </button>
                                </form>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <div class="empty-icon">📅</div>
                    <h3>Aucun rendez-vous à venir</h3>
                    <p>Prenez un rendez-vous avec un médecin</p>
                    <a href="${pageContext.request.contextPath}/availability/search" class="btn-primary">
                        🔍 Rechercher un médecin
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- RENDEZ-VOUS PASSÉS -->
    <div id="pastTab" class="tab-content" style="display:none;">
        <c:set var="hasPast" value="false" />
        <div class="appointments-grid">
            <c:forEach var="appointment" items="${appointments}">
                <c:if test="${appointment.startAt.isBefore(now) || appointment.status.name() == 'COMPLETED' || appointment.status.name() == 'CANCELLED'}">
                    <c:set var="hasPast" value="true" />
                    <div class="appointment-card">
                        <div class="appointment-header">
                            <div>
                                <div class="doctor-name">${appointment.doctorName}</div>
                                <div class="specialty">${appointment.doctorSpecialty}</div>
                            </div>
                            <span class="status-badge status-${appointment.status.name().toLowerCase()}">
                                    ${appointment.statusLabel}
                            </span>
                        </div>

                        <div class="appointment-details">
                            <div class="detail-row">
                                <span class="detail-icon">📅</span>
                                <span class="detail-text">${appointment.formattedDate}</span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-icon">🕐</span>
                                <span class="detail-text">${appointment.formattedTime}</span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-icon">
                                    <c:choose>
                                        <c:when test="${appointment.type.name() == 'ONLINE'}">💻</c:when>
                                        <c:otherwise>🏥</c:otherwise>
                                    </c:choose>
                                </span>
                                <span class="type-badge type-${appointment.type.name().toLowerCase()}">
                                        ${appointment.typeLabel}
                                </span>
                            </div>
                        </div>
                    </div>
                </c:if>
            </c:forEach>
        </div>

        <c:if test="${not hasPast}">
            <div class="empty-state">
                <div class="empty-icon">📚</div>
                <h3>Aucun historique</h3>
                <p>Vos rendez-vous passés apparaîtront ici</p>
            </div>
        </c:if>
    </div>

</div>

<script>
    // Gestion des onglets
    function showTab(tabName) {
        // Cacher tous les contenus
        const contents = document.querySelectorAll('.tab-content');
        contents.forEach(content => content.style.display = 'none');

        // Désactiver tous les onglets
        const tabs = document.querySelectorAll('.tab');
        tabs.forEach(tab => tab.classList.remove('active'));

        // Afficher le contenu sélectionné
        let targetTab;
        let targetButton;

        switch(tabName) {
            case 'all':
                targetTab = document.getElementById('allTab');
                targetButton = document.querySelectorAll('.tab')[0];
                break;
            case 'upcoming':
                targetTab = document.getElementById('upcomingTab');
                targetButton = document.querySelectorAll('.tab')[1];
                break;
            case 'past':
                targetTab = document.getElementById('pastTab');
                targetButton = document.querySelectorAll('.tab')[2];
                break;
        }

        if (targetTab && targetButton) {
            targetTab.style.display = 'block';
            targetButton.classList.add('active');
        }
    }

    // Animation d'entrée pour les cartes
    document.addEventListener('DOMContentLoaded', function() {
        const cards = document.querySelectorAll('.appointment-card');
        cards.forEach((card, index) => {
            card.style.opacity = '0';
            card.style.transform = 'translateY(20px)';

            setTimeout(() => {
                card.style.transition = 'all 0.4s ease-out';
                card.style.opacity = '1';
                card.style.transform = 'translateY(0)';
            }, index * 100);
        });
    });
</script>
</body>
</html>