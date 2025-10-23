<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recherche de Disponibilités</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
            min-height: 100vh;
            padding: 2rem 1rem;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Header */
        .page-header {
            text-align: center;
            color: white;
            margin-bottom: 2.5rem;
        }

        .page-header h1 {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .page-header p {
            font-size: 1rem;
            opacity: 0.9;
        }

        /* Alert Messages */
        .alert {
            padding: 1rem 1.5rem;
            border-radius: 12px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            animation: slideIn 0.3s ease;
        }

        .alert-success {
            background: #d1fae5;
            color: #065f46;
            border-left: 4px solid #10b981;
        }

        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            border-left: 4px solid #ef4444;
        }

        @keyframes slideIn {
            from { transform: translateY(-20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        /* Search Card */
        .search-card {
            background: white;
            border-radius: 16px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            margin-bottom: 2rem;
        }

        .search-card h2 {
            color: #2c3e50;
            font-size: 1.4rem;
            margin-bottom: 1.5rem;
            font-weight: 700;
        }

        .search-form {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 1rem;
            align-items: end;
        }

        .form-group label {
            display: block;
            color: #475569;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .form-group input {
            width: 100%;
            padding: 0.875rem 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s;
        }

        .form-group input:focus {
            outline: none;
            border-color: #00bfa6;
            box-shadow: 0 0 0 3px rgba(0, 191, 166, 0.1);
        }

        .btn-search {
            padding: 0.875rem 2rem;
            background: #00bfa6;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(0, 191, 166, 0.3);
        }

        .btn-search:hover {
            background: #009e8b;
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 191, 166, 0.4);
        }

        /* Results Header */
        .results-header {
            background: white;
            border-radius: 12px;
            padding: 1.2rem 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .results-header h3 {
            color: #2c3e50;
            font-size: 1.2rem;
            font-weight: 700;
        }

        /* Doctor Cards */
        .doctors-grid {
            display: grid;
            gap: 1.5rem;
        }

        .doctor-card {
            background: white;
            border-radius: 16px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
            border: 2px solid transparent;
        }

        .doctor-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
            border-color: #00bfa6;
        }

        .doctor-header {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            margin-bottom: 1.5rem;
            padding-bottom: 1.5rem;
            border-bottom: 2px solid #f1f5f9;
        }

        .doctor-avatar {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            background: linear-gradient(135deg, #00bfa6 0%, #009e8b 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.8rem;
            font-weight: 700;
        }

        .doctor-info h4 {
            color: #2c3e50;
            font-size: 1.4rem;
            margin-bottom: 0.5rem;
            font-weight: 700;
        }

        .doctor-specialty {
            display: inline-flex;
            align-items: center;
            background: #e0f2f1;
            color: #00695c;
            padding: 0.4rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .slots-section h5 {
            color: #475569;
            font-size: 1rem;
            margin-bottom: 1rem;
            font-weight: 600;
        }

        .slots-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(110px, 1fr));
            gap: 0.75rem;
        }

        .slot-card {
            padding: 1rem;
            background: #00bfa6;
            color: white;
            border-radius: 10px;
            text-align: center;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.3s;
        }

        .slot-card:hover {
            background: #009e8b;
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 191, 166, 0.4);
        }

        /* Empty State */
        .empty-state {
            background: white;
            border-radius: 16px;
            padding: 4rem 2rem;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .empty-state-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.3;
        }

        .empty-state h3 {
            color: #475569;
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
            font-weight: 700;
        }

        .empty-state p {
            color: #94a3b8;
        }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(5px);
            align-items: center;
            justify-content: center;
            z-index: 1000;
        }

        .modal.active {
            display: flex;
        }

        .modal-content {
            background: white;
            border-radius: 20px;
            max-width: 550px;
            width: 90%;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.3);
            animation: modalSlide 0.3s ease;
        }

        @keyframes modalSlide {
            from { transform: translateY(-30px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        .modal-header {
            padding: 1.5rem 2rem;
            border-bottom: 2px solid #f3f4f6;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .modal-header h3 {
            color: #2c3e50;
            font-size: 1.4rem;
            font-weight: 700;
        }

        .close-btn {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #f3f4f6;
            border: none;
            font-size: 1.3rem;
            cursor: pointer;
            transition: all 0.3s;
            color: #64748b;
        }

        .close-btn:hover {
            background: #e2e8f0;
            transform: rotate(90deg);
        }

        .modal-body {
            padding: 2rem;
        }

        .info-row {
            padding: 1rem;
            background: #f8fafc;
            border-radius: 10px;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .info-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #00bfa6;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            flex-shrink: 0;
        }

        .info-content strong {
            display: block;
            color: #64748b;
            font-size: 0.85rem;
            margin-bottom: 0.2rem;
        }

        .info-content span {
            color: #1e293b;
            font-size: 1rem;
            font-weight: 600;
        }

        .modal-footer {
            padding: 1.5rem 2rem;
            border-top: 2px solid #f3f4f6;
            display: flex;
            gap: 1rem;
        }

        .btn {
            flex: 1;
            padding: 0.9rem;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-cancel {
            background: #e2e8f0;
            color: #475569;
        }

        .btn-cancel:hover {
            background: #cbd5e1;
        }

        .btn-confirm {
            background: #00bfa6;
            color: white;
            box-shadow: 0 4px 12px rgba(0, 191, 166, 0.3);
        }

        .btn-confirm:hover {
            background: #009e8b;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(0, 191, 166, 0.4);
        }

        .back-btn {
            display: inline-block;
            margin-top: 1.5rem;
            background: white;
            color: #2c3e50;
            padding: 0.8rem 1.5rem;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .back-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .search-form {
                grid-template-columns: 1fr;
            }

            .btn-search {
                width: 100%;
            }

            .slots-grid {
                grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
            }

            .doctor-header {
                flex-direction: column;
                text-align: center;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Page Header -->
    <div class="page-header">
        <h1>🔍 Recherche de Disponibilités</h1>
        <p>Trouvez rapidement un rendez-vous avec nos spécialistes</p>
    </div>

    <!-- Alert Messages -->
    <c:if test="${not empty sessionScope.error}">
        <div class="alert alert-error">
            <span>⚠️</span>
            <span>${sessionScope.error}</span>
        </div>
        <c:remove var="error" scope="session"/>
    </c:if>

    <c:if test="${not empty sessionScope.success}">
        <div class="alert alert-success">
            <span>✓</span>
            <span>${sessionScope.success}</span>
        </div>
        <c:remove var="success" scope="session"/>
    </c:if>

    <!-- Search Card -->
    <div class="search-card">
        <h2>🔎 Rechercher un médecin</h2>
        <form action="${pageContext.request.contextPath}/availability/search" method="get" class="search-form" onsubmit="return validateSearch()">
            <div class="form-group">
                <label for="specialty">Spécialité médicale</label>
                <input type="text" id="specialty" name="name" placeholder="Ex: Cardiologue, Dentiste..." value="${searchedName}" required>
            </div>
            <div class="form-group">
                <label for="searchDate">Date souhaitée</label>
                <input type="date" id="searchDate" name="date" value="${searchedDate}" required>
            </div>
            <button type="submit" class="btn-search">
                Rechercher
            </button>
        </form>
    </div>

    <!-- Results Section -->
    <c:if test="${not empty doctorsWithSlots}">
        <div class="results-header">
            <h3>👨‍⚕️ Médecins disponibles</h3>
        </div>

        <div class="doctors-grid">
            <c:forEach var="entry" items="${doctorsWithSlots}">
                <div class="doctor-card">
                    <div class="doctor-header">
                        <div class="doctor-avatar">
                                ${entry.key.firstName.substring(0,1)}${entry.key.lastName.substring(0,1)}
                        </div>
                        <div class="doctor-info">
                            <h4>Dr. ${entry.key.firstName} ${entry.key.lastName}</h4>
                            <span class="doctor-specialty">
                                🩺 ${entry.key.speciality.name}
                            </span>
                        </div>
                    </div>

                    <div class="slots-section">
                        <h5>🕐 Créneaux disponibles</h5>
                        <div class="slots-grid">
                            <c:forEach var="slot" items="${entry.value}">
                                <div class="slot-card"
                                     onclick="openModal('${entry.key.firstName}', '${entry.key.lastName}', '${entry.key.speciality.name}', '${searchedDate}', '${slot}')">
                                        ${slot}
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>

    <!-- Empty State -->
    <c:if test="${empty doctorsWithSlots and not empty searchedName}">
        <div class="empty-state">
            <div class="empty-state-icon">📅</div>
            <h3>Aucun créneau disponible</h3>
            <p>Essayez une autre spécialité ou une autre date</p>
        </div>
    </c:if>

    <a href="${pageContext.request.contextPath}/dashboard" class="back-btn">⬅ Retour</a>
</div>

<!-- Modal -->
<div id="appointmentModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>✓ Confirmer le rendez-vous</h3>
            <button class="close-btn" onclick="closeModal()">×</button>
        </div>
        <div class="modal-body">
            <div class="info-row">
                <div class="info-icon">👨‍⚕️</div>
                <div class="info-content">
                    <strong>Médecin</strong>
                    <span id="modalDoctor"></span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-icon">🩺</div>
                <div class="info-content">
                    <strong>Spécialité</strong>
                    <span id="modalSpecialty"></span>
                </div>
            </div>
            <div class="info-row">
                <div class="info-icon">🕐</div>
                <div class="info-content">
                    <strong>Date et heure</strong>
                    <span id="modalDate"></span>
                </div>
            </div>
        </div>
        <div class="modal-footer">
            <button class="btn btn-cancel" onclick="closeModal()">
                Annuler
            </button>
            <button class="btn btn-confirm" onclick="confirmAppointment()">
                Confirmer
            </button>
        </div>
    </div>
</div>

<!-- Hidden Form -->
<form id="appointmentForm" action="${pageContext.request.contextPath}/appointment/create" method="post" style="display:none;">
    <input type="hidden" name="firstName" id="formDoctorFirstName">
    <input type="hidden" name="lastName" id="formDoctorLastName">
    <input type="hidden" name="startAt" id="formStartAt">
    <input type="hidden" name="endAt" id="formEndAt">
</form>

<script>
    const appointmentDuration = 30;
    let selectedFirstName = null;
    let selectedLastName = null;
    let selectedStartAt = null;
    let selectedEndAt = null;

    function pad(num) {
        return num.toString().padStart(2, '0');
    }

    function openModal(firstName, lastName, specialty, date, timeSlot) {
        selectedFirstName = firstName;
        selectedLastName = lastName;
        selectedStartAt = date + "T" + timeSlot + ":00";

        const startDate = new Date(date + "T" + timeSlot);
        const endDate = new Date(startDate.getTime() + appointmentDuration * 60000);
        selectedEndAt = endDate.getFullYear() + "-" +
            pad(endDate.getMonth() + 1) + "-" +
            pad(endDate.getDate()) + "T" +
            pad(endDate.getHours()) + ":" +
            pad(endDate.getMinutes()) + ":00";

        document.getElementById('modalDoctor').textContent = 'Dr. ' + firstName + ' ' + lastName;
        document.getElementById('modalSpecialty').textContent = specialty;
        document.getElementById('modalDate').textContent = date + ' à ' + timeSlot;

        document.getElementById('appointmentModal').classList.add('active');
        document.body.style.overflow = 'hidden';
    }

    function closeModal() {
        document.getElementById('appointmentModal').classList.remove('active');
        document.body.style.overflow = 'auto';
    }

    function confirmAppointment() {
        if (!selectedFirstName || !selectedLastName || !selectedStartAt || !selectedEndAt) {
            alert('❌ Informations manquantes');
            return;
        }

        document.getElementById('formDoctorFirstName').value = selectedFirstName;
        document.getElementById('formDoctorLastName').value = selectedLastName;
        document.getElementById('formStartAt').value = selectedStartAt;
        document.getElementById('formEndAt').value = selectedEndAt;

        closeModal();
        document.getElementById('appointmentForm').submit();
    }

    function validateSearch() {
        const specialty = document.getElementById('specialty').value.trim();
        const date = document.getElementById('searchDate').value;
        if (!specialty || !date) {
            alert("⚠️ Veuillez remplir tous les champs");
            return false;
        }
        return true;
    }

    document.addEventListener('DOMContentLoaded', function() {
        const today = new Date().toISOString().split('T')[0];
        document.getElementById('searchDate').setAttribute('min', today);
    });
</script>
</body>
</html>