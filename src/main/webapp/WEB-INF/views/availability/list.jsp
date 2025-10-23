<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Clinique Digitale — Mes Disponibilités</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Inter', 'Segoe UI', sans-serif; }
        body { background:#f8f9fc; color:#1e293b; display:flex; min-height:100vh; overflow-x:hidden; }

        .dashboard-container { display:flex; width:100%; min-height:100vh; }

        /* Sidebar */
        .sidebar { width:280px; background:linear-gradient(180deg,#2c3e50 0%,#34495e 100%); color:white; padding:2rem 1rem; flex-shrink:0; box-shadow:4px 0 30px rgba(0,0,0,0.2); position:relative; z-index:100; }
        .sidebar-brand { display:flex; align-items:center; justify-content:center; font-size:1.6rem; font-weight:800; color:white; text-decoration:none; margin-bottom:2.5rem; }
        .sidebar-brand span { color:#00bfa6; margin-left:0.3rem; }
        .nav-link { display:flex; align-items:center; padding:0.9rem 1.2rem; color:rgba(255,255,255,0.9); text-decoration:none; border-radius:12px; margin-bottom:0.6rem; transition:all 0.3s ease; font-weight:500; }
        .nav-link:hover { background:rgba(255,255,255,0.15); transform:translateX(4px); }
        .nav-link.active { background:rgba(0,191,166,0.3); box-shadow:0 4px 12px rgba(0,191,166,0.2); }

        .sidebar-toggle { position:fixed; top:1.5rem; left:1.5rem; background:#00bfa6; border:none; color:white; border-radius:12px; padding:0.8rem 1.1rem; cursor:pointer; z-index:1100; box-shadow:0 4px 12px rgba(0,191,166,0.4); transition:all 0.3s; display:none; }
        .sidebar-toggle:hover { background:#009e8b; transform:scale(1.05); }

        /* Main Content */
        .main-content { flex:1; width:100%; min-height:100vh; padding:2.5rem; overflow-y:auto; background:#fff; display:flex; flex-direction:column; }

        /* Header */
        .page-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:2.5rem; padding:2rem; background:linear-gradient(135deg, #00bfa6 0%, #00897b 100%); border-radius:20px; box-shadow:0 10px 30px rgba(0,191,166,0.3); }
        .page-title { font-size:2rem; font-weight:800; color:white; display:flex; align-items:center; gap:0.5rem; }

        /* Doctor Info Card */
        .doctor-info { background:white; padding:1.5rem; border-radius:16px; margin-bottom:2rem; box-shadow:0 4px 20px rgba(0,0,0,0.08); border-left:5px solid #00bfa6; }
        .doctor-info h3 { color:#2c3e50; font-size:1.3rem; margin-bottom:0.5rem; }
        .doctor-info p { color:#64748b; font-size:1rem; }

        /* Alerts */
        .alert { padding:1rem 1.5rem; border-radius:12px; margin-bottom:1.5rem; font-weight:600; animation:slideDown 0.3s ease; }
        .alert-success { background:linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%); color:#065f46; border-left:5px solid #10b981; }
        .alert-error { background:linear-gradient(135deg, #fee2e2 0%, #fecaca 100%); color:#991b1b; border-left:5px solid #ef4444; }
        @keyframes slideDown { from { opacity:0; transform:translateY(-20px); } to { opacity:1; transform:translateY(0); } }

        /* Table Container */
        .table-container { background:white; border-radius:20px; overflow:hidden; box-shadow:0 10px 40px rgba(0,0,0,0.1); }

        table { width:100%; border-collapse:separate; border-spacing:0; background:white; }
        th, td { padding:1.2rem 1rem; text-align:left; }
        th { background:linear-gradient(135deg, #2c3e50 0%, #34495e 100%); color:white; font-weight:700; text-transform:uppercase; font-size:0.85rem; letter-spacing:0.5px; }
        td { border-bottom:1px solid #e5e7eb; }
        tbody tr { transition:all 0.3s ease; }
        tbody tr:hover { background:linear-gradient(90deg, #e8f5f3 0%, #d1f2eb 100%); transform:scale(1.005); box-shadow:0 4px 12px rgba(0,191,166,0.1); }
        tbody tr:last-child td { border-bottom:none; }

        /* Status Badge */
        .status-badge { padding:0.5rem 1rem; border-radius:20px; font-size:0.85rem; font-weight:700; display:inline-block; text-transform:uppercase; letter-spacing:0.5px; }
        .status-available { background:linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%); color:#065f46; border:2px solid #10b981; }
        .status-unavailable { background:linear-gradient(135deg, #fee2e2 0%, #fecaca 100%); color:#991b1b; border:2px solid #ef4444; }

        /* Action Buttons */
        .action-btn { background:none; border:2px solid transparent; cursor:pointer; font-size:1.3rem; margin-right:0.6rem; transition:all 0.3s; padding:0.5rem; border-radius:10px; }
        .action-btn.edit { color:#00bfa6; }
        .action-btn.edit:hover { background:#d1f2eb; border-color:#00bfa6; transform:scale(1.15); }
        .action-btn.delete { color:#ef4444; }
        .action-btn.delete:hover { background:#fee2e2; border-color:#ef4444; transform:scale(1.15); }

        /* Buttons */
        a.btn, .btn { background:linear-gradient(135deg, #00bfa6 0%, #00897b 100%); color:white; padding:0.9rem 1.8rem; border-radius:12px; text-decoration:none; font-weight:700; box-shadow:0 6px 20px rgba(0,191,166,0.4); transition:all 0.3s; display:inline-flex; align-items:center; gap:0.5rem; border:none; cursor:pointer; text-transform:uppercase; letter-spacing:0.5px; }
        a.btn:hover, .btn:hover { transform:translateY(-3px); box-shadow:0 10px 30px rgba(0,191,166,0.5); background:#009e8b; }

        /* Modal */
        .modal { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.7); backdrop-filter:blur(8px); justify-content:center; align-items:center; z-index:2000; animation:fadeIn 0.3s ease; }
        @keyframes fadeIn { from { opacity:0; } to { opacity:1; } }
        .modal-content { background:white; padding:2.5rem; border-radius:24px; width:550px; max-width:90%; max-height:90vh; overflow-y:auto; position:relative; box-shadow:0 25px 70px rgba(0,0,0,0.4); animation:slideUp 0.4s ease; }
        @keyframes slideUp { from { transform:translateY(50px); opacity:0; } to { transform:translateY(0); opacity:1; } }
        .modal-header { font-weight:800; font-size:1.6rem; margin-bottom:1.5rem; color:#2c3e50; background:linear-gradient(135deg, #d1f2eb 0%, #a7f3d0 100%); padding:1rem; border-radius:12px; text-align:center; }
        .modal-close { position:absolute; top:1rem; right:1rem; cursor:pointer; font-weight:bold; font-size:1.8rem; color:#94a3b8; width:36px; height:36px; display:flex; align-items:center; justify-content:center; border-radius:50%; transition:all 0.3s; }
        .modal-close:hover { color:#1e293b; background:#f1f5f9; transform:rotate(90deg); }

        .form-group { margin-bottom:1.3rem; }
        .form-group label { display:block; margin-bottom:0.6rem; font-weight:700; color:#2c3e50; font-size:0.95rem; text-transform:uppercase; letter-spacing:0.3px; }
        .form-group input, .form-group textarea, .form-group select { width:100%; padding:0.9rem 1.1rem; border:2px solid #e2e8f0; border-radius:12px; font-size:1rem; transition:all 0.3s; background:#f8fafc; }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus { outline:none; border-color:#00bfa6; box-shadow:0 0 0 4px rgba(0,191,166,0.15); background:white; }
        .form-group textarea { resize:vertical; min-height:80px; }

        .date-warning { font-size:0.85rem; color:#e67e22; margin-top:0.3rem; display:none; font-weight:600; }

        .modal-footer { margin-top:2rem; display:flex; gap:1rem; justify-content:flex-end; }
        .btn-cancel { background:#e2e8f0; color:#475569; border:2px solid #cbd5e1; padding:0.9rem 1.8rem; border-radius:12px; cursor:pointer; font-weight:700; transition:all 0.3s; text-transform:uppercase; letter-spacing:0.5px; }
        .btn-cancel:hover { background:#cbd5e1; transform:translateY(-2px); box-shadow:0 4px 12px rgba(0,0,0,0.1); }
        .btn-save { background:linear-gradient(135deg, #00bfa6 0%, #00897b 100%); color:#fff; border:none; padding:0.9rem 1.8rem; border-radius:12px; cursor:pointer; font-weight:700; box-shadow:0 6px 20px rgba(0,191,166,0.4); transition:all 0.3s; text-transform:uppercase; letter-spacing:0.5px; }
        .btn-save:hover { transform:translateY(-3px); box-shadow:0 10px 30px rgba(0,191,166,0.5); background:#009e8b; }
        .btn-delete-confirm { background:linear-gradient(135deg, #ef4444 0%, #dc2626 100%); }
        .btn-delete-confirm:hover { box-shadow:0 10px 30px rgba(239,68,68,0.5); }

        /* Empty State */
        .empty-state { text-align:center; padding:4rem 2rem; color:#64748b; }
        .empty-state-icon { font-size:4rem; margin-bottom:1rem; opacity:0.5; }
        .empty-state h3 { font-size:1.5rem; margin-bottom:0.5rem; color:#475569; }

        /* Responsive */
        @media (max-width: 1024px) {
            .sidebar { width:240px; }
            .main-content { padding:2rem; }
            .page-title { font-size:1.7rem; }
        }

        @media (max-width: 768px) {
            .sidebar { position:fixed; left:-280px; top:0; height:100vh; z-index:1000; transition:left 0.3s ease; width:280px; }
            .sidebar.active { left:0; box-shadow:4px 0 20px rgba(0,0,0,0.3); }
            .sidebar-toggle { display:block; }
            .main-content { padding:1.5rem; margin-left:0; }
            .page-header { flex-direction:column; align-items:flex-start; gap:1rem; padding:1.5rem; }
            .page-title { font-size:1.5rem; }
            a.btn, .btn { width:100%; justify-content:center; }
            table { font-size:0.85rem; }
            th, td { padding:0.7rem 0.5rem; }
            th { font-size:0.75rem; }
            .action-btn { font-size:1.1rem; margin-right:0.3rem; }
            .modal-content { width:95%; max-width:95%; padding:1.5rem; }
            .modal-header { font-size:1.3rem; }
            .modal-footer { flex-direction:column; }
            .btn-cancel, .btn-save { width:100%; justify-content:center; }
        }

        @media (max-width: 480px) {
            .main-content { padding:1rem; }
            .page-title { font-size:1.3rem; }
            .table-container { overflow-x:auto; }
            table { display:block; overflow-x:auto; -webkit-overflow-scrolling:touch; }
            table thead { display:none; }
            table tbody { display:block; }
            table tr { display:block; margin-bottom:1rem; border:2px solid #ddd; border-radius:12px; padding:1rem; background:white; }
            table td { display:flex; justify-content:space-between; padding:0.6rem 0; border:none; }
            table td:before { content:attr(data-label); font-weight:700; color:#2c3e50; min-width:100px; }
            table td:last-child { border-top:2px solid #e5e7eb; margin-top:0.5rem; padding-top:1rem; }
        }

        .overlay { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.6); z-index:999; }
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
            <h1 class="page-title">📅 Mes Disponibilités</h1>
            <button class="btn" onclick="openCreateModal()">➕ Nouvelle Disponibilité</button>
        </header>

        <c:if test="${not empty doctor}">
            <div class="doctor-info">
                <h3>👨‍⚕️ Dr. ${doctor.firstName} ${doctor.lastName}</h3>
                <p><strong>Spécialité:</strong> ${doctor.specialityName}</p>
            </div>
        </c:if>

        <c:if test="${not empty sessionScope.success}">
            <div class="alert alert-success">✅ ${sessionScope.success}</div>
            <c:remove var="success" scope="session"/>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">❌ ${error}</div>
        </c:if>

        <div class="table-container">
            <c:choose>
                <c:when test="${empty availabilities}">
                    <div class="empty-state">
                        <div class="empty-state-icon">📭</div>
                        <h3>Aucune disponibilité</h3>
                        <p>Commencez par créer votre première disponibilité</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Date</th>
                            <th>Heure Début</th>
                            <th>Heure Fin</th>
                            <th>Statut</th>
                            <th>Actions</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="avail" items="${availabilities}">
                            <tr data-id="${avail.id}"
                                data-day="${avail.day}"
                                data-starttime="${avail.startTime}"
                                data-endtime="${avail.endTime}"
                                data-status="${avail.status}">
                                <td data-label="ID">#${avail.id}</td>
                                <td data-label="Date">${avail.day}</td>
                                <td data-label="Heure Début">${avail.startTime}</td>
                                <td data-label="Heure Fin">${avail.endTime}</td>
                                <td data-label="Statut">
                                    <span class="status-badge ${avail.status == 'AVAILABLE' ? 'status-available' : 'status-unavailable'}">
                                            ${avail.status == 'AVAILABLE' ? '✓ Disponible' : '✗ Indisponible'}
                                    </span>
                                </td>
                                <td data-label="Actions">
                                    <button class="action-btn edit" onclick="openEditModal(this)" title="Modifier">✏️</button>
                                    <button class="action-btn delete" onclick="openDeleteModal(this)" title="Supprimer">🗑️</button>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>

<!-- Create Modal -->
<div id="createModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('createModal')">&times;</span>
        <div class="modal-header">➕ Créer une Disponibilité</div>
        <form id="createForm" method="post" action="${pageContext.request.contextPath}/availability/create" onsubmit="return validateCreateTimes()">
            <div class="form-group">
                <label>📅 Date</label>
                <input type="date" name="day" id="createDay" required>
                <div id="createDayWarning" class="date-warning">⚠️ Date dans le passé</div>
            </div>
            <div class="form-group">
                <label>🕐 Heure de début</label>
                <input type="time" name="startTime" id="createStartTime" required>
            </div>
            <div class="form-group">
                <label>🕐 Heure de fin</label>
                <input type="time" name="endTime" id="createEndTime" required>
            </div>
            <div class="form-group">
                <label>📊 Statut</label>
                <select name="status" required>
                    <option value="">Sélectionner un statut</option>
                    <option value="AVAILABLE">✓ Disponible</option>
                    <option value="UNAVAILABLE">✗ Indisponible</option>
                </select>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeModal('createModal')">Annuler</button>
                <button type="submit" class="btn-save">💾 Créer</button>
            </div>
        </form>
    </div>
</div>

<!-- Update Modal -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('editModal')">&times;</span>
        <div class="modal-header">✏️ Modifier Disponibilité</div>
        <form id="editForm" method="post" action="${pageContext.request.contextPath}/availability/update" onsubmit="return validateEditTimes()">
            <input type="hidden" name="id" id="editId">
            <div class="form-group">
                <label>📅 Date</label>
                <input type="date" name="day" id="editDay" required>
                <div id="editDayWarning" class="date-warning">⚠️ Date dans le passé</div>
            </div>
            <div class="form-group">
                <label>🕐 Heure de début</label>
                <input type="time" name="startTime" id="editStartTime" required>
            </div>
            <div class="form-group">
                <label>🕐 Heure de fin</label>
                <input type="time" name="endTime" id="editEndTime" required>
            </div>
            <div class="form-group">
                <label>📊 Statut</label>
                <select name="status" id="editStatus" required>
                    <option value="">Sélectionner un statut</option>
                    <option value="AVAILABLE">✓ Disponible</option>
                    <option value="UNAVAILABLE">✗ Indisponible</option>
                </select>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeModal('editModal')">Annuler</button>
                <button type="submit" class="btn-save">💾 Enregistrer</button>
            </div>
        </form>
    </div>
</div>

<!-- Delete Modal -->
<div id="deleteModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('deleteModal')">&times;</span>
        <div class="modal-header">🗑️ Supprimer Disponibilité</div>
        <p style="margin-bottom:1.5rem; color:#64748b; font-size:1.1rem; text-align:center; padding:1rem; background:#fef2f2; border-radius:12px; border:2px solid #fecaca;">
            ⚠️ Voulez-vous vraiment supprimer cette disponibilité ? Cette action est irréversible.
        </p>
        <form id="deleteForm" method="post" action="${pageContext.request.contextPath}/availability/delete">
            <input type="hidden" name="id" id="deleteId">
            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeModal('deleteModal')">Annuler</button>
                <button type="submit" class="btn-save btn-delete-confirm">🗑️ Supprimer</button>
            </div>
        </form>
    </div>
</div>

<script>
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

    function openCreateModal() {
        document.getElementById('createModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }

    function openEditModal(btn) {
        const tr = btn.closest('tr');
        document.getElementById('editId').value = tr.dataset.id;
        document.getElementById('editDay').value = tr.dataset.day;
        document.getElementById('editStartTime').value = tr.dataset.starttime;
        document.getElementById('editEndTime').value = tr.dataset.endtime;
        document.getElementById('editStatus').value = tr.dataset.status;

        checkPastDate('editDay', 'editDayWarning');

        document.getElementById('editModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }

    function openDeleteModal(btn) {
        const tr = btn.closest('tr');
        document.getElementById('deleteId').value = tr.dataset.id;
        document.getElementById('deleteModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }

    function closeModal(id) {
        document.getElementById(id).style.display = 'none';
        document.body.style.overflow = 'auto';
    }

    // Check if date is in the past
    function checkPastDate(inputId, warningId) {
        const input = document.getElementById(inputId);
        const warning = document.getElementById(warningId);
        const today = new Date().toISOString().split('T')[0];

        if (input.value && input.value < today) {
            warning.style.display = 'block';
        } else {
            warning.style.display = 'none';
        }
    }

    // Validate times on create
    function validateCreateTimes() {
        const startTime = document.getElementById('createStartTime').value;
        const endTime = document.getElementById('createEndTime').value;
        const day = document.getElementById('createDay').value;

        if (!day) {
            alert('❌ Veuillez sélectionner une date.');
            return false;
        }

        if (!startTime || !endTime) {
            alert('❌ Veuillez remplir les heures de début et de fin.');
            return false;
        }

        if (endTime <= startTime) {
            alert('❌ L\'heure de fin doit être strictement après l\'heure de début.');
            return false;
        }

        return true;
    }

    // Validate times on edit
    function validateEditTimes() {
        const startTime = document.getElementById('editStartTime').value;
        const endTime = document.getElementById('editEndTime').value;
        const day = document.getElementById('editDay').value;

        if (!day) {
            alert('❌ Veuillez sélectionner une date.');
            return false;
        }

        if (!startTime || !endTime) {
            alert('❌ Veuillez remplir les heures de début et de fin.');
            return false;
        }

        if (endTime <= startTime) {
            alert('❌ L\'heure de fin doit être strictement après l\'heure de début.');
            return false;
        }

        return true;
    }

    // Event listeners for date changes
    const createDay = document.getElementById('createDay');
    createDay.addEventListener('change', () => {
        checkPastDate('createDay', 'createDayWarning');
    });

    const editDay = document.getElementById('editDay');
    editDay.addEventListener('change', () => {
        checkPastDate('editDay', 'editDayWarning');
    });

    // Close modal on backdrop click
    document.querySelectorAll('.modal').forEach(modal => {
        modal.addEventListener('click', (e) => {
            if (e.target === modal) {
                closeModal(modal.id);
            }
        });
    });

    // Close modal on ESC key
    document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape') {
            document.querySelectorAll('.modal').forEach(modal => {
                if (modal.style.display === 'flex') {
                    closeModal(modal.id);
                }
            });
        }
    });
</script>
</body>
</html>