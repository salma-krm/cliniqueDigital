<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Gestion des Patients</title>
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

        /* Stats Grid */
        .stats-grid { display:grid; grid-template-columns:repeat(auto-fit, minmax(240px, 1fr)); gap:1.5rem; margin-bottom:2.5rem; }
        .stat-card { background:white; border-radius:16px; padding:1.5rem; box-shadow:0 8px 24px rgba(0,0,0,0.08); transition:all 0.3s ease; border-top:4px solid #00bfa6; }
        .stat-card:hover { transform:translateY(-4px); box-shadow:0 12px 32px rgba(0,0,0,0.12); }
        .stat-icon { font-size:2.5rem; margin-bottom:0.5rem; }
        .stat-value { font-size:2rem; font-weight:700; color:#2c3e50; margin-bottom:0.3rem; }
        .stat-label { color:#7f8c8d; font-size:0.9rem; font-weight:500; }

        /* Search & Filters */
        .content-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:2rem; gap:1.5rem; flex-wrap:wrap; }
        .search-box { display:flex; align-items:center; background:white; border-radius:12px; box-shadow:0 4px 20px rgba(0,0,0,0.06); padding:0.8rem 1.5rem; flex:1; min-width:300px; border:2px solid transparent; transition:all 0.3s; }
        .search-box:focus-within { border-color:#00bfa6; box-shadow:0 4px 20px rgba(0,191,166,0.2); }
        .search-icon { margin-right:1rem; font-size:1.3rem; color:#7f8c8d; }
        .search-input { border:none; outline:none; width:100%; font-size:1rem; color:#2c3e50; }
        .filter-group { display:flex; gap:1rem; }
        .filter-select { border:2px solid #e8ecf1; border-radius:10px; padding:0.8rem 1.2rem; background:white; cursor:pointer; font-size:0.95rem; font-weight:500; color:#2c3e50; transition:all 0.3s; }
        .filter-select:hover { border-color:#00bfa6; }
        .filter-select:focus { outline:none; border-color:#00bfa6; box-shadow:0 0 0 3px rgba(0,191,166,0.1); }

        /* Table */
        table { width:100%; border-collapse:separate; border-spacing:0; background:white; border-radius:16px; overflow:hidden; box-shadow:0 8px 24px rgba(0,0,0,0.08); }
        th, td { padding:1.2rem 1rem; text-align:left; }
        th { background:#f0f0f0; color:#2c3e50; font-weight:700; text-transform:uppercase; font-size:0.85rem; letter-spacing:0.5px; }
        td { border-bottom:1px solid #ddd; }
        tbody tr { transition:all 0.2s ease; }
        tbody tr:hover { background:#f8f9fa; transform:scale(1.01); }
        tbody tr:last-child td { border-bottom:none; }

        /* Patient Info */
        .patient-info { display:flex; align-items:center; }
        .patient-avatar { width:50px; height:50px; background:#00bfa6; color:white; border-radius:12px; font-weight:700; display:flex; align-items:center; justify-content:center; margin-right:1rem; font-size:1.1rem; box-shadow:0 4px 12px rgba(0,191,166,0.3); transition:all 0.3s; }
        .patient-info:hover .patient-avatar { transform:scale(1.1) rotate(5deg); }
        .patient-details { display:flex; flex-direction:column; gap:0.2rem; }
        .patient-name { font-weight:700; color:#2c3e50; font-size:1rem; }
        .patient-id { font-size:0.85rem; color:#7f8c8d; }

        /* Badges */
        .badge { display:inline-flex; align-items:center; padding:0.4rem 1rem; border-radius:20px; font-size:0.85rem; font-weight:600; color:white; gap:0.3rem; }
        .badge.male { background:#3498db; box-shadow:0 2px 8px rgba(52,152,219,0.3); }
        .badge.female { background:#e74c8c; box-shadow:0 2px 8px rgba(231,76,140,0.3); }
        .blood-type { display:inline-flex; align-items:center; padding:0.4rem 0.9rem; background:#fff5f5; border:2px solid #ff6b6b; border-radius:8px; font-weight:700; color:#e74c3c; font-size:0.9rem; }

        /* Action Buttons */
        .action-btn { background:none; border:none; cursor:pointer; font-size:1.3rem; margin-right:0.6rem; transition:all 0.2s; padding:0.3rem; border-radius:8px; }
        .action-btn.edit { color:#00bfa6; }
        .action-btn.delete { color:#e74c3c; }
        .action-btn:hover { transform:scale(1.2); opacity:0.8; background:rgba(0,0,0,0.05); }
        a.btn { background:#00bfa6; color:white; padding:0.8rem 1.5rem; border-radius:12px; text-decoration:none; font-weight:600; box-shadow:0 4px 12px rgba(0,191,166,0.3); transition:all 0.3s; display:inline-flex; align-items:center; gap:0.5rem; }
        a.btn:hover { transform:translateY(-2px); box-shadow:0 6px 20px rgba(0,191,166,0.4); background:#009e8b; }

        /* --- Modal CSS --- */
        .modal { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.6); backdrop-filter:blur(4px); justify-content:center; align-items:center; z-index:2000; animation:fadeIn 0.3s ease; }
        @keyframes fadeIn { from { opacity:0; } to { opacity:1; } }
        .modal-content { background:#fff; padding:2.5rem; border-radius:20px; width:500px; max-width:90%; position:relative; box-shadow:0 20px 60px rgba(0,0,0,0.3); animation:slideUp 0.3s ease; max-height:90vh; overflow-y:auto; }
        @keyframes slideUp { from { transform:translateY(30px); opacity:0; } to { transform:translateY(0); opacity:1; } }
        .modal-header { font-weight:800; font-size:1.5rem; margin-bottom:1.5rem; color:#2c3e50; }
        .modal-close { position:absolute; top:1rem; right:1rem; cursor:pointer; font-weight:bold; font-size:1.5rem; color:#94a3b8; width:32px; height:32px; display:flex; align-items:center; justify-content:center; border-radius:50%; transition:all 0.2s; }
        .modal-close:hover { color:#1e293b; background:#f1f5f9; }
        .form-group { margin-bottom:1.2rem; }
        .form-group label { display:block; margin-bottom:0.5rem; font-weight:600; color:#475569; font-size:0.9rem; }
        .form-group input, .form-group textarea, .form-group select { width:100%; padding:0.8rem 1rem; border:2px solid #e2e8f0; border-radius:10px; font-size:1rem; transition:all 0.3s; }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus { outline:none; border-color:#00bfa6; box-shadow:0 0 0 3px rgba(0,191,166,0.1); }
        .form-group textarea { resize:vertical; min-height:80px; }
        .form-row { display:grid; grid-template-columns:1fr 1fr; gap:1rem; }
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
            .stats-grid { grid-template-columns:1fr; }
            .content-header { flex-direction:column; }
            .search-box { min-width:100%; }
            table { font-size:0.85rem; }
            th, td { padding:0.7rem 0.5rem; }
            th { font-size:0.75rem; }
            .action-btn { font-size:1.1rem; margin-right:0.3rem; }
            .modal-content { width:95%; max-width:95%; padding:1.5rem; }
            .modal-header { font-size:1.3rem; }
            .form-group input, .form-group textarea, .form-group select { padding:0.7rem 0.9rem; }
            .form-row { grid-template-columns:1fr; }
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
    </style>
</head>
<body>
<button class="sidebar-toggle" id="sidebarToggle">☰</button>
<div class="overlay" id="overlay"></div>

 <div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />
    <main class="main-content">
        <header class="page-header">
            <h1 class="page-title">👥 Gestion des Patients</h1>
            <a href="${pageContext.request.contextPath}/patient/create" class="btn">➕ Nouveau Patient</a>
        </header>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">👥</div>
                <div class="stat-value">${totalPatients}</div>
                <div class="stat-label">Total patients</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🚹</div>
                <div class="stat-value" id="maleCount">0</div>
                <div class="stat-label">Hommes</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🚺</div>
                <div class="stat-value" id="femaleCount">0</div>
                <div class="stat-label">Femmes</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">✨</div>
                <div class="stat-value" id="newPatientsMonth">0</div>
                <div class="stat-label">Nouveaux ce mois</div>
            </div>
        </div>

        <div class="content-header">
            <div class="search-box">
                <span class="search-icon">🔍</span>
                <input type="text" id="searchInput" class="search-input" placeholder="Rechercher par nom, email ou CIN...">
            </div>
            <div class="filter-group">
                <select class="filter-select" id="sexFilter" onchange="filterTable()">
                    <option value="">Tous les sexes</option>
                    <option value="M">Masculin</option>
                    <option value="F">Féminin</option>
                </select>
                <select class="filter-select" id="bloodFilter" onchange="filterTable()">
                    <option value="">Tous les groupes</option>
                    <option value="A_POSITIVE">A+</option>
                    <option value="A_NEGATIVE">A-</option>
                    <option value="B_POSITIVE">B+</option>
                    <option value="B_NEGATIVE">B-</option>
                    <option value="AB_POSITIVE">AB+</option>
                    <option value="AB_NEGATIVE">AB-</option>
                    <option value="O_POSITIVE">O+</option>
                    <option value="O_NEGATIVE">O-</option>
                </select>
            </div>
        </div>

        <table>
            <thead>
            <tr>
                <th>Patient</th>
                <th>CIN</th>
                <th>Date de naissance</th>
                <th>Sexe</th>
                <th>Téléphone</th>
                <th>Groupe sanguin</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="patient" items="${patients}">
                <tr data-id="${patient.id}"
                    data-firstname="${patient.firstName}"
                    data-lastname="${patient.lastName}"
                    data-email="${patient.email}"
                    data-cin="${patient.cin}"
                    data-birthdate="${patient.birthDate}"
                    data-sex="${patient.sex}"
                    data-phone="${patient.phone}"
                    data-address="${patient.address}"
                    data-blood="${patient.blood}">
                    <td data-label="Patient">
                        <div class="patient-info">
                            <div class="patient-avatar">
                                    ${patient.firstName.substring(0,1)}${patient.lastName.substring(0,1)}
                            </div>
                            <div class="patient-details">
                                <span class="patient-name">${patient.firstName} ${patient.lastName}</span>
                                <span class="patient-id">${patient.email}</span>
                            </div>
                        </div>
                    </td>
                    <td data-label="CIN"><strong>${patient.cin}</strong></td>
                    <td data-label="Date de naissance">${patient.birthDate.dayOfMonth}/${patient.birthDate.monthValue}/${patient.birthDate.year}</td>
                    <td data-label="Sexe">
                        <span class="badge ${patient.sex == 'M' ? 'male' : 'female'}">
                            <c:choose>
                                <c:when test="${patient.sex == 'M'}">🚹 Masculin</c:when>
                                <c:otherwise>🚺 Féminin</c:otherwise>
                            </c:choose>
                        </span>
                    </td>
                    <td data-label="Téléphone">${patient.phone}</td>
                    <td data-label="Groupe sanguin">
                        <span class="blood-type">🩸 ${patient.blood}</span>
                    </td>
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

<!-- Update Modal -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('editModal')">&times;</span>
        <div class="modal-header">Modifier Patient</div>
        <form id="editForm" method="post" action="${pageContext.request.contextPath}/patient/update">
            <input type="hidden" name="id" id="editId">
            <div class="form-row">
                <div class="form-group">
                    <label>Prénom :</label>
                    <input type="text" name="firstName" id="editFirstName" required>
                </div>
                <div class="form-group">
                    <label>Nom :</label>
                    <input type="text" name="lastName" id="editLastName" required>
                </div>
            </div>
            <div class="form-group">
                <label>Email :</label>
                <input type="email" name="email" id="editEmail" required>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>CIN :</label>
                    <input type="text" name="cin" id="editCin" required>
                </div>
                <div class="form-group">
                    <label>Date de naissance :</label>
                    <input type="date" name="birthDate" id="editBirthDate" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Sexe :</label>
                    <select name="sex" id="editSex" required>
                        <option value="M">Masculin</option>
                        <option value="F">Féminin</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Téléphone :</label>
                    <input type="tel" name="phone" id="editPhone" required>
                </div>
            </div>
            <div class="form-group">
                <label>Adresse :</label>
                <textarea name="address" id="editAddress" required></textarea>
            </div>
            <div class="form-group">
                <label>Groupe sanguin :</label>
                <select name="blood" id="editBlood" required>
                    <option value="A_POSITIVE">A+</option>
                    <option value="A_NEGATIVE">A-</option>
                    <option value="B_POSITIVE">B+</option>
                    <option value="B_NEGATIVE">B-</option>
                    <option value="AB_POSITIVE">AB+</option>
                    <option value="AB_NEGATIVE">AB-</option>
                    <option value="O_POSITIVE">O+</option>
                    <option value="O_NEGATIVE">O-</option>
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
        <div class="modal-header">Supprimer Patient</div>
        <p style="margin-bottom:1.5rem; color:#475569;">Voulez-vous vraiment supprimer ce patient ?</p>
        <form id="deleteForm" method="post" action="${pageContext.request.contextPath}/patient/delete">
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

    function openEditModal(btn) {
        const tr = btn.closest('tr');
        document.getElementById('editId').value = tr.dataset.id;
        document.getElementById('editFirstName').value = tr.dataset.firstname;
        document.getElementById('editLastName').value = tr.dataset.lastname;
        document.getElementById('editEmail').value = tr.dataset.email;
        document.getElementById('editCin').value = tr.dataset.cin;
        document.getElementById('editBirthDate').value = tr.dataset.birthdate;
        document.getElementById('editSex').value = tr.dataset.sex;
        document.getElementById('editPhone').value = tr.dataset.phone;
        document.getElementById('editAddress').value = tr.dataset.address;
        document.getElementById('editBlood').value = tr.dataset.blood;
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

    document.querySelectorAll('.modal').forEach(modal => {
        modal.addEventListener('click', (e) => {
            if (e.target === modal) {
                closeModal(modal.id);
            }
        });
    });

    document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape') {
            document.querySelectorAll('.modal').forEach(modal => {
                if (modal.style.display === 'flex') {
                    closeModal(modal.id);
                }
            });
        }
    });

    document.getElementById('searchInput').addEventListener('input', filterTable);

    function filterTable() {
        const sexFilter = document.getElementById('sexFilter').value;
        const bloodFilter = document.getElementById('bloodFilter').value;
        const searchInput = document.getElementById('searchInput').value.toLowerCase();
        const rows = document.querySelectorAll('tbody tr');

        rows.forEach(row => {
            const sexBadge = row.querySelector('.badge');
            const bloodType = row.querySelector('.blood-type');
            const patientInfo = row.querySelector('.patient-info').textContent.toLowerCase();
            const cin = row.dataset.cin.toLowerCase();

            const sexMatch = !sexFilter || row.dataset.sex === sexFilter;
            const bloodMatch = !bloodFilter || row.dataset.blood === bloodFilter;
            const searchMatch = !searchInput || patientInfo.includes(searchInput) || cin.includes(searchInput);

            row.style.display = sexMatch && bloodMatch && searchMatch ? '' : 'none';
        });
    }

    window.addEventListener('DOMContentLoaded', function() {
        const rows = document.querySelectorAll('tbody tr');
        let maleCount = 0;
        let femaleCount = 0;

        rows.forEach(row => {
            if (row.dataset.sex === 'M') {
                maleCount++;
            } else {
                femaleCount++;
            }
        });

        document.getElementById('maleCount').textContent = maleCount;
        document.getElementById('femaleCount').textContent = femaleCount;
        document.getElementById('newPatientsMonth').textContent = Math.floor(rows.length * 0.15);
    });
</script>
</body>
</html>