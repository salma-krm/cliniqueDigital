<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Appointments — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        :root{--blue:#2563EB;--blue-d:#1d4ed8;--blue-soft:#eff4ff;--green:#10B981;--green-d:#059669;--green-soft:#e7f8f1;
            --ink:#0f1e34;--slate:#475569;--muted:#64748b;--line:#e8edf5;--soft:#f6f8fc;--amber:#d97706;--red:#dc2626}
        body{font-family:'Inter',sans-serif;background:var(--soft);color:var(--ink);height:100vh;overflow:hidden}
        .dashboard-container{display:flex;width:100%;height:100vh}
        .main-content{flex:1;height:100vh;overflow-y:auto;padding:2.2rem 2.4rem;display:flex;flex-direction:column;gap:1.6rem}
        .pt-head{display:flex;justify-content:space-between;align-items:center;gap:1.5rem;flex-wrap:wrap}
        .pt-head .titles h1{font-family:'Lora',serif;font-size:1.9rem;font-weight:700;letter-spacing:-.5px}
        .pt-head .titles p{color:var(--muted);font-size:.95rem;margin-top:2px}
        .profile-chip{display:flex;align-items:center;gap:10px;padding:6px 14px 6px 6px;background:#fff;border:1px solid var(--line);border-radius:40px}
        .profile-chip .pf-av{width:34px;height:34px;border-radius:50%;background:linear-gradient(135deg,var(--blue),var(--green));color:#fff;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:.85rem}
        .profile-chip .pf-name{font-weight:600;font-size:.86rem;line-height:1.1}
        .profile-chip .pf-role{font-size:.72rem;color:var(--muted)}

        .flash{display:flex;align-items:center;gap:10px;padding:13px 18px;border-radius:12px;font-weight:500;font-size:.92rem}
        .flash.ok{background:var(--green-soft);color:var(--green-d);border:1px solid #cdeede}
        .flash.err{background:#fef2f2;color:var(--red);border:1px solid #fbd5d5}
        .flash svg{width:18px;height:18px;flex-shrink:0}

        .kpi-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:1.3rem}
        .kpi{background:#fff;border:1px solid var(--line);border-radius:18px;padding:1.4rem 1.5rem;box-shadow:0 14px 34px -24px rgba(15,30,52,.5);transition:transform .25s,box-shadow .25s}
        .kpi:hover{transform:translateY(-6px);box-shadow:0 26px 46px -24px rgba(15,30,52,.4)}
        .kpi .kpi-top{display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:14px}
        .kpi .kpi-ic{width:48px;height:48px;border-radius:14px;display:flex;align-items:center;justify-content:center}
        .kpi .kpi-ic svg{width:23px;height:23px;stroke-width:2}
        .kpi .kpi-val{font-family:'Lora',serif;font-size:2rem;font-weight:700;line-height:1}
        .kpi .kpi-label{color:var(--muted);font-size:.9rem;margin-top:5px}
        .kpi.c-blue .kpi-ic{background:var(--blue-soft);color:var(--blue)}
        .kpi.c-green .kpi-ic{background:var(--green-soft);color:var(--green-d)}
        .kpi.c-slate .kpi-ic{background:#f1f5f9;color:var(--slate)}
        .kpi.c-red .kpi-ic{background:#fef2f2;color:var(--red)}

        .toolbar{display:flex;align-items:center;gap:14px;flex-wrap:wrap}
        .search{flex:1;min-width:260px;display:flex;align-items:center;gap:10px;background:#fff;border:1px solid var(--line);border-radius:12px;padding:0 16px;transition:all .2s}
        .search:focus-within{border-color:var(--blue);box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .search svg{width:19px;height:19px;color:var(--muted);flex-shrink:0}
        .search input{border:none;outline:none;background:transparent;width:100%;padding:13px 0;font-size:.95rem;font-family:inherit;color:var(--ink)}
        .sel{position:relative}
        .sel select{appearance:none;-webkit-appearance:none;background:#fff;border:1px solid var(--line);border-radius:12px;padding:13px 40px 13px 16px;font-size:.92rem;font-weight:500;color:var(--slate);cursor:pointer;font-family:inherit;transition:all .2s}
        .sel select:hover{border-color:var(--blue)}
        .sel select:focus{outline:none;border-color:var(--blue);box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .sel svg{position:absolute;right:14px;top:50%;transform:translateY(-50%);width:16px;height:16px;color:var(--muted);pointer-events:none}

        .card{background:#fff;border:1px solid var(--line);border-radius:18px;box-shadow:0 16px 40px -28px rgba(15,30,52,.5);overflow:hidden;flex:1;display:flex;flex-direction:column;min-height:0}
        .tablewrap{overflow:auto}
        table.appt{width:100%;border-collapse:separate;border-spacing:0}
        table.appt thead th{position:sticky;top:0;z-index:2;background:var(--soft);color:var(--slate);text-align:left;font-size:.74rem;font-weight:700;text-transform:uppercase;letter-spacing:.6px;padding:15px 18px;border-bottom:1px solid var(--line);white-space:nowrap}
        table.appt tbody td{padding:14px 18px;border-bottom:1px solid var(--line);font-size:.92rem;vertical-align:middle}
        table.appt tbody tr:nth-child(even){background:#fcfdff}
        table.appt tbody tr:hover{background:var(--blue-soft)}
        table.appt tbody tr:last-child td{border-bottom:none}
        .cell-title{font-weight:600;color:var(--ink)}
        .cell-sub{font-size:.82rem;color:var(--muted)}
        .badge{display:inline-flex;align-items:center;gap:5px;padding:5px 12px;border-radius:20px;font-size:.78rem;font-weight:600;white-space:nowrap}
        .st-planned{background:var(--blue-soft);color:var(--blue-d)}
        .st-confirmed{background:var(--green-soft);color:var(--green-d)}
        .st-done{background:#f1f5f9;color:var(--slate)}
        .st-cancelled{background:#fef2f2;color:var(--red)}
        .type-online{background:#eef2ff;color:#4f46e5}
        .type-local{background:#fff7ed;color:var(--amber)}
        .acts{display:flex;gap:6px;justify-content:flex-end}
        .act{width:34px;height:34px;border-radius:9px;border:1px solid var(--line);background:#fff;cursor:pointer;display:flex;align-items:center;justify-content:center;color:var(--slate);transition:all .18s;padding:0}
        .act svg{width:16px;height:16px;stroke-width:2}
        .act.view:hover{background:var(--blue-soft);border-color:var(--blue);color:var(--blue)}
        .act.confirm:hover{background:var(--green-soft);border-color:var(--green);color:var(--green-d)}
        .act.complete:hover{background:#f1f5f9;border-color:var(--slate);color:var(--slate)}
        .act.edit:hover{background:#fff7ed;border-color:var(--amber);color:var(--amber)}
        .act.cancel:hover,.act.delete:hover{background:#fef2f2;border-color:#f87171;color:var(--red)}
        .empty{padding:60px 20px;text-align:center;color:var(--muted)}
        .empty svg{width:46px;height:46px;color:#cbd5e1;margin-bottom:12px}

        .modal{display:none;position:fixed;inset:0;background:rgba(15,30,52,.55);backdrop-filter:blur(4px);justify-content:center;align-items:center;z-index:2000;animation:fade .25s ease}
        @keyframes fade{from{opacity:0}to{opacity:1}}
        .modal-content{background:#fff;padding:2.2rem;border-radius:20px;width:520px;max-width:92%;max-height:90vh;overflow-y:auto;position:relative;box-shadow:0 40px 90px -30px rgba(15,30,52,.6);animation:rise .28s ease}
        @keyframes rise{from{transform:translateY(24px);opacity:0}to{transform:translateY(0);opacity:1}}
        .modal-header{font-family:'Lora',serif;font-weight:700;font-size:1.35rem;margin-bottom:1.4rem}
        .modal-close{position:absolute;top:1.1rem;right:1.1rem;cursor:pointer;font-size:1.4rem;color:#94a3b8;width:34px;height:34px;display:flex;align-items:center;justify-content:center;border-radius:50%;transition:all .2s}
        .modal-close:hover{color:var(--ink);background:var(--soft)}
        .fg{margin-bottom:1.1rem}
        .fg label{display:block;margin-bottom:.45rem;font-weight:600;color:var(--slate);font-size:.85rem}
        .fg input,.fg select{width:100%;padding:.75rem 1rem;border:1.5px solid var(--line);border-radius:11px;font-size:.95rem;font-family:inherit;background:var(--soft);transition:all .2s;color:var(--ink)}
        .fg input:focus,.fg select:focus{outline:none;border-color:var(--blue);background:#fff;box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .frow{display:grid;grid-template-columns:1fr 1fr;gap:1rem}
        .modal-footer{margin-top:1.6rem;display:flex;gap:.8rem;justify-content:flex-end}
        .btn{border:none;padding:.75rem 1.4rem;border-radius:11px;cursor:pointer;font-weight:600;font-size:.92rem;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:7px}
        .btn-cancel{background:#eef2f7;color:var(--slate)}
        .btn-cancel:hover{background:#e2e8f0}
        .btn-primary{background:var(--blue);color:#fff;box-shadow:0 12px 24px -12px rgba(37,99,235,.8)}
        .btn-primary:hover{background:var(--blue-d);transform:translateY(-1px)}
        .btn-danger{background:var(--red);color:#fff}
        .btn-danger:hover{background:#b91c1c}
        .view-list{display:grid;grid-template-columns:1fr 1fr;gap:1px;background:var(--line);border:1px solid var(--line);border-radius:14px;overflow:hidden}
        .view-list .vi{background:#fff;padding:14px 16px}
        .view-list .vi.full{grid-column:1/-1}
        .view-list .vi span{display:block;font-size:.74rem;text-transform:uppercase;letter-spacing:.5px;color:var(--muted);font-weight:600;margin-bottom:3px}
        .view-list .vi strong{font-weight:600;font-size:.95rem}
        .overlay{display:none;position:fixed;inset:0;background:rgba(15,30,52,.4);z-index:999}
        .overlay.active{display:block}
        @media(max-width:1100px){.kpi-grid{grid-template-columns:repeat(2,1fr)}}
        @media(max-width:768px){.main-content{padding:1.4rem}.frow,.view-list{grid-template-columns:1fr}}
        @media(max-width:560px){.kpi-grid{grid-template-columns:1fr}}
    </style>
</head>
<body>
<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />
    <main class="main-content">
        <header class="pt-head">
            <div class="titles">
                <h1>Appointments</h1>
                <p>Manage bookings, statuses and scheduling across the clinic.</p>
            </div>
            <div class="profile-chip">
                <div class="pf-av"><c:out value="${sessionScope.user.firstName.substring(0,1)}" default="A"/></div>
                <div>
                    <div class="pf-name"><c:out value="${sessionScope.user.firstName}" default="User"/></div>
                    <div class="pf-role"><c:out value="${sessionScope.role}" default=""/></div>
                </div>
            </div>
        </header>

        <c:if test="${not empty sessionScope.success}">
            <div class="flash ok"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg><c:out value="${sessionScope.success}"/></div>
            <c:remove var="success" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.error}">
            <div class="flash err"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></svg><c:out value="${sessionScope.error}"/></div>
            <c:remove var="error" scope="session"/>
        </c:if>

        <!-- KPIs -->
        <section class="kpi-grid">
            <div class="kpi c-blue"><div class="kpi-top"><div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg></div></div><div class="kpi-val">${totalAppointments}</div><div class="kpi-label">Total Appointments</div></div>
            <div class="kpi c-green"><div class="kpi-top"><div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2a10 10 0 1 0 10 10"/><path d="M12 7v5l3 2"/></svg></div></div><div class="kpi-val">${scheduledCount}</div><div class="kpi-label">Scheduled / Confirmed</div></div>
            <div class="kpi c-slate"><div class="kpi-top"><div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg></div></div><div class="kpi-val">${completedCount}</div><div class="kpi-label">Completed</div></div>
            <div class="kpi c-red"><div class="kpi-top"><div class="kpi-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="m15 9-6 6M9 9l6 6"/></svg></div></div><div class="kpi-val">${cancelledCount}</div><div class="kpi-label">Cancelled</div></div>
        </section>

        <!-- Toolbar -->
        <div class="toolbar">
            <div class="search">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></svg>
                <input type="text" id="searchInput" placeholder="Search by doctor or patient...">
            </div>
            <div class="sel">
                <select id="statusFilter" onchange="filterTable()">
                    <option value="">All statuses</option>
                    <option value="PLANNED">Scheduled</option>
                    <option value="CONFIRMED">Confirmed</option>
                    <option value="DONE">Completed</option>
                    <option value="CANCELLED">Cancelled</option>
                </select>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6"/></svg>
            </div>
            <div class="sel">
                <select id="typeFilter" onchange="filterTable()">
                    <option value="">All types</option>
                    <option value="LOCAL">In-person</option>
                    <option value="ONLINE">Online</option>
                </select>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6"/></svg>
            </div>
        </div>

        <!-- Table -->
        <div class="card">
            <div class="tablewrap">
                <table class="appt">
                    <thead>
                    <tr><th>Doctor</th><th>Patient</th><th>Date</th><th>Time</th><th>Type</th><th>Status</th><th style="text-align:right">Actions</th></tr>
                    </thead>
                    <tbody id="apptBody">
                    <c:forEach var="a" items="${appointments}">
                        <tr data-status="${a.status}" data-type="${a.type}"
                            data-search="${fn:toLowerCase(a.doctorName)} ${fn:toLowerCase(a.patientName)}"
                            data-id="${a.id}" data-doctor="${a.doctorName}" data-specialty="${a.doctorSpecialty}"
                            data-patient="${a.patientName}" data-email="${a.patientEmail}" data-date="${a.date}"
                            data-time="${a.time}" data-start="${a.startAtIso}" data-end="${a.endAtIso}"
                            data-typelabel="${a.typeLabel}" data-statuslabel="${a.statusLabel}" data-executor="${a.executor}">
                            <td><div class="cell-title">${a.doctorName}</div><div class="cell-sub">${a.doctorSpecialty}</div></td>
                            <td><div class="cell-title">${a.patientName}</div><div class="cell-sub">${a.patientEmail}</div></td>
                            <td>${a.date}</td>
                            <td>${a.time}</td>
                            <td><span class="badge type-${fn:toLowerCase(a.type)}">${a.typeLabel}</span></td>
                            <td><span class="badge st-${fn:toLowerCase(a.status)}">${a.statusLabel}</span></td>
                            <td>
                                <div class="acts">
                                    <button class="act view" type="button" title="View" onclick="openView(this)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/></svg></button>
                                    <c:if test="${a.status == 'PLANNED'}">
                                        <form action="${ctx}/appointment/confirm" method="post" style="display:inline"><input type="hidden" name="id" value="${a.id}"><button class="act confirm" type="submit" title="Confirm"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg></button></form>
                                    </c:if>
                                    <c:if test="${a.status == 'PLANNED' || a.status == 'CONFIRMED'}">
                                        <form action="${ctx}/appointment/complete" method="post" style="display:inline"><input type="hidden" name="id" value="${a.id}"><button class="act complete" type="submit" title="Mark completed"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg></button></form>
                                    </c:if>
                                    <button class="act edit" type="button" title="Edit" onclick="openEdit(this)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/></svg></button>
                                    <c:if test="${a.status != 'CANCELLED' && a.status != 'DONE'}">
                                        <form action="${ctx}/appointment/cancel" method="post" style="display:inline" onsubmit="return confirm('Cancel this appointment?')"><input type="hidden" name="id" value="${a.id}"><input type="hidden" name="returnUrl" value="/appointment"><button class="act cancel" type="submit" title="Cancel"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="m15 9-6 6M9 9l6 6"/></svg></button></form>
                                    </c:if>
                                    <button class="act delete" type="button" title="Delete" onclick="openDelete(this)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/></svg></button>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
                <div class="empty" id="emptyState" style="display:${empty appointments ? 'block' : 'none'}">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                    <div>No appointments found.</div>
                </div>
            </div>
        </div>
    </main>
</div>

<!-- View modal -->
<div id="viewModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('viewModal')">&times;</span>
        <div class="modal-header">Appointment Details</div>
        <div class="view-list">
            <div class="vi"><span>Doctor</span><strong id="vDoctor"></strong></div>
            <div class="vi"><span>Specialty</span><strong id="vSpec"></strong></div>
            <div class="vi"><span>Patient</span><strong id="vPatient"></strong></div>
            <div class="vi"><span>Email</span><strong id="vEmail"></strong></div>
            <div class="vi"><span>Date</span><strong id="vDate"></strong></div>
            <div class="vi"><span>Time</span><strong id="vTime"></strong></div>
            <div class="vi"><span>Type</span><strong id="vType"></strong></div>
            <div class="vi"><span>Status</span><strong id="vStatus"></strong></div>
            <div class="vi full"><span>Executor</span><strong id="vExec"></strong></div>
        </div>
        <div class="modal-footer"><button type="button" class="btn btn-cancel" onclick="closeModal('viewModal')">Close</button></div>
    </div>
</div>

<!-- Edit modal -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('editModal')">&times;</span>
        <div class="modal-header">Edit Appointment</div>
        <form method="post" action="${ctx}/appointment/update">
            <input type="hidden" name="id" id="eId">
            <div class="frow">
                <div class="fg"><label>Start</label><input type="datetime-local" name="startAt" id="eStart" required></div>
                <div class="fg"><label>End</label><input type="datetime-local" name="endAt" id="eEnd" required></div>
            </div>
            <div class="frow">
                <div class="fg"><label>Type</label><select name="type" id="eType"><option value="LOCAL">In-person</option><option value="ONLINE">Online</option></select></div>
                <div class="fg"><label>Status</label><select name="status" id="eStatus"><option value="PLANNED">Scheduled</option><option value="CONFIRMED">Confirmed</option><option value="DONE">Completed</option><option value="CANCELLED">Cancelled</option></select></div>
            </div>
            <div class="fg"><label>Executor (optional)</label><input type="text" name="executor" id="eExec" placeholder="Who handled the booking"></div>
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('editModal')">Cancel</button>
                <button type="submit" class="btn btn-primary">Save changes</button>
            </div>
        </form>
    </div>
</div>

<!-- Delete modal -->
<div id="deleteModal" class="modal">
    <div class="modal-content" style="width:420px">
        <span class="modal-close" onclick="closeModal('deleteModal')">&times;</span>
        <div class="modal-header">Delete Appointment</div>
        <p style="margin-bottom:1.4rem;color:var(--slate)">Permanently delete this appointment? This cannot be undone.</p>
        <form method="post" action="${ctx}/appointment/delete">
            <input type="hidden" name="id" id="dId">
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('deleteModal')">Cancel</button>
                <button type="submit" class="btn btn-danger">Delete</button>
            </div>
        </form>
    </div>
</div>

<script>
    function txt(id,v){document.getElementById(id).textContent=(v&&v!=='null'&&v!=='')?v:'—';}
    function openView(btn){
        var d=btn.closest('tr').dataset;
        txt('vDoctor',d.doctor);txt('vSpec',d.specialty);txt('vPatient',d.patient);txt('vEmail',d.email);
        txt('vDate',d.date);txt('vTime',d.time);txt('vType',d.typelabel);txt('vStatus',d.statuslabel);txt('vExec',d.executor);
        show('viewModal');
    }
    function openEdit(btn){
        var d=btn.closest('tr').dataset;
        document.getElementById('eId').value=d.id;
        document.getElementById('eStart').value=d.start;
        document.getElementById('eEnd').value=d.end;
        document.getElementById('eType').value=d.type;
        document.getElementById('eStatus').value=d.status;
        document.getElementById('eExec').value=(d.executor&&d.executor!=='null')?d.executor:'';
        show('editModal');
    }
    function openDelete(btn){document.getElementById('dId').value=btn.closest('tr').dataset.id;show('deleteModal');}
    function show(id){document.getElementById(id).style.display='flex';document.body.style.overflow='hidden';}
    function closeModal(id){document.getElementById(id).style.display='none';document.body.style.overflow='auto';}
    document.querySelectorAll('.modal').forEach(function(m){m.addEventListener('click',function(e){if(e.target===m)closeModal(m.id);});});
    document.addEventListener('keydown',function(e){if(e.key==='Escape')document.querySelectorAll('.modal').forEach(function(m){if(m.style.display==='flex')closeModal(m.id);});});

    document.getElementById('searchInput').addEventListener('input',filterTable);
    function filterTable(){
        var st=document.getElementById('statusFilter').value;
        var tp=document.getElementById('typeFilter').value;
        var q=document.getElementById('searchInput').value.toLowerCase();
        var rows=document.querySelectorAll('#apptBody tr');var visible=0;
        rows.forEach(function(r){
            var ok=(!st||r.dataset.status===st)&&(!tp||r.dataset.type===tp)&&(!q||(r.dataset.search||'').indexOf(q)>-1);
            r.style.display=ok?'':'none';if(ok)visible++;
        });
        document.getElementById('emptyState').style.display=visible===0?'block':'none';
    }
</script>
</body>
</html>
