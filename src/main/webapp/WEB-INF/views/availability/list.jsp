<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Availabilities — KaoutarCare</title>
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

        /* Doctor card */
        .doc-card{display:flex;align-items:center;gap:16px;background:#fff;border:1px solid var(--line);border-radius:16px;padding:18px 22px;box-shadow:0 12px 30px -22px rgba(15,30,52,.4)}
        .doc-av{width:52px;height:52px;border-radius:14px;flex-shrink:0;background:linear-gradient(135deg,var(--blue),var(--green));color:#fff;font-weight:700;font-size:1.05rem;display:flex;align-items:center;justify-content:center;text-transform:uppercase}
        .doc-card h3{font-family:'Lora',serif;font-size:1.15rem}
        .doc-card p{color:var(--muted);font-size:.9rem;margin-top:2px}
        .doc-card .spec{display:inline-flex;align-items:center;gap:6px;color:var(--green-d);font-weight:600}
        .doc-card .spec svg{width:15px;height:15px}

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
        table.av{width:100%;border-collapse:separate;border-spacing:0}
        table.av thead th{position:sticky;top:0;z-index:2;background:var(--soft);color:var(--slate);text-align:left;font-size:.74rem;font-weight:700;text-transform:uppercase;letter-spacing:.6px;padding:15px 18px;border-bottom:1px solid var(--line);white-space:nowrap}
        table.av tbody td{padding:14px 18px;border-bottom:1px solid var(--line);font-size:.93rem;vertical-align:middle}
        table.av tbody tr:nth-child(even){background:#fcfdff}
        table.av tbody tr:hover{background:var(--blue-soft)}
        table.av tbody tr:last-child td{border-bottom:none}
        .id-tag{font-family:monospace;font-weight:600;color:var(--slate);background:var(--soft);padding:3px 9px;border-radius:7px;font-size:.85rem}
        .time-tag{display:inline-flex;align-items:center;gap:6px;font-weight:600}
        .time-tag svg{width:14px;height:14px;color:var(--muted)}
        .badge{display:inline-flex;align-items:center;gap:5px;padding:5px 12px;border-radius:20px;font-size:.78rem;font-weight:600}
        .badge svg{width:13px;height:13px}
        .st-available{background:var(--green-soft);color:var(--green-d)}
        .st-onleave{background:var(--amber-soft);color:var(--amber)}
        .st-unavailable{background:#fef2f2;color:var(--red)}
        .acts{display:flex;gap:6px;justify-content:flex-end}
        .act{width:34px;height:34px;border-radius:9px;border:1px solid var(--line);background:#fff;cursor:pointer;display:flex;align-items:center;justify-content:center;color:var(--slate);transition:all .18s;padding:0}
        .act svg{width:16px;height:16px;stroke-width:2}
        .act.edit:hover{background:var(--green-soft);border-color:var(--green);color:var(--green-d)}
        .act.delete:hover{background:#fef2f2;border-color:#f87171;color:var(--red)}
        .empty{padding:64px 20px;text-align:center;color:var(--muted)}
        .empty svg{width:50px;height:50px;color:#cbd5e1;margin-bottom:14px}
        .empty h3{font-family:'Lora',serif;color:var(--ink);font-size:1.3rem;margin-bottom:6px}

        /* Modals */
        .modal{display:none;position:fixed;inset:0;background:rgba(15,30,52,.55);backdrop-filter:blur(4px);align-items:center;justify-content:center;z-index:2000}
        .modal-content{background:#fff;padding:2.2rem;border-radius:20px;width:480px;max-width:92%;max-height:90vh;overflow-y:auto;position:relative;box-shadow:0 40px 90px -30px rgba(15,30,52,.6);animation:rise .28s ease}
        @keyframes rise{from{transform:translateY(24px);opacity:0}to{transform:translateY(0);opacity:1}}
        .modal-header{font-family:'Lora',serif;font-weight:700;font-size:1.3rem;margin-bottom:1.4rem}
        .modal-close{position:absolute;top:1.1rem;right:1.1rem;cursor:pointer;font-size:1.4rem;color:#94a3b8;width:34px;height:34px;display:flex;align-items:center;justify-content:center;border-radius:50%;transition:all .2s}
        .modal-close:hover{color:var(--ink);background:var(--soft)}
        .fg{margin-bottom:1.1rem}
        .fg label{display:block;margin-bottom:.45rem;font-weight:600;color:var(--slate);font-size:.85rem}
        .fg input,.fg select{width:100%;padding:.75rem 1rem;border:1.5px solid var(--line);border-radius:11px;font-size:.95rem;font-family:inherit;background:var(--soft);transition:all .2s;color:var(--ink)}
        .fg input:focus,.fg select:focus{outline:none;border-color:var(--blue);background:#fff;box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .frow{display:grid;grid-template-columns:1fr 1fr;gap:1rem}
        .date-warning{font-size:.82rem;color:var(--amber);margin-top:.4rem;display:none;font-weight:600}
        .modal-footer{margin-top:1.6rem;display:flex;gap:.8rem;justify-content:flex-end}
        .btn{border:none;padding:.75rem 1.4rem;border-radius:11px;cursor:pointer;font-weight:600;font-size:.92rem;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:7px}
        .btn-cancel{background:#eef2f7;color:var(--slate)}
        .btn-cancel:hover{background:#e2e8f0}
        .btn-save{background:var(--blue);color:#fff;box-shadow:0 12px 24px -12px rgba(37,99,235,.8)}
        .btn-save:hover{background:var(--blue-d);transform:translateY(-1px)}
        .btn-delete-confirm{background:var(--red)}
        .btn-delete-confirm:hover{background:#b91c1c}
        .del-warn{margin-bottom:1.4rem;color:var(--slate);background:#fef2f2;border:1px solid #fbd5d5;border-radius:12px;padding:14px 16px;font-size:.92rem}

        .overlay{display:none;position:fixed;inset:0;background:rgba(15,30,52,.4);z-index:999}
        .overlay.active{display:block}
        @media(max-width:900px){.kpi-grid{grid-template-columns:1fr}}
        @media(max-width:768px){.main-content{padding:1.4rem}.frow{grid-template-columns:1fr}}
    </style>
</head>
<body>
<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />
    <main class="main-content">
        <header class="pt-head">
            <div class="titles">
                <h1>My Availabilities</h1>
                <p>Set the days and hours when you're open for appointments.</p>
            </div>
            <button class="btn-new" onclick="openCreateModal()">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 5v14M5 12h14"/></svg>
                New Availability
            </button>
        </header>

        <c:if test="${not empty doctor}">
            <div class="doc-card">
                <div class="doc-av">${doctor.firstName.substring(0,1)}${doctor.lastName.substring(0,1)}</div>
                <div>
                    <h3>Dr. ${doctor.firstName} ${doctor.lastName}</h3>
                    <p class="spec"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M8 2v4a4 4 0 0 0 8 0V2"/><path d="M6 4a4 4 0 0 0-2 3.5V11a6 6 0 0 0 12 0V7.5A4 4 0 0 0 14 4"/><circle cx="18" cy="16" r="3"/></svg>${doctor.specialityName}</p>
                </div>
            </div>
        </c:if>

        <c:if test="${not empty sessionScope.success}">
            <div class="flash ok"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg><c:out value="${sessionScope.success}"/></div>
            <c:remove var="success" scope="session"/>
        </c:if>
        <c:if test="${not empty error}">
            <div class="flash err"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></svg><c:out value="${error}"/></div>
        </c:if>

        <!-- KPIs -->
        <section class="kpi-grid">
            <div class="kpi c-blue"><div class="ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg></div><div><div class="val" id="kTotal">0</div><div class="lbl">Total slots</div></div></div>
            <div class="kpi c-green"><div class="ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg></div><div><div class="val" id="kAvail">0</div><div class="lbl">Available</div></div></div>
            <div class="kpi c-amber"><div class="ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="m15 9-6 6M9 9l6 6"/></svg></div><div><div class="val" id="kOff">0</div><div class="lbl">On leave / Unavailable</div></div></div>
        </section>

        <!-- Table -->
        <div class="card">
            <div class="tablewrap">
                <c:choose>
                    <c:when test="${empty availabilities}">
                        <div class="empty">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                            <h3>No availabilities yet</h3>
                            <p>Create your first availability to start receiving appointments.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="av">
                            <thead>
                            <tr><th>ID</th><th>Date</th><th>Start</th><th>End</th><th>Status</th><th style="text-align:right">Actions</th></tr>
                            </thead>
                            <tbody id="availBody">
                            <c:forEach var="avail" items="${availabilities}">
                                <tr data-id="${avail.id}" data-day="${avail.day}" data-starttime="${avail.startTime}" data-endtime="${avail.endTime}" data-status="${avail.status}">
                                    <td><span class="id-tag">#${avail.id}</span></td>
                                    <td>${avail.day}</td>
                                    <td><span class="time-tag"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>${avail.startTime}</span></td>
                                    <td>${avail.endTime}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${avail.status == 'AVAILABLE'}"><span class="badge st-available"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>Available</span></c:when>
                                            <c:when test="${avail.status == 'ON_LEAVE'}"><span class="badge st-onleave">On leave</span></c:when>
                                            <c:otherwise><span class="badge st-unavailable">Unavailable</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <div class="acts">
                                            <button class="act edit" onclick="openEditModal(this)" title="Edit" type="button"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/></svg></button>
                                            <button class="act delete" onclick="openDeleteModal(this)" title="Delete" type="button"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/><path d="M10 11v6M14 11v6"/></svg></button>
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
        <div class="modal-header">New Availability</div>
        <form id="createForm" method="post" action="${ctx}/availability/create" onsubmit="return validateCreateTimes()">
            <div class="fg">
                <label>Date</label>
                <input type="date" name="day" id="createDay" required>
                <div id="createDayWarning" class="date-warning">This date is in the past</div>
            </div>
            <div class="frow">
                <div class="fg"><label>Start time</label><input type="time" name="startTime" id="createStartTime" required></div>
                <div class="fg"><label>End time</label><input type="time" name="endTime" id="createEndTime" required></div>
            </div>
            <div class="fg">
                <label>Status</label>
                <select name="status" required>
                    <option value="">Select a status</option>
                    <option value="AVAILABLE">Available</option>
                    <option value="ON_LEAVE">On leave</option>
                    <option value="UNAVAILABLE">Unavailable</option>
                </select>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('createModal')">Cancel</button>
                <button type="submit" class="btn btn-save">Create</button>
            </div>
        </form>
    </div>
</div>

<!-- Edit Modal -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="modal-close" onclick="closeModal('editModal')">&times;</span>
        <div class="modal-header">Edit Availability</div>
        <form id="editForm" method="post" action="${ctx}/availability/update" onsubmit="return validateEditTimes()">
            <input type="hidden" name="id" id="editId">
            <div class="fg">
                <label>Date</label>
                <input type="date" name="day" id="editDay" required>
                <div id="editDayWarning" class="date-warning">This date is in the past</div>
            </div>
            <div class="frow">
                <div class="fg"><label>Start time</label><input type="time" name="startTime" id="editStartTime" required></div>
                <div class="fg"><label>End time</label><input type="time" name="endTime" id="editEndTime" required></div>
            </div>
            <div class="fg">
                <label>Status</label>
                <select name="status" id="editStatus" required>
                    <option value="">Select a status</option>
                    <option value="AVAILABLE">Available</option>
                    <option value="ON_LEAVE">On leave</option>
                    <option value="UNAVAILABLE">Unavailable</option>
                </select>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('editModal')">Cancel</button>
                <button type="submit" class="btn btn-save">Save changes</button>
            </div>
        </form>
    </div>
</div>

<!-- Delete Modal -->
<div id="deleteModal" class="modal">
    <div class="modal-content" style="width:420px">
        <span class="modal-close" onclick="closeModal('deleteModal')">&times;</span>
        <div class="modal-header">Delete Availability</div>
        <div class="del-warn">Are you sure you want to delete this availability? This action cannot be undone.</div>
        <form id="deleteForm" method="post" action="${ctx}/availability/delete">
            <input type="hidden" name="id" id="deleteId">
            <div class="modal-footer">
                <button type="button" class="btn btn-cancel" onclick="closeModal('deleteModal')">Cancel</button>
                <button type="submit" class="btn btn-save btn-delete-confirm">Delete</button>
            </div>
        </form>
    </div>
</div>

<script>
    function openCreateModal(){document.getElementById('createModal').style.display='flex';document.body.style.overflow='hidden';}

    function openEditModal(btn){
        const tr=btn.closest('tr');
        document.getElementById('editId').value=tr.dataset.id;
        document.getElementById('editDay').value=tr.dataset.day;
        document.getElementById('editStartTime').value=tr.dataset.starttime;
        document.getElementById('editEndTime').value=tr.dataset.endtime;
        document.getElementById('editStatus').value=tr.dataset.status;
        checkPastDate('editDay','editDayWarning');
        document.getElementById('editModal').style.display='flex';document.body.style.overflow='hidden';
    }

    function openDeleteModal(btn){
        document.getElementById('deleteId').value=btn.closest('tr').dataset.id;
        document.getElementById('deleteModal').style.display='flex';document.body.style.overflow='hidden';
    }

    function closeModal(id){document.getElementById(id).style.display='none';document.body.style.overflow='auto';}

    function checkPastDate(inputId,warningId){
        const input=document.getElementById(inputId);const warning=document.getElementById(warningId);
        const today=new Date().toISOString().split('T')[0];
        warning.style.display=(input.value&&input.value<today)?'block':'none';
    }

    function validateTimes(day,start,end){
        if(!day){alert('Please select a date.');return false;}
        if(!start||!end){alert('Please fill in both start and end times.');return false;}
        if(end<=start){alert('End time must be strictly after start time.');return false;}
        return true;
    }
    function validateCreateTimes(){return validateTimes(document.getElementById('createDay').value,document.getElementById('createStartTime').value,document.getElementById('createEndTime').value);}
    function validateEditTimes(){return validateTimes(document.getElementById('editDay').value,document.getElementById('editStartTime').value,document.getElementById('editEndTime').value);}

    document.getElementById('createDay').addEventListener('change',function(){checkPastDate('createDay','createDayWarning');});
    document.getElementById('editDay').addEventListener('change',function(){checkPastDate('editDay','editDayWarning');});

    document.querySelectorAll('.modal').forEach(function(m){m.addEventListener('click',function(e){if(e.target===m)closeModal(m.id);});});
    document.addEventListener('keydown',function(e){if(e.key==='Escape')document.querySelectorAll('.modal').forEach(function(m){if(m.style.display==='flex')closeModal(m.id);});});

    // KPI counters
    (function(){
        var rows=document.querySelectorAll('#availBody tr');
        var avail=0,off=0;
        rows.forEach(function(r){ if(r.dataset.status==='AVAILABLE')avail++; else off++; });
        document.getElementById('kTotal').textContent=rows.length;
        document.getElementById('kAvail').textContent=avail;
        document.getElementById('kOff').textContent=off;
    })();
</script>
</body>
</html>
