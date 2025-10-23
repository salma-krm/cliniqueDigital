<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mes rendez-vous</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }

        body {
            font-family:'Inter', sans-serif;
            background:#FAF8F5;
            min-height:100vh;
            padding:2rem 1rem;
            color:#2D2D2D;
        }

        .container { max-width:1200px; margin:0 auto; }

        .page-header { text-align:center; margin-bottom:2rem; color:#2D2D2D; }
        .page-header h2 { font-size:2.5rem; margin-bottom:0.5rem; }
        .page-header p { font-size:1.1rem; color:#6B7280; }

        .alert { padding:1rem 1.5rem; border-radius:12px; margin-bottom:1.5rem; font-weight:500; }
        .alert-success { background:#E6F3F3; color:#0A7373; border:1px solid #0A7373; }
        .alert-error { background:#FEE2E2; color:#DC2626; border:1px solid #DC2626; }

        .table-card { background:#FFF; border-radius:16px; padding:1.5rem; box-shadow:0 10px 30px rgba(0,0,0,0.1); overflow-x:auto; }

        table { width:100%; border-collapse:collapse; }
        thead { background:#0A7373; }
        th { color:#FFF; padding:1rem; text-align:left; font-weight:600; font-size:0.9rem; }
        td { padding:1rem; border-bottom:1px solid #E5E7EB; font-size:0.9rem; color:#2D2D2D; }

        .doctor-name { font-weight:600; }
        .speciality { display:inline-block; padding:0.3rem 0.8rem; background:#E6F3F3; color:#0A7373; border-radius:12px; font-size:0.85rem; }

        .status {
            display:inline-flex;
            align-items:center;
            gap:0.3rem;
            padding:0.4rem 0.8rem;
            border-radius:20px;
            font-size:0.85rem;
            font-weight:600;
        }
        .status.PLANNED { background:#CFE8FF; color:#2563EB; }
        .status.DONE { background:#D1FAE5; color:#059669; }
        .status.CANCELLED { background:#FECACA; color:#B91C1C; }

        .action-cell { text-align:center; }
        .btn-icon { background:none; border:none; cursor:pointer; padding:0.5rem; border-radius:10px; font-size:1.2rem; }
        .btn-cancel-icon { background:#EF4444; color:#FFF; }
        .btn-cancel-icon:hover { transform:scale(1.1); }

        .btn-icon.disabled { opacity:0.3; cursor:not-allowed; background:#CBD5E1; }

        .modal { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); align-items:center; justify-content:center; }
        .modal.active { display:flex; }
        .modal-content { background:white; border-radius:16px; padding:2rem; max-width:400px; width:90%; text-align:center; }
        .modal-actions { display:flex; gap:1rem; margin-top:1.5rem; }
        .btn { padding:0.7rem 1.5rem; border-radius:12px; border:none; cursor:pointer; font-weight:600; }
        .btn-confirm { background:#EF4444; color:white; }
        .btn-secondary { background:#E5E7EB; color:#2D2D2D; }

        .empty-state { background:white; border-radius:16px; padding:4rem 2rem; text-align:center; box-shadow:0 10px 30px rgba(0,0,0,0.1); }
        .empty-state a { background:#0A7373; color:white; padding:1rem 2rem; border-radius:12px; text-decoration:none; }
    </style>
</head>
<body>
<header class="site-header" role="banner">

</header>

<div class="container">
    <div class="page-header">
        <h2>Mes Rendez-vous</h2>
        <p>Gérez tous vos rendez-vous médicaux</p>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>

    <c:choose>
        <c:when test="${empty appointments}">
            <div class="empty-state">
                <div style="font-size:5rem;">📅</div>
                <h3>Aucun rendez-vous</h3>
                <p>Vous n'avez pas encore de rendez-vous planifié</p>
                <a href="${pageContext.request.contextPath}/availability/search">Rechercher un médecin</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-card">
                <table>
                    <thead>
                    <tr>
                        <th>Docteur</th>
                        <th>Spécialité</th>
                        <th>Date</th>
                        <th>Horaire</th>
                        <th>Statut</th>
                        <th style="text-align:center;">Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="a" items="${appointments}">
                        <c:set var="startStr" value="${a.startAt}" />
                        <c:set var="endStr" value="${a.endAt}" />
                        <c:set var="startDate" value="${fn:substringBefore(startStr,'T')}" />
                        <c:set var="startTime" value="${fn:substringAfter(startStr,'T')}" />
                        <c:set var="endTime" value="${fn:substringAfter(endStr,'T')}" />

                        <tr>
                            <td><span class="doctor-name">Dr. ${a.doctor.firstName} ${a.doctor.lastName}</span></td>
                            <td><span class="speciality">${a.doctor.speciality.name}</span></td>
                            <td>${startDate}</td>
                            <td>${startTime} - ${endTime}</td>
                            <td><span class="status ${a.status}">
                                <c:choose>
                                    <c:when test="${a.status == 'DONE'}">Terminé</c:when>
                                    <c:when test="${a.status == 'CANCELLED'}">Annulé</c:when>
                                    <c:when test="${a.status == 'PLANNED'}">Planifié</c:when>
                                </c:choose>
                            </span></td>
                            <td class="action-cell">
                                <c:choose>
                                    <c:when test="${a.status == 'PLANNED'}">
                                        <button class="btn-icon btn-cancel-icon" onclick="showCancelModal(${a.id})">Annuler</button>
                                    </c:when>
                                    <c:otherwise>
                                        <button class="btn-icon disabled" disabled>Annuler</button>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>

    <a href="${pageContext.request.contextPath}/patient/dashboard" style="display:inline-block; margin-top:1.5rem; color:#0A7373; text-decoration:none;">Retour au tableau de bord</a>
</div>

<!-- Modal -->
<div id="cancelModal" class="modal">
    <div class="modal-content">
        <h3>Confirmer l'annulation</h3>
        <p>Êtes-vous sûr de vouloir annuler ce rendez-vous ?</p>
        <div class="modal-actions">
            <button class="btn btn-secondary" onclick="hideCancelModal()">Non, garder</button>
            <button class="btn btn-confirm" onclick="confirmCancel()">Oui, annuler</button>
        </div>
    </div>
</div>

<script>
    let appointmentToCancel = null;
    function showCancelModal(id){
        appointmentToCancel = id;
        document.getElementById('cancelModal').classList.add('active');
    }
    function hideCancelModal(){
        appointmentToCancel = null;
        document.getElementById('cancelModal').classList.remove('active');
    }
    function confirmCancel(){
        if(appointmentToCancel){
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/appointment/cancel';
            const input = document.createElement('input');
            input.type = 'hidden';
            input.name = 'appointmentId';
            input.value = appointmentToCancel;
            form.appendChild(input);
            document.body.appendChild(form);
            form.submit();
        }
    }
</script>
</body>
</html>
