<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patients — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        :root{
            --blue:#2563EB;--blue-d:#1d4ed8;--blue-soft:#eff4ff;
            --green:#10B981;--green-d:#059669;--green-soft:#e7f8f1;
            --ink:#0f1e34;--slate:#475569;--muted:#64748b;--line:#e8edf5;--soft:#f6f8fc;
            --pink:#db2777;--pink-soft:#fdf2f8;
        }
        body{font-family:'Inter',sans-serif;background:var(--soft);color:var(--ink);height:100vh;overflow:hidden}
        .dashboard-container{display:flex;width:100%;height:100vh}
        .main-content{flex:1;height:100vh;overflow-y:auto;padding:2.2rem 2.4rem;display:flex;flex-direction:column;gap:1.6rem}

        /* ===== Header ===== */
        .pt-head{display:flex;justify-content:space-between;align-items:center;gap:1.5rem;flex-wrap:wrap}
        .pt-head .titles h1{font-family:'Lora',serif;font-size:1.9rem;font-weight:700;color:var(--ink);letter-spacing:-.5px}
        .pt-head .titles p{color:var(--muted);font-size:.95rem;margin-top:2px}
        .pt-head-actions{display:flex;align-items:center;gap:14px}
        .icon-btn{width:44px;height:44px;border-radius:12px;border:1px solid var(--line);background:#fff;color:var(--slate);
            display:flex;align-items:center;justify-content:center;cursor:pointer;position:relative;transition:all .2s}
        .icon-btn:hover{border-color:var(--blue);color:var(--blue);box-shadow:0 8px 20px -12px rgba(37,99,235,.5)}
        .icon-btn .dot{position:absolute;top:9px;right:10px;width:8px;height:8px;border-radius:50%;background:var(--green);border:2px solid #fff}
        .profile-chip{display:flex;align-items:center;gap:10px;padding:6px 14px 6px 6px;background:#fff;border:1px solid var(--line);border-radius:40px}
        .profile-chip .pf-av{width:34px;height:34px;border-radius:50%;background:linear-gradient(135deg,var(--blue),var(--green));color:#fff;
            display:flex;align-items:center;justify-content:center;font-weight:700;font-size:.85rem}
        .profile-chip .pf-name{font-weight:600;font-size:.86rem;line-height:1.1}
        .profile-chip .pf-role{font-size:.72rem;color:var(--muted)}
        .btn-new{display:inline-flex;align-items:center;gap:8px;background:var(--blue);color:#fff;border:none;
            padding:12px 20px;border-radius:12px;font-weight:600;font-size:.92rem;cursor:pointer;text-decoration:none;
            box-shadow:0 12px 26px -12px rgba(37,99,235,.8);transition:all .2s}
        .btn-new:hover{background:var(--blue-d);transform:translateY(-2px)}
        .btn-new svg{width:18px;height:18px;stroke-width:2.4}

        /* ===== Flash ===== */
        .pt-flash{display:flex;align-items:center;gap:10px;background:var(--green-soft);color:var(--green-d);
            padding:13px 18px;border-radius:12px;font-weight:500;font-size:.92rem;border:1px solid #cdeede}
        .pt-flash svg{width:18px;height:18px;flex-shrink:0}

        /* ===== KPI cards ===== */
        .kpi-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:1.3rem}
        .kpi{background:#fff;border:1px solid var(--line);border-radius:18px;padding:1.4rem 1.5rem;
            box-shadow:0 14px 34px -24px rgba(15,30,52,.5);transition:transform .25s,box-shadow .25s;position:relative;overflow:hidden}
        .kpi::after{content:"";position:absolute;right:-30px;top:-30px;width:110px;height:110px;border-radius:50%;opacity:.06;background:currentColor}
        .kpi:hover{transform:translateY(-6px);box-shadow:0 26px 46px -24px rgba(15,30,52,.4)}
        .kpi .kpi-top{display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:16px}
        .kpi .kpi-ic{width:50px;height:50px;border-radius:14px;display:flex;align-items:center;justify-content:center}
        .kpi .kpi-ic svg{width:24px;height:24px;stroke-width:2}
        .kpi .kpi-tag{font-size:.72rem;font-weight:600;padding:4px 10px;border-radius:20px;display:inline-flex;align-items:center;gap:4px}
        .kpi .kpi-val{font-family:'Lora',serif;font-size:2.1rem;font-weight:700;line-height:1;color:var(--ink)}
        .kpi .kpi-label{color:var(--muted);font-size:.9rem;margin-top:6px}
        .kpi.c-blue{color:var(--blue)}   .kpi.c-blue .kpi-ic{background:var(--blue-soft);color:var(--blue)}   .kpi.c-blue .kpi-tag{background:var(--blue-soft);color:var(--blue-d)}
        .kpi.c-indigo{color:#4f46e5}     .kpi.c-indigo .kpi-ic{background:#eef2ff;color:#4f46e5}            .kpi.c-indigo .kpi-tag{background:#eef2ff;color:#4338ca}
        .kpi.c-pink{color:var(--pink)}   .kpi.c-pink .kpi-ic{background:var(--pink-soft);color:var(--pink)}   .kpi.c-pink .kpi-tag{background:var(--pink-soft);color:var(--pink)}
        .kpi.c-green{color:var(--green-d)}.kpi.c-green .kpi-ic{background:var(--green-soft);color:var(--green-d)}.kpi.c-green .kpi-tag{background:var(--green-soft);color:var(--green-d)}

        /* ===== Toolbar ===== */
        .pt-toolbar{display:flex;align-items:center;gap:14px;flex-wrap:wrap}
        .pt-search{flex:1;min-width:280px;display:flex;align-items:center;gap:10px;background:#fff;border:1px solid var(--line);
            border-radius:12px;padding:0 16px;transition:all .2s}
        .pt-search:focus-within{border-color:var(--blue);box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .pt-search svg{width:19px;height:19px;color:var(--muted);flex-shrink:0}
        .pt-search input{border:none;outline:none;background:transparent;width:100%;padding:13px 0;font-size:.95rem;font-family:inherit;color:var(--ink)}
        .pt-select{position:relative}
        .pt-select select{appearance:none;-webkit-appearance:none;background:#fff;border:1px solid var(--line);border-radius:12px;
            padding:13px 40px 13px 16px;font-size:.92rem;font-weight:500;color:var(--slate);cursor:pointer;font-family:inherit;transition:all .2s}
        .pt-select select:hover{border-color:var(--blue)}
        .pt-select select:focus{outline:none;border-color:var(--blue);box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .pt-select svg{position:absolute;right:14px;top:50%;transform:translateY(-50%);width:16px;height:16px;color:var(--muted);pointer-events:none}

        /* ===== Table ===== */
        .pt-card{background:#fff;border:1px solid var(--line);border-radius:18px;box-shadow:0 16px 40px -28px rgba(15,30,52,.5);overflow:hidden;flex:1;display:flex;flex-direction:column;min-height:0}
        .pt-tablewrap{overflow:auto}
        .pt-table{width:100%;border-collapse:separate;border-spacing:0}
        .pt-table thead th{position:sticky;top:0;z-index:2;background:var(--soft);color:var(--slate);text-align:left;
            font-size:.74rem;font-weight:700;text-transform:uppercase;letter-spacing:.6px;padding:15px 18px;border-bottom:1px solid var(--line);white-space:nowrap}
        .pt-table tbody td{padding:14px 18px;border-bottom:1px solid var(--line);color:var(--ink);font-size:.92rem;vertical-align:middle}
        .pt-table tbody tr{transition:background .18s}
        .pt-table tbody tr:nth-child(even){background:#fcfdff}
        .pt-table tbody tr:hover{background:var(--blue-soft)}
        .pt-table tbody tr:last-child td{border-bottom:none}
        .patient-info{display:flex;align-items:center;gap:12px}
        .patient-avatar{width:42px;height:42px;border-radius:12px;flex-shrink:0;background:linear-gradient(135deg,var(--blue),var(--green));
            color:#fff;font-weight:700;font-size:.9rem;display:flex;align-items:center;justify-content:center;text-transform:uppercase}
        .patient-details{display:flex;flex-direction:column}
        .patient-name{font-weight:600;color:var(--ink)}
        .patient-id{font-size:.82rem;color:var(--muted)}
        .cin-tag{font-family:'Inter',monospace;font-weight:600;color:var(--slate);background:var(--soft);padding:4px 10px;border-radius:7px;font-size:.85rem}
        .badge{display:inline-flex;align-items:center;gap:5px;padding:5px 12px;border-radius:20px;font-size:.8rem;font-weight:600}
        .badge svg{width:13px;height:13px}
        .badge.male{background:var(--blue-soft);color:var(--blue-d)}
        .badge.female{background:var(--pink-soft);color:var(--pink)}
        .blood-type{display:inline-flex;align-items:center;gap:5px;padding:5px 11px;background:#fef2f2;color:#dc2626;border-radius:8px;font-weight:700;font-size:.82rem}
        .blood-type svg{width:13px;height:13px}
        .pt-actions{display:flex;gap:6px}
        .pt-act{width:34px;height:34px;border-radius:9px;border:1px solid var(--line);background:#fff;cursor:pointer;
            display:flex;align-items:center;justify-content:center;color:var(--slate);transition:all .18s}
        .pt-act svg{width:16px;height:16px;stroke-width:2}
        .pt-act.view:hover{background:var(--blue-soft);border-color:var(--blue);color:var(--blue)}
        .pt-act.edit:hover{background:var(--green-soft);border-color:var(--green);color:var(--green-d)}
        .pt-act.delete:hover{background:#fef2f2;border-color:#f87171;color:#dc2626}
        .pt-empty{padding:60px 20px;text-align:center;color:var(--muted)}
        .pt-empty svg{width:46px;height:46px;color:#cbd5e1;margin-bottom:12px}

        /* ===== Modals ===== */
        .modal{display:none;position:fixed;inset:0;background:rgba(15,30,52,.55);backdrop-filter:blur(4px);
            justify-content:center;align-items:center;z-index:2000;animation:fade .25s ease}
        @keyframes fade{from{opacity:0}to{opacity:1}}
        .modal-content{background:#fff;padding:2.2rem;border-radius:20px;width:520px;max-width:92%;max-height:90vh;overflow-y:auto;
            position:relative;box-shadow:0 40px 90px -30px rgba(15,30,52,.6);animation:rise .28s ease}
        @keyframes rise{from{transform:translateY(24px);opacity:0}to{transform:translateY(0);opacity:1}}
        .modal-header{font-family:'Lora',serif;font-weight:700;font-size:1.35rem;margin-bottom:1.4rem;color:var(--ink)}
        .modal-close{position:absolute;top:1.1rem;right:1.1rem;cursor:pointer;font-size:1.4rem;color:#94a3b8;width:34px;height:34px;
            display:flex;align-items:center;justify-content:center;border-radius:50%;transition:all .2s}
        .modal-close:hover{color:var(--ink);background:var(--soft)}
        .form-group{margin-bottom:1.1rem}
        .form-group label{display:block;margin-bottom:.45rem;font-weight:600;color:var(--slate);font-size:.85rem}
        .form-group input,.form-group textarea,.form-group select{width:100%;padding:.75rem 1rem;border:1.5px solid var(--line);
            border-radius:11px;font-size:.95rem;font-family:inherit;background:var(--soft);transition:all .2s;color:var(--ink)}
        .form-group input:focus,.form-group textarea:focus,.form-group select:focus{outline:none;border-color:var(--blue);background:#fff;box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .form-group textarea{resize:vertical;min-height:76px}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:1rem}
        .modal-footer{margin-top:1.6rem;display:flex;gap:.8rem;justify-content:flex-end}
        .btn-cancel,.btn-save{border:none;padding:.75rem 1.4rem;border-radius:11px;cursor:pointer;font-weight:600;font-size:.92rem;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:7px}
        .btn-cancel{background:#eef2f7;color:var(--slate)}
        .btn-cancel:hover{background:#e2e8f0}
        .btn-save{background:var(--blue);color:#fff;box-shadow:0 12px 24px -12px rgba(37,99,235,.8)}
        .btn-save:hover{background:var(--blue-d);transform:translateY(-1px)}
        .btn-save.danger{background:#dc2626;box-shadow:0 12px 24px -12px rgba(220,38,38,.8)}
        .btn-save.danger:hover{background:#b91c1c}
        /* View modal */
        .view-list{display:grid;grid-template-columns:1fr 1fr;gap:1px;background:var(--line);border:1px solid var(--line);border-radius:14px;overflow:hidden}
        .view-list .vi{background:#fff;padding:14px 16px}
        .view-list .vi.full{grid-column:1/-1}
        .view-list .vi span{display:block;font-size:.74rem;text-transform:uppercase;letter-spacing:.5px;color:var(--muted);font-weight:600;margin-bottom:3px}
        .view-list .vi strong{font-weight:600;color:var(--ink);font-size:.95rem}
        .view-head{display:flex;align-items:center;gap:14px;margin-bottom:1.3rem}
        .view-head .patient-avatar{width:54px;height:54px;font-size:1.1rem}

        .overlay{display:none;position:fixed;inset:0;background:rgba(15,30,52,.4);z-index:999}
        .overlay.active{display:block}

        @media(max-width:1100px){.kpi-grid{grid-template-columns:repeat(2,1fr)}}
        @media(max-width:768px){
            .main-content{padding:1.4rem}
            .pt-head{flex-direction:column;align-items:flex-start}
            .form-row,.view-list{grid-template-columns:1fr}
        }
        @media(max-width:560px){.kpi-grid{grid-template-columns:1fr}}
    </style>
</head>
<body>
<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />

    <main class="main-content">
        <!-- Header -->
        <header class="pt-head">
            <div class="titles">
                <h1>Patients</h1>
                <p>Manage patient records, demographics and medical information.</p>
            </div>
            <div class="pt-head-actions">
                <button class="icon-btn" title="Notifications" type="button">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.7 21a2 2 0 0 1-3.4 0"/></svg>
                    <span class="dot"></span>
                </button>
                <div class="profile-chip">
                    <div class="pf-av"><c:out value="${sessionScope.user.firstName.substring(0,1)}" default="A"/></div>
                    <div>
                        <div class="pf-name"><c:out value="${sessionScope.user.firstName}" default="Admin"/></div>
                        <div class="pf-role"><c:out value="${sessionScope.role}" default="ADMIN"/></div>
                    </div>
                </div>
                <a href="${ctx}/patient/create" class="btn-new">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 5v14M5 12h14"/></svg>
                    New Patient
                </a>
            </div>
        </header>

        <c:if test="${not empty sessionScope.message}">
            <div class="pt-flash">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg>
                <c:out value="${sessionScope.message}"/>
            </div>
            <c:remove var="message" scope="session"/>
        </c:if>

        <!-- KPI cards -->
        <section class="kpi-grid">
            <div class="kpi c-blue">
                <div class="kpi-top">
                    <div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></svg></div>
                    <span class="kpi-tag">All records</span>
                </div>
                <div class="kpi-val">${totalPatients}</div>
                <div class="kpi-label">Total Patients</div>
            </div>
            <div class="kpi c-indigo">
                <div class="kpi-top">
                    <div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="10" cy="14" r="5"/><path d="M15 9l5-5M15 4h5v5"/></svg></div>
                    <span class="kpi-tag">Male</span>
                </div>
                <div class="kpi-val">${maleCount}</div>
                <div class="kpi-label">Male Patients</div>
            </div>
            <div class="kpi c-pink">
                <div class="kpi-top">
                    <div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="5"/><path d="M12 13v8M9 18h6"/></svg></div>
                    <span class="kpi-tag">Female</span>
                </div>
                <div class="kpi-val">${femaleCount}</div>
                <div class="kpi-label">Female Patients</div>
            </div>
            <div class="kpi c-green">
                <div class="kpi-top">
                    <div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M19 8v6M22 11h-6"/></svg></div>
                    <span class="kpi-tag">This month</span>
                </div>
                <div class="kpi-val">${newPatients}</div>
                <div class="kpi-label">New Patients</div>
            </div>
        </section>

        <!-- Toolbar -->
        <div class="pt-toolbar">
            <div class="pt-search">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></svg>
                <input type="text" id="searchInput" placeholder="Search by name, email or CIN...">
            </div>
            <div class="pt-select">
                <select id="sexFilter" onchange="filterTable()">
                    <option value="">All genders</option>
                    <option value="M">Male</option>
                    <option value="F">Female</option>
                </select>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6"/></svg>
            </div>
            <div class="pt-select">
                <select id="bloodFilter" onchange="filterTable()">
                    <option value="">All blood types</option>
                    <option value="A_POSITIVE">A+</option><option value="A_NEGATIVE">A-</option>
                    <option value="B_POSITIVE">B+</option><option value="B_NEGATIVE">B-</option>
                    <option value="AB_POSITIVE">AB+</option><option value="AB_NEGATIVE">AB-</option>
                    <option value="O_POSITIVE">O+</option><option value="O_NEGATIVE">O-</option>
                </select>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6"/></svg>
            </div>
        </div>

        <!-- Table -->
        <div class="pt-card">
            <div class="pt-tablewrap">
                <table class="pt-table">
                    <thead>
                    <tr>
                        <th>Patient</th><th>CIN</th><th>Date of birth</th><th>Gender</th>
                        <th>Phone</th><th>Blood type</th><th style="text-align:right">Actions</th>
                    </tr>
                    </thead>
                    <tbody id="patientsBody">
                    <c:forEach var="patient" items="${patients}">
                        <tr data-id="${patient.id}"
                            data-firstname="${patient.firstName}" data-lastname="${patient.lastName}"
                            data-email="${patient.email}" data-cin="${patient.cin}"
                            data-birthdate="${patient.birthDate}" data-sex="${patient.sex}"
                            data-phone="${patient.phone}" data-address="${patient.address}"
                            data-blood="${patient.blood}">
                            <td data-label="Patient">
                                <div class="patient-info">
                                    <div class="patient-avatar">${patient.firstName.substring(0,1)}${patient.lastName.substring(0,1)}</div>
                                    <div class="patient-details">
                                        <span class="patient-name">${patient.firstName} ${patient.lastName}</span>
                                        <span class="patient-id">${patient.email}</span>
                                    </div>
                                </div>
                            </td>
                            <td data-label="CIN"><span class="cin-tag">${patient.cin}</span></td>
                            <td data-label="Date of birth">${patient.birthDate.dayOfMonth}/${patient.birthDate.monthValue}/${patient.birthDate.year}</td>
                            <td data-label="Gender">
                                <c:choose>
                                    <c:when test="${patient.sex == 'M'}">
                                        <span class="badge male"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="10" cy="14" r="5"/><path d="M15 9l5-5M15 4h5v5"/></svg>Male</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge female"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="5"/><path d="M12 13v8M9 18h6"/></svg>Female</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td data-label="Phone">${patient.phone}</td>
                            <td data-label="Blood type">
                                <span class="blood-type"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2s6 6.5 6 11a6 6 0 0 1-12 0c0-4.5 6-11 6-11z"/></svg>${patient.blood}</span>
                            </td>
                            <td data-label="Actions">
                                <div class="pt-actions" style="justify-content:flex-end">
                                    <button class="pt-act view" onclick="openViewModal(this)" title="View" type="button"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/></svg></button>
                                    <button class="pt-act edit" onclick="openEditModal(this)" title="Edit" type="button"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/></svg></button>
                                    <button class="pt-act delete" onclick="openDeleteModal(this)" title="Delete" type="button"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/><path d="M10 11v6M14 11v6"/></svg></button>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
                <div class="pt-empty" id="emptyState" style="display:none">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></svg>
                    <div>No patients match your search.</div>
                </div>
            </div>
        </div>
    </main>
</div>

<!-- View Modal -->
<div id="viewModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('viewModal')">&times;</span>
        <div class="modal-header">Patient Details</div>
        <div class="view-head">
            <div class="patient-avatar" id="viewAvatar">--</div>
            <div>
                <div class="patient-name" id="viewName" style="font-size:1.1rem"></div>
                <div class="patient-id" id="viewEmail"></div>
            </div>
        </div>
        <div class="view-list">
            <div class="vi"><span>CIN</span><strong id="viewCin"></strong></div>
            <div class="vi"><span>Date of birth</span><strong id="viewBirth"></strong></div>
            <div class="vi"><span>Gender</span><strong id="viewSex"></strong></div>
            <div class="vi"><span>Blood type</span><strong id="viewBlood"></strong></div>
            <div class="vi"><span>Phone</span><strong id="viewPhone"></strong></div>
            <div class="vi"><span>Email</span><strong id="viewEmail2"></strong></div>
            <div class="vi full"><span>Address</span><strong id="viewAddress"></strong></div>
        </div>
        <div class="modal-footer">
            <button type="button" class="btn-cancel" onclick="closeModal('viewModal')">Close</button>
            <button type="button" class="btn-save" onclick="editFromView()">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/></svg>
                Edit
            </button>
        </div>
    </div>
</div>

<!-- Edit Modal -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('editModal')">&times;</span>
        <div class="modal-header">Edit Patient</div>
        <form id="editForm" method="post" action="${ctx}/patient/update">
            <input type="hidden" name="id" id="editId">
            <div class="form-row">
                <div class="form-group"><label>First name</label><input type="text" name="firstName" id="editFirstName" required></div>
                <div class="form-group"><label>Last name</label><input type="text" name="lastName" id="editLastName" required></div>
            </div>
            <div class="form-group"><label>Email</label><input type="email" name="email" id="editEmail" required></div>
            <div class="form-row">
                <div class="form-group"><label>CIN</label><input type="text" name="cin" id="editCin" required></div>
                <div class="form-group"><label>Date of birth</label><input type="date" name="birthDate" id="editBirthDate" required></div>
            </div>
            <div class="form-row">
                <div class="form-group"><label>Gender</label>
                    <select name="sex" id="editSex" required><option value="M">Male</option><option value="F">Female</option></select>
                </div>
                <div class="form-group"><label>Phone</label><input type="tel" name="phone" id="editPhone" required></div>
            </div>
            <div class="form-group"><label>Address</label><textarea name="address" id="editAddress" required></textarea></div>
            <div class="form-group"><label>Blood type</label>
                <select name="blood" id="editBlood" required>
                    <option value="A_POSITIVE">A+</option><option value="A_NEGATIVE">A-</option>
                    <option value="B_POSITIVE">B+</option><option value="B_NEGATIVE">B-</option>
                    <option value="AB_POSITIVE">AB+</option><option value="AB_NEGATIVE">AB-</option>
                    <option value="O_POSITIVE">O+</option><option value="O_NEGATIVE">O-</option>
                </select>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeModal('editModal')">Cancel</button>
                <button type="submit" class="btn-save">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><path d="M17 21v-8H7v8M7 3v5h8"/></svg>
                    Save
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Delete Modal -->
<div id="deleteModal" class="modal">
    <div class="modal-content" style="width:420px">
        <span class="modal-close" onclick="closeModal('deleteModal')">&times;</span>
        <div class="modal-header">Delete Patient</div>
        <p style="margin-bottom:1.4rem;color:var(--slate)">Are you sure you want to permanently delete this patient? This action cannot be undone.</p>
        <form id="deleteForm" method="post" action="${ctx}/patient/delete">
            <input type="hidden" name="id" id="deleteId">
            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeModal('deleteModal')">Cancel</button>
                <button type="submit" class="btn-save danger">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/></svg>
                    Delete
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    var lastRow = null;

    function fill(id, val){ document.getElementById(id).textContent = (val && val !== 'null') ? val : '—'; }

    function openViewModal(btn){
        var tr = btn.closest('tr'); lastRow = tr;
        var fn = tr.dataset.firstname || '', ln = tr.dataset.lastname || '';
        document.getElementById('viewAvatar').textContent = (fn.charAt(0)+ln.charAt(0)).toUpperCase();
        document.getElementById('viewName').textContent = fn + ' ' + ln;
        document.getElementById('viewEmail').textContent = tr.dataset.email;
        fill('viewCin', tr.dataset.cin);
        fill('viewBirth', tr.dataset.birthdate);
        fill('viewSex', tr.dataset.sex === 'M' ? 'Male' : 'Female');
        fill('viewBlood', tr.dataset.blood);
        fill('viewPhone', tr.dataset.phone);
        fill('viewEmail2', tr.dataset.email);
        fill('viewAddress', tr.dataset.address);
        show('viewModal');
    }
    function editFromView(){ closeModal('viewModal'); if(lastRow){ openEditFromRow(lastRow); } }

    function openEditFromRow(tr){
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
        show('editModal');
    }
    function openEditModal(btn){ openEditFromRow(btn.closest('tr')); }

    function openDeleteModal(btn){
        document.getElementById('deleteId').value = btn.closest('tr').dataset.id;
        show('deleteModal');
    }

    function show(id){ document.getElementById(id).style.display='flex'; document.body.style.overflow='hidden'; }
    function closeModal(id){ document.getElementById(id).style.display='none'; document.body.style.overflow='auto'; }

    document.querySelectorAll('.modal').forEach(function(m){
        m.addEventListener('click', function(e){ if(e.target === m) closeModal(m.id); });
    });
    document.addEventListener('keydown', function(e){
        if(e.key === 'Escape') document.querySelectorAll('.modal').forEach(function(m){ if(m.style.display==='flex') closeModal(m.id); });
    });

    // Search + filters
    document.getElementById('searchInput').addEventListener('input', filterTable);
    function filterTable(){
        var sexF = document.getElementById('sexFilter').value;
        var bloodF = document.getElementById('bloodFilter').value;
        var q = document.getElementById('searchInput').value.toLowerCase();
        var rows = document.querySelectorAll('#patientsBody tr');
        var visible = 0;
        rows.forEach(function(row){
            var info = row.querySelector('.patient-info').textContent.toLowerCase();
            var cin = (row.dataset.cin||'').toLowerCase();
            var sexMatch = !sexF || row.dataset.sex === sexF;
            var bloodMatch = !bloodF || row.dataset.blood === bloodF;
            var qMatch = !q || info.indexOf(q) > -1 || cin.indexOf(q) > -1;
            var ok = sexMatch && bloodMatch && qMatch;
            row.style.display = ok ? '' : 'none';
            if(ok) visible++;
        });
        document.getElementById('emptyState').style.display = visible === 0 ? 'block' : 'none';
    }
</script>
</body>
</html>
