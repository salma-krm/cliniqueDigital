<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Medical Notes — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        :root{--blue:#2563EB;--blue-d:#1d4ed8;--blue-soft:#eff4ff;--green:#10B981;--green-d:#059669;--green-soft:#e7f8f1;
            --ink:#0f1e34;--slate:#475569;--muted:#64748b;--line:#e8edf5;--soft:#f6f8fc;--amber:#d97706;--amber-soft:#fff7ed;--red:#dc2626}
        body{font-family:'Inter',sans-serif;background:var(--soft);color:var(--ink);height:100vh;overflow:hidden}
        .dashboard-container{display:flex;width:100%;height:100vh}
        .main-content{flex:1;height:100vh;overflow-y:auto;padding:2.2rem 2.4rem;display:flex;flex-direction:column;gap:1.5rem}

        .pt-head{display:flex;justify-content:space-between;align-items:center;gap:1.5rem;flex-wrap:wrap}
        .pt-head .titles h1{font-family:'Lora',serif;font-size:1.9rem;font-weight:700;letter-spacing:-.5px}
        .pt-head .titles p{color:var(--muted);font-size:.95rem;margin-top:2px}
        .btn-new{display:inline-flex;align-items:center;gap:8px;background:var(--blue);color:#fff;border:none;padding:12px 20px;border-radius:12px;
            font-weight:600;font-size:.92rem;cursor:pointer;box-shadow:0 12px 26px -12px rgba(37,99,235,.8);transition:all .2s;font-family:inherit}
        .btn-new:hover{background:var(--blue-d);transform:translateY(-2px)}
        .btn-new svg{width:18px;height:18px;stroke-width:2.4}
        .btn-new:disabled{opacity:.5;cursor:not-allowed;transform:none}

        .doc-card{display:flex;align-items:center;gap:16px;background:#fff;border:1px solid var(--line);border-radius:16px;padding:18px 22px;box-shadow:0 12px 30px -22px rgba(15,30,52,.4)}
        .doc-av{width:52px;height:52px;border-radius:14px;flex-shrink:0;background:linear-gradient(135deg,var(--blue),var(--green));color:#fff;font-weight:700;font-size:1.05rem;display:flex;align-items:center;justify-content:center;text-transform:uppercase}
        .doc-card h3{font-family:'Lora',serif;font-size:1.15rem}
        .doc-card p{color:var(--muted);font-size:.9rem;margin-top:2px}

        .flash{display:flex;align-items:center;gap:10px;padding:13px 18px;border-radius:12px;font-weight:500;font-size:.92rem}
        .flash.ok{background:var(--green-soft);color:var(--green-d);border:1px solid #cdeede}
        .flash.err{background:#fef2f2;color:var(--red);border:1px solid #fbd5d5}
        .flash svg{width:18px;height:18px;flex-shrink:0}

        .kpi-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:1.3rem}
        .kpi{background:#fff;border:1px solid var(--line);border-radius:18px;padding:1.3rem 1.5rem;box-shadow:0 14px 34px -24px rgba(15,30,52,.5);display:flex;align-items:center;gap:16px;transition:transform .25s,box-shadow .25s}
        .kpi:hover{transform:translateY(-5px);box-shadow:0 24px 44px -24px rgba(15,30,52,.4)}
        .kpi .ic{width:48px;height:48px;border-radius:14px;display:flex;align-items:center;justify-content:center}
        .kpi .ic svg{width:23px;height:23px}
        .kpi .val{font-family:'Lora',serif;font-size:1.8rem;font-weight:700;line-height:1}
        .kpi .lbl{color:var(--muted);font-size:.88rem;margin-top:3px}
        .kpi.c-blue .ic{background:var(--blue-soft);color:var(--blue)}
        .kpi.c-green .ic{background:var(--green-soft);color:var(--green-d)}
        .kpi.c-amber .ic{background:var(--amber-soft);color:var(--amber)}

        .card{background:#fff;border:1px solid var(--line);border-radius:18px;box-shadow:0 16px 40px -28px rgba(15,30,52,.5);overflow:hidden;flex:1;display:flex;flex-direction:column;min-height:0}
        .tablewrap{overflow:auto}
        table.nt{width:100%;border-collapse:separate;border-spacing:0}
        table.nt thead th{position:sticky;top:0;z-index:2;background:var(--soft);color:var(--slate);text-align:left;font-size:.74rem;font-weight:700;text-transform:uppercase;letter-spacing:.6px;padding:15px 18px;border-bottom:1px solid var(--line);white-space:nowrap}
        table.nt tbody td{padding:14px 18px;border-bottom:1px solid var(--line);font-size:.93rem;vertical-align:middle}
        table.nt tbody tr:nth-child(even){background:#fcfdff}
        table.nt tbody tr:hover{background:var(--blue-soft)}
        table.nt tbody tr:last-child td{border-bottom:none}
        .cell-title{font-weight:600}
        .cell-sub{font-size:.82rem;color:var(--muted)}
        .note-preview{max-width:360px;color:var(--slate);display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden}
        .badge{display:inline-flex;align-items:center;gap:5px;padding:5px 12px;border-radius:20px;font-size:.78rem;font-weight:600}
        .badge svg{width:13px;height:13px}
        .st-locked{background:#f1f5f9;color:var(--slate)}
        .st-open{background:var(--green-soft);color:var(--green-d)}
        .acts{display:flex;gap:6px;justify-content:flex-end}
        .act{width:34px;height:34px;border-radius:9px;border:1px solid var(--line);background:#fff;cursor:pointer;display:flex;align-items:center;justify-content:center;color:var(--slate);transition:all .18s;padding:0}
        .act svg{width:16px;height:16px;stroke-width:2}
        .act.view:hover{background:var(--blue-soft);border-color:var(--blue);color:var(--blue)}
        .act.edit:hover{background:var(--green-soft);border-color:var(--green);color:var(--green-d)}
        .act.lock:hover{background:var(--amber-soft);border-color:var(--amber);color:var(--amber)}
        .act.delete:hover{background:#fef2f2;border-color:#f87171;color:var(--red)}
        .empty{padding:64px 20px;text-align:center;color:var(--muted)}
        .empty svg{width:50px;height:50px;color:#cbd5e1;margin-bottom:14px}
        .empty h3{font-family:'Lora',serif;color:var(--ink);font-size:1.3rem;margin-bottom:6px}

        .modal{display:none;position:fixed;inset:0;background:rgba(15,30,52,.55);backdrop-filter:blur(4px);align-items:center;justify-content:center;z-index:2000}
        .modal-content{background:#fff;padding:2.2rem;border-radius:20px;width:520px;max-width:92%;max-height:90vh;overflow-y:auto;position:relative;box-shadow:0 40px 90px -30px rgba(15,30,52,.6);animation:rise .28s ease}
        @keyframes rise{from{transform:translateY(24px);opacity:0}to{transform:translateY(0);opacity:1}}
        .modal-header{font-family:'Lora',serif;font-weight:700;font-size:1.3rem;margin-bottom:1.4rem}
        .modal-close{position:absolute;top:1.1rem;right:1.1rem;cursor:pointer;font-size:1.4rem;color:#94a3b8;width:34px;height:34px;display:flex;align-items:center;justify-content:center;border-radius:50%;transition:all .2s}
        .modal-close:hover{color:var(--ink);background:var(--soft)}
        .fg{margin-bottom:1.1rem}
        .fg label{display:block;margin-bottom:.45rem;font-weight:600;color:var(--slate);font-size:.85rem}
        .fg input,.fg select,.fg textarea{width:100%;padding:.75rem 1rem;border:1.5px solid var(--line);border-radius:11px;font-size:.95rem;font-family:inherit;background:var(--soft);transition:all .2s;color:var(--ink)}
        .fg textarea{min-height:130px;resize:vertical}
        .fg input:focus,.fg select:focus,.fg textarea:focus{outline:none;border-color:var(--blue);background:#fff;box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .check{display:flex;align-items:center;gap:10px;background:var(--soft);border:1px solid var(--line);border-radius:11px;padding:12px 14px}
        .check input{width:auto}
        .check .hint{font-size:.82rem;color:var(--muted)}
        .modal-footer{margin-top:1.6rem;display:flex;gap:.8rem;justify-content:flex-end}
        .btn{border:none;padding:.75rem 1.4rem;border-radius:11px;cursor:pointer;font-weight:600;font-size:.92rem;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:7px}
        .btn-cancel{background:#eef2f7;color:var(--slate)}
        .btn-cancel:hover{background:#e2e8f0}
        .btn-save{background:var(--blue);color:#fff;box-shadow:0 12px 24px -12px rgba(37,99,235,.8)}
        .btn-save:hover{background:var(--blue-d);transform:translateY(-1px)}
        .btn-danger{background:var(--red);color:#fff}
        .btn-danger:hover{background:#b91c1c}
        .view-box{background:var(--soft);border:1px solid var(--line);border-radius:12px;padding:16px;white-space:pre-wrap;line-height:1.6;color:var(--ink);font-size:.95rem}
        .view-meta{color:var(--muted);font-size:.85rem;margin-bottom:12px}

        @media(max-width:900px){.kpi-grid{grid-template-columns:1fr}}
        @media(max-width:768px){.main-content{padding:1.4rem}.note-preview{max-width:180px}}
    </style>
</head>
<body>
<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />
    <main class="main-content">
        <header class="pt-head">
            <div class="titles">
                <h1>Medical Notes</h1>
                <p>Clinical notes attached to your appointments. Lock a note to make it final.</p>
            </div>
            <button class="btn-new" onclick="openCreate()" ${empty appointments ? 'disabled title="You have no appointments to attach a note to"' : ''}>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 5v14M5 12h14"/></svg>
                New Note
            </button>
        </header>

        <c:if test="${not empty doctor}">
            <div class="doc-card">
                <div class="doc-av">${doctor.firstName.substring(0,1)}${doctor.lastName.substring(0,1)}</div>
                <div>
                    <h3>Dr. ${doctor.firstName} ${doctor.lastName}</h3>
                    <p>${doctor.specialityName}</p>
                </div>
            </div>
        </c:if>

        <c:if test="${not empty sessionScope.success}">
            <div class="flash ok"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg><c:out value="${sessionScope.success}"/></div>
            <c:remove var="success" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.error}">
            <div class="flash err"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></svg><c:out value="${sessionScope.error}"/></div>
            <c:remove var="error" scope="session"/>
        </c:if>

        <section class="kpi-grid">
            <div class="kpi c-blue"><div class="ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6M9 13h6M9 17h4"/></svg></div><div><div class="val">${totalNotes}</div><div class="lbl">Total notes</div></div></div>
            <div class="kpi c-amber"><div class="ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg></div><div><div class="val">${lockedNotes}</div><div class="lbl">Locked (final)</div></div></div>
            <div class="kpi c-green"><div class="ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/></svg></div><div><div class="val">${totalNotes - lockedNotes}</div><div class="lbl">Editable (draft)</div></div></div>
        </section>

        <div class="card">
            <div class="tablewrap">
                <c:choose>
                    <c:when test="${empty notes}">
                        <div class="empty">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6M9 13h6M9 17h4"/></svg>
                            <h3>No medical notes yet</h3>
                            <p><c:choose><c:when test="${empty appointments}">You need an appointment before you can write a note.</c:when><c:otherwise>Create your first clinical note.</c:otherwise></c:choose></p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="nt">
                            <thead>
                            <tr><th>Patient</th><th>Appointment</th><th>Note</th><th>Status</th><th style="text-align:right">Actions</th></tr>
                            </thead>
                            <tbody>
                            <c:forEach var="n" items="${notes}">
                                <tr data-id="${n.id}" data-content="<c:out value='${n.content}'/>" data-patient="<c:out value='${n.patientName}'/>" data-appt="<c:out value='${n.appointmentInfo}'/>" data-locked="${n.locked}">
                                    <td><div class="cell-title">${n.patientName}</div></td>
                                    <td><div class="cell-sub">#${n.appointmentId} · ${n.appointmentInfo}</div></td>
                                    <td><div class="note-preview"><c:out value="${n.content}"/></div></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${n.locked}"><span class="badge st-locked"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>Locked</span></c:when>
                                            <c:otherwise><span class="badge st-open">Draft</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <div class="acts">
                                            <button class="act view" type="button" title="View" onclick="openView(this)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/></svg></button>
                                            <c:if test="${not n.locked}">
                                                <button class="act edit" type="button" title="Edit" onclick="openEdit(this)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/></svg></button>
                                                <form action="${ctx}/medical-note/lock" method="post" style="display:inline" onsubmit="return confirm('Lock this note? It can no longer be edited or deleted.')"><input type="hidden" name="id" value="${n.id}"><button class="act lock" type="submit" title="Lock"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg></button></form>
                                                <button class="act delete" type="button" title="Delete" onclick="openDelete(this)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/></svg></button>
                                            </c:if>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</div>

<!-- Create Modal -->
<div id="createModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('createModal')">&times;</span>
        <div class="modal-header">New Medical Note</div>
        <form method="post" action="${ctx}/medical-note/create" onsubmit="return validateCreate()">
            <div class="fg">
                <label>Appointment</label>
                <select name="appointmentId" id="cAppt" required>
                    <option value="">Select an appointment...</option>
                    <c:forEach var="a" items="${appointments}">
                        <option value="${a.id}">#${a.id} · ${a.patientName} · ${a.date} ${a.time}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="fg">
                <label>Note content</label>
                <textarea name="content" id="cContent" placeholder="Diagnosis, observations, prescription..." required></textarea>
            </div>
            <label class="check"><input type="checkbox" name="locked" id="cLocked"><span>Lock immediately <span class="hint">(final — cannot be edited later)</span></span></label>
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('createModal')">Cancel</button>
                <button type="submit" class="btn btn-save">Create note</button>
            </div>
        </form>
    </div>
</div>

<!-- Edit Modal -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('editModal')">&times;</span>
        <div class="modal-header">Edit Medical Note</div>
        <form method="post" action="${ctx}/medical-note/update" onsubmit="return validateEdit()">
            <input type="hidden" name="id" id="eId">
            <div class="fg">
                <label>Note content</label>
                <textarea name="content" id="eContent" required></textarea>
            </div>
            <label class="check"><input type="checkbox" name="locked" id="eLocked"><span>Lock this note <span class="hint">(final — cannot be edited later)</span></span></label>
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('editModal')">Cancel</button>
                <button type="submit" class="btn btn-save">Save changes</button>
            </div>
        </form>
    </div>
</div>

<!-- View Modal -->
<div id="viewModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('viewModal')">&times;</span>
        <div class="modal-header">Medical Note</div>
        <div class="view-meta" id="vMeta"></div>
        <div class="view-box" id="vContent"></div>
        <div class="modal-footer"><button type="button" class="btn btn-cancel" onclick="closeModal('viewModal')">Close</button></div>
    </div>
</div>

<!-- Delete Modal -->
<div id="deleteModal" class="modal">
    <div class="modal-content" style="width:420px">
        <span class="modal-close" onclick="closeModal('deleteModal')">&times;</span>
        <div class="modal-header">Delete Note</div>
        <p style="margin-bottom:1.4rem;color:var(--slate)">Permanently delete this medical note? This cannot be undone.</p>
        <form method="post" action="${ctx}/medical-note/delete">
            <input type="hidden" name="id" id="dId">
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('deleteModal')">Cancel</button>
                <button type="submit" class="btn btn-danger">Delete</button>
            </div>
        </form>
    </div>
</div>

<script>
    function openCreate(){document.getElementById('createModal').style.display='flex';document.body.style.overflow='hidden';}
    function openView(btn){
        var d=btn.closest('tr').dataset;
        document.getElementById('vMeta').textContent=d.patient+'  ·  '+d.appt;
        document.getElementById('vContent').textContent=d.content;
        show('viewModal');
    }
    function openEdit(btn){
        var d=btn.closest('tr').dataset;
        document.getElementById('eId').value=d.id;
        document.getElementById('eContent').value=d.content;
        document.getElementById('eLocked').checked=false;
        show('editModal');
    }
    function openDelete(btn){document.getElementById('dId').value=btn.closest('tr').dataset.id;show('deleteModal');}
    function show(id){document.getElementById(id).style.display='flex';document.body.style.overflow='hidden';}
    function closeModal(id){document.getElementById(id).style.display='none';document.body.style.overflow='auto';}
    function validateCreate(){
        if(!document.getElementById('cAppt').value){alert('Please select an appointment.');return false;}
        if(!document.getElementById('cContent').value.trim()){alert('Note content is required.');return false;}
        return true;
    }
    function validateEdit(){
        if(!document.getElementById('eContent').value.trim()){alert('Note content is required.');return false;}
        return true;
    }
    document.querySelectorAll('.modal').forEach(function(m){m.addEventListener('click',function(e){if(e.target===m)closeModal(m.id);});});
    document.addEventListener('keydown',function(e){if(e.key==='Escape')document.querySelectorAll('.modal').forEach(function(m){if(m.style.display==='flex')closeModal(m.id);});});
</script>
</body>
</html>
