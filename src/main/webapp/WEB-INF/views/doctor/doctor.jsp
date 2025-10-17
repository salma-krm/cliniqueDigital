<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Liste des Docteurs</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        /* --- Reset & Dashboard CSS --- */
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Inter', 'Segoe UI', sans-serif; }
        body { background:#f8f9fc; color:#1e293b; display:flex; height:100vh; overflow:hidden; }
        .dashboard-container { display:flex; width:100%; height:100vh; }
        .sidebar { width:280px; background:linear-gradient(180deg,#2c3e50 0%,#34495e 100%); color:white; padding:2rem 1rem; flex-shrink:0; box-shadow:4px 0 20px rgba(0,0,0,0.1); }
        .sidebar-brand { display:flex; align-items:center; justify-content:center; font-size:1.6rem; font-weight:800; color:white; text-decoration:none; margin-bottom:2.5rem; }
        .sidebar-brand span { color:#00bfa6; margin-left:0.3rem; }
        .nav-link { display:flex; align-items:center; padding:0.9rem 1.2rem; color:rgba(255,255,255,0.9); text-decoration:none; border-radius:12px; margin-bottom:0.6rem; transition:all 0.3s ease; font-weight:500; }
        .nav-link:hover { background:rgba(255,255,255,0.15); transform:translateX(4px); }
        .nav-link.active { background:rgba(255,255,255,0.2); box-shadow:0 4px 12px rgba(0,0,0,0.1); }
        .sidebar-toggle { position:fixed; top:1.5rem; left:1.5rem; background:#00bfa6; border:none; color:white; border-radius:12px; padding:0.8rem 1.1rem; cursor:pointer; z-index:1100; box-shadow:0 4px 12px rgba(0,191,166,0.3); transition:all 0.3s; }
        .sidebar-toggle:hover { background:#009e8b; transform:scale(1.05); }
        .main-content { flex:1; width:100%; height:100vh; margin-left:0; padding:2.5rem; overflow-y:auto; background:#fff; display:flex; flex-direction:column; }
        .page-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:2.5rem; padding-bottom:1.5rem; border-bottom:3px solid #ecf0f1; }
        .page-title { font-size:2rem; font-weight:800; color:#2c3e50; display:flex; align-items:center; gap:0.5rem; }
        table { width:100%; border-collapse:separate; border-spacing:0; background:white; border-radius:16px; overflow:hidden; box-shadow:0 8px 24px rgba(0,0,0,0.08); }
        th, td { padding:1.2rem 1rem; text-align:left; }
        th { background:#f0f0f0; color:#2c3e50; font-weight:700; text-transform:uppercase; font-size:0.85rem; letter-spacing:0.5px; }
        td { border-bottom:1px solid #ddd; }
        tbody tr { transition:all 0.2s ease; }
        tbody tr:hover { background:#f8f9fa; transform:scale(1.01); }
        tbody tr:last-child td { border-bottom:none; }
        .action-btn { background:none; border:none; cursor:pointer; font-size:1.3rem; margin-right:0.6rem; transition:all 0.2s; padding:0.3rem; border-radius:8px; }
        .action-btn.edit { color:#00bfa6; }
        .action-btn.delete { color:#e74c3c; }
        .action-btn:hover { transform:scale(1.2); opacity:0.8; background:rgba(0,0,0,0.05); }
        a.btn { background:#00bfa6; color:white; padding:0.8rem 1.5rem; border-radius:12px; text-decoration:none; font-weight:600; box-shadow:0 4px 12px rgba(0,191,166,0.3); transition:all 0.3s; display:inline-flex; align-items:center; gap:0.5rem; }
        a.btn:hover { transform:translateY(-2px); box-shadow:0 6px 20px rgba(0,191,166,0.4); background:#009e8b; }

        /* --- Modal CSS --- */
        .modal { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.6); backdrop-filter:blur(4px); justify-content:center; align-items:center; z-index:2000; animation:fadeIn 0.3s ease; }
        @keyframes fadeIn { from { opacity:0; } to { opacity:1; } }
        .modal-content { background:#fff; padding:2.5rem; border-radius:20px; width:500px; max-width:90%; max-height:90vh; overflow-y:auto; position:relative; box-shadow:0 20px 60px rgba(0,0,0,0.3); animation:slideUp 0.3s ease; }
        @keyframes slideUp { from { transform:translateY(30px); opacity:0; } to { transform:translateY(0); opacity:1; } }
        .modal-header { font-weight:800; font-size:1.5rem; margin-bottom:1.5rem; color:#2c3e50; }
        .modal-close { position:absolute; top:1rem; right:1rem; cursor:pointer; font-weight:bold; font-size:1.5rem; color:#94a3b8; width:32px; height:32px; display:flex; align-items:center; justify-content:center; border-radius:50%; transition:all 0.2s; }
        .modal-close:hover { color:#1e293b; background:#f1f5f9; }
        .form-group { margin-bottom:1.2rem; }
        .form-group label { display:block; margin-bottom:0.5rem; font-weight:600; color:#475569; font-size:0.9rem; }
        .form-group input, .form-group textarea, .form-group select { width:100%; padding:0.8rem 1rem; border:2px solid #e2e8f0; border-radius:10px; font-size:1rem; transition:all 0.3s; }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus { outline:none; border-color:#00bfa6; box-shadow:0 0 0 3px rgba(0,191,166,0.1); }
        .form-group textarea { resize:vertical; min-height:80px; }
        .modal-footer { margin-top:2rem; display:flex; gap:1rem; justify-content:flex-end; }
        .btn-cancel { background:#e2e8f0; color:#475569; border:none; padding:0.8rem 1.5rem; border-radius:10px; cursor:pointer; font-weight:600; transition:all 0.2s; }
        .btn-cancel:hover { background:#cbd5e1; transform:translateY(-1px); }
        .btn-save { background:#00bfa6; color:#fff; border:none; padding:0.8rem 1.5rem; border-radius:10px; cursor:pointer; font-weight:600; box-shadow:0 4px 12px rgba(0,191,166,0.3); transition:all 0.2s; }
        .btn-save:hover { transform:translateY(-2px); box-shadow:0 6px 16px rgba(0,191,166,0.4); background:#009e8b; }

        /* --- Responsive Design --- */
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
            .page-header { flex-direction:column; align-items:flex-start; gap:1rem; }
            .page-title { font-size:1.5rem; }
            a.btn { width:100%; justify-content:center; }
            table { font-size:0.85rem; }
            th, td { padding:0.7rem 0.5rem; }
            th { font-size:0.75rem; }
            .action-btn { font-size:1.1rem; margin-right:0.3rem; }
            .modal-content { width:95%; max-width:95%; padding:1.5rem; }
            .modal-header { font-size:1.3rem; }
            .form-group input, .form-group textarea, .form-group select { padding:0.7rem 0.9rem; }
            .modal-footer { flex-direction:column; }
            .btn-cancel, .btn-save { width:100%; justify-content:center; }
        }

        @media (max-width: 480px) {
            .main-content { padding:1rem; }
            .page-title { font-size:1.3rem; }
            table { display:block; overflow-x:auto; -webkit-overflow-scrolling:touch; }
            table thead { display:none; }
            table tbody { display:block; }
            table tr { display:block; margin-bottom:1rem; border:2px solid #ddd; border-radius:12px; padding:1rem; background:white; }
            table td { display:flex; justify-content:space-between; padding:0.6rem 0; border:none; }
            table td:before { content:attr(data-label); font-weight:700; color:#475569; min-width:100px; }
            table td:last-child { border-top:1px solid #ddd; margin-top:0.5rem; padding-top:1rem; }
            .modal-content { padding:1.2rem; border-radius:16px; }
            .modal-close { top:0.7rem; right:0.7rem; }
        }

        .overlay { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); z-index:999; }
        .overlay.active { display:block; }

        .alert { padding:1rem 1.5rem; border-radius:12px; margin-bottom:1.5rem; font-weight:600; }
        .alert-success { background:#d1f2eb; color:#0f5132; border:2px solid #a3e4d7; }
        .alert-error { background:#f8d7da; color:#842029; border:2px solid #f1aeb5; }
    </style>
</head>
<body>
<button class="sidebar-toggle" id="sidebarToggle">☰</button>
<div class="overlay" id="overlay"></div>

<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />
    <main class="main-content">
        <header class="page-header">
            <h1 class="page-title">👨‍⚕️ Liste des Docteurs</h1>
            <button class="btn" onclick="openCreateModal()">➕ Ajouter un Docteur</button>
        </header>

        <c:if test="${not empty sessionScope.success}">
            <div class="alert alert-success">${sessionScope.success}</div>
            <c:remove var="success" scope="session"/>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Titre</th>
                <th>Nom Complet</th>
                <th>Email</th>
                <th>Matricule</th>
                <th>Spécialité</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="doc" items="${doctors}">
                <tr data-id="${doc.id}"
                    data-firstname="${doc.firstName}"
                    data-lastname="${doc.lastName}"
                    data-email="${doc.email}"
                    data-registration="${doc.registration}"
                    data-title="${doc.title}"
                    data-speciality="${doc.specialityId}"
                    data-speciality-name="${doc.specialityName}">
                    <td data-label="ID">${doc.id}</td>
                    <td data-label="Titre">${doc.title}</td>
                    <td data-label="Nom Complet">${doc.firstName} ${doc.lastName}</td>
                    <td data-label="Email">${doc.email}</td>
                    <td data-label="Matricule">${doc.registration}</td>
                    <td data-label="Spécialité">${doc.specialityName}</td>
                    <td data-label="Actions">
                        <button class="action-btn edit" onclick="openEditModal(this)" title="Modifier">✏️</button>
                        <button class="action-btn delete" onclick="openDeleteModal(this)" title="Supprimer">🗑️</button>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </main>
</div>

<!-- Create Modal -->
<div id="createModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('createModal')">&times;</span>
        <div class="modal-header">➕ Créer un Docteur</div>
        <form id="createForm" method="post" action="${pageContext.request.contextPath}/doctor/create">
            <div class="form-group">
                <label>Titre :</label>
                <select name="title" required>
                    <option value="">Sélectionner un titre</option>
                    <option value="Dr.">Dr.</option>
                    <option value="Prof.">Prof.</option>
                    <option value="Pr.">Pr.</option>
                </select>
            </div>
            <div class="form-group">
                <label>Prénom :</label>
                <input type="text" name="firstName" required>
            </div>
            <div class="form-group">
                <label>Nom :</label>
                <input type="text" name="lastName" required>
            </div>
            <div class="form-group">
                <label>Email :</label>
                <input type="email" name="email" required>
            </div>
            <div class="form-group">
                <label>Mot de passe :</label>
                <input type="password" name="password" required>
            </div>
            <div class="form-group">
                <label>Matricule :</label>
                <input type="text" name="registration" required>
            </div>
            <div class="form-group">
                <label>Spécialité :</label>
                <select name="specialityId" required>
                    <option value="">Sélectionner une spécialité</option>
                    <c:forEach var="sp" items="${specialities}">
                        <option value="${sp.id}">${sp.name}</option>
                    </c:forEach>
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
        <div class="modal-header">✏️ Modifier Docteur</div>
        <form id="editForm" method="post" action="${pageContext.request.contextPath}/doctor/update">
            <input type="hidden" name="id" id="editId">
            <div class="form-group">
                <label>Titre :</label>
                <select name="title" id="editTitle" required>
                    <option value="">Sélectionner un titre</option>
                    <option value="Dr.">Dr.</option>
                    <option value="Prof.">Prof.</option>
                    <option value="Pr.">Pr.</option>
                </select>
            </div>
            <div class="form-group">
                <label>Prénom :</label>
                <input type="text" name="firstName" id="editFirstName" required>
            </div>
            <div class="form-group">
                <label>Nom :</label>
                <input type="text" name="lastName" id="editLastName" required>
            </div>
            <div class="form-group">
                <label>Email :</label>
                <input type="email" name="email" id="editEmail" required>
            </div>
            <div class="form-group">
                <label>Matricule :</label>
                <input type="text" name="registration" id="editRegistration" required>
            </div>
            <div class="form-group">
                <label>Mot de passe (laisser vide pour garder l'actuel) :</label>
                <input type="password" name="password" id="editPassword">
            </div>
            <div class="form-group">
                <label>Spécialité :</label>
                <select name="specialityId" id="editSpeciality" required>
                    <option value="">Sélectionner une spécialité</option>
                    <c:forEach var="sp" items="${specialities}">
                        <option value="${sp.id}">${sp.name}</option>
                    </c:forEach>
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
        <div class="modal-header">🗑️ Supprimer Docteur</div>
        <p style="margin-bottom:1.5rem; color:#475569; font-size:1.1rem;">Voulez-vous vraiment supprimer ce docteur ?</p>
        <form id="deleteForm" method="post" action="${pageContext.request.contextPath}/doctor/delete">
            <input type="hidden" name="id" id="deleteId">
            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeModal('deleteModal')">Annuler</button>
                <button type="submit" class="btn-save" style="background:#e74c3c;">🗑️ Supprimer</button>
            </div>
        </form>
    </div>
</div>

<script>
    const sidebar = document.getElementById('sidebar');
    const sidebarToggle = document.getElementById('sidebarToggle');
    const overlay = document.getElementById('overlay');

    sidebarToggle.addEventListener('click', () => {
        sidebar.classList.toggle('active');
        overlay.classList.toggle('active');
    });

    overlay.addEventListener('click', () => {
        sidebar.classList.remove('active');
        overlay.classList.remove('active');
    });

    function openCreateModal() {
        document.getElementById('createModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }

    function openEditModal(btn) {
        const tr = btn.closest('tr');
        document.getElementById('editId').value = tr.dataset.id;
        document.getElementById('editFirstName').value = tr.dataset.firstname;
        document.getElementById('editLastName').value = tr.dataset.lastname;
        document.getElementById('editEmail').value = tr.dataset.email;
        document.getElementById('editRegistration').value = tr.dataset.registration;
        document.getElementById('editTitle').value = tr.dataset.title;
        document.getElementById('editSpeciality').value = tr.dataset.speciality;
        document.getElementById('editPassword').value = '';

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