<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Book an Appointment — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@600;700&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        :root{--blue:#2563EB;--blue-d:#1d4ed8;--blue-soft:#eff4ff;--green:#10B981;--green-d:#059669;--green-soft:#e7f8f1;
            --ink:#0f1e34;--slate:#475569;--muted:#64748b;--line:#e8edf5;--soft:#f6f8fc;--red:#dc2626}
        body{font-family:'Inter',sans-serif;background:var(--soft);color:var(--ink);min-height:100vh}
        a{text-decoration:none}
        .container{max-width:1100px;margin:0 auto;padding:0 24px}

        /* Hero */
        .hero{position:relative;color:#fff;overflow:hidden;padding:64px 0 96px}
        .hero::before{content:"";position:absolute;inset:0;z-index:0;
            background:linear-gradient(150deg,rgba(11,27,49,.94),rgba(20,71,127,.86) 55%,rgba(5,150,105,.55)),
            url('https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&w=1600&q=70') center/cover}
        .hero .container{position:relative;z-index:1}
        .hero .top{display:flex;align-items:center;justify-content:space-between;margin-bottom:34px}
        .brand{display:flex;align-items:center;gap:10px;font-family:'Lora',serif;font-weight:700;font-size:22px;color:#fff}
        .brand .logo{width:38px;height:38px;border-radius:11px;background:linear-gradient(135deg,var(--blue),var(--green));display:flex;align-items:center;justify-content:center}
        .brand span{color:#6ee7b7}
        .back{display:inline-flex;align-items:center;gap:7px;color:rgba(255,255,255,.9);font-weight:500;font-size:.92rem;padding:9px 16px;border:1px solid rgba(255,255,255,.35);border-radius:10px;transition:all .2s}
        .back:hover{background:rgba(255,255,255,.14)}
        .back svg{width:16px;height:16px}
        .hero h1{font-family:'Lora',serif;font-size:2.6rem;letter-spacing:-.5px;margin-bottom:10px}
        .hero p{color:rgba(255,255,255,.85);font-size:1.05rem;max-width:560px}

        /* Search card floats over hero */
        .search-card{background:#fff;border:1px solid var(--line);border-radius:20px;box-shadow:0 30px 60px -30px rgba(15,30,52,.5);
            padding:26px;margin-top:-56px;position:relative;z-index:2}
        .search-form{display:grid;grid-template-columns:1.4fr 1fr auto;gap:16px;align-items:end}
        .fg label{display:block;font-weight:600;font-size:.82rem;color:var(--slate);margin-bottom:8px}
        .field{position:relative;display:flex;align-items:center}
        .field>svg{position:absolute;left:14px;width:18px;height:18px;color:var(--muted);pointer-events:none}
        .field .chev{position:absolute;right:14px;width:16px;height:16px;color:var(--muted);pointer-events:none}
        .field input,.field select{width:100%;padding:14px 16px 14px 42px;border:1.5px solid var(--line);border-radius:12px;
            font-size:.96rem;font-family:inherit;background:var(--soft);color:var(--ink);transition:all .2s}
        .field select{appearance:none;-webkit-appearance:none;padding-right:40px;cursor:pointer}
        .field input:focus,.field select:focus{outline:none;border-color:var(--blue);background:#fff;box-shadow:0 0 0 3px rgba(37,99,235,.13)}
        .btn-search{display:inline-flex;align-items:center;justify-content:center;gap:9px;background:var(--blue);color:#fff;border:none;
            padding:15px 28px;border-radius:12px;font-weight:600;font-size:.96rem;cursor:pointer;font-family:inherit;white-space:nowrap;
            box-shadow:0 14px 28px -14px rgba(37,99,235,.85);transition:all .2s}
        .btn-search:hover{background:var(--blue-d);transform:translateY(-2px)}
        .btn-search svg{width:18px;height:18px}

        .content{padding:44px 0 70px}
        .alert{display:flex;align-items:center;gap:10px;padding:14px 18px;border-radius:12px;font-weight:500;font-size:.92rem;margin-bottom:24px}
        .alert svg{width:18px;height:18px;flex-shrink:0}
        .alert.err{background:#fef2f2;color:var(--red);border:1px solid #fbd5d5}
        .alert.ok{background:var(--green-soft);color:var(--green-d);border:1px solid #cdeede}

        .results-head{display:flex;align-items:center;gap:10px;margin-bottom:22px}
        .results-head h3{font-family:'Lora',serif;font-size:1.5rem}
        .results-head .count{background:var(--blue-soft);color:var(--blue-d);font-weight:600;font-size:.82rem;padding:4px 12px;border-radius:20px}

        .doctors-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(320px,1fr));gap:22px}
        .doctor-card{background:#fff;border:1px solid var(--line);border-radius:18px;padding:22px;box-shadow:0 14px 34px -24px rgba(15,30,52,.4);transition:transform .25s,box-shadow .25s}
        .doctor-card:hover{transform:translateY(-6px);box-shadow:0 26px 46px -24px rgba(15,30,52,.35)}
        .doctor-header{display:flex;align-items:center;gap:14px;margin-bottom:18px}
        .doctor-avatar{width:54px;height:54px;border-radius:15px;flex-shrink:0;background:linear-gradient(135deg,var(--blue),var(--green));
            color:#fff;font-weight:700;font-size:1.1rem;display:flex;align-items:center;justify-content:center;text-transform:uppercase}
        .doctor-info h4{font-family:'Lora',serif;font-size:1.15rem;margin-bottom:3px}
        .doctor-specialty{display:inline-flex;align-items:center;gap:6px;color:var(--green-d);font-weight:600;font-size:.85rem}
        .doctor-specialty svg{width:15px;height:15px}
        .slots-section h5{display:flex;align-items:center;gap:7px;font-size:.8rem;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:var(--muted);margin-bottom:12px}
        .slots-section h5 svg{width:15px;height:15px}
        .slots-grid{display:flex;flex-wrap:wrap;gap:9px}
        .slot-card{padding:10px 15px;background:var(--blue-soft);color:var(--blue-d);border:1.5px solid transparent;border-radius:10px;
            font-weight:600;font-size:.9rem;cursor:pointer;transition:all .18s}
        .slot-card:hover{background:var(--blue);color:#fff;transform:translateY(-2px);box-shadow:0 10px 18px -8px rgba(37,99,235,.7)}

        .empty-state{background:#fff;border:1px dashed var(--line);border-radius:18px;padding:56px 24px;text-align:center;color:var(--muted)}
        .empty-state svg{width:52px;height:52px;color:#cbd5e1;margin-bottom:14px}
        .empty-state h3{font-family:'Lora',serif;color:var(--ink);font-size:1.3rem;margin-bottom:6px}

        /* Modal */
        .modal{display:none;position:fixed;inset:0;background:rgba(15,30,52,.55);backdrop-filter:blur(4px);
            align-items:center;justify-content:center;z-index:2000}
        .modal.active{display:flex}
        .modal-content{background:#fff;border-radius:20px;width:440px;max-width:92%;overflow:hidden;
            box-shadow:0 40px 90px -30px rgba(15,30,52,.6);animation:rise .28s ease}
        @keyframes rise{from{transform:translateY(24px);opacity:0}to{transform:translateY(0);opacity:1}}
        .modal-header{display:flex;align-items:center;justify-content:space-between;padding:22px 24px;
            background:linear-gradient(135deg,var(--blue),var(--green));color:#fff}
        .modal-header h3{font-family:'Lora',serif;font-size:1.2rem;display:flex;align-items:center;gap:9px}
        .modal-header h3 svg{width:20px;height:20px}
        .close-btn{background:rgba(255,255,255,.2);border:none;color:#fff;width:32px;height:32px;border-radius:9px;font-size:1.3rem;cursor:pointer;line-height:1}
        .modal-body{padding:24px}
        .info-row{display:flex;align-items:center;gap:14px;padding:13px 0;border-bottom:1px solid var(--line)}
        .info-row:last-child{border-bottom:none}
        .info-icon{width:42px;height:42px;border-radius:11px;background:var(--blue-soft);color:var(--blue);display:flex;align-items:center;justify-content:center;flex-shrink:0}
        .info-icon svg{width:20px;height:20px}
        .info-content{display:flex;flex-direction:column}
        .info-content strong{font-size:.75rem;text-transform:uppercase;letter-spacing:.5px;color:var(--muted)}
        .info-content span{font-weight:600;color:var(--ink)}
        .modal-footer{display:flex;gap:12px;padding:0 24px 24px}
        .btn{flex:1;padding:13px;border-radius:11px;font-weight:600;font-size:.95rem;cursor:pointer;border:none;font-family:inherit;transition:all .2s}
        .btn-cancel{background:#eef2f7;color:var(--slate)}
        .btn-cancel:hover{background:#e2e8f0}
        .btn-confirm{background:var(--green);color:#fff;box-shadow:0 12px 24px -12px rgba(16,185,129,.8)}
        .btn-confirm:hover{background:var(--green-d)}

        @media(max-width:720px){.search-form{grid-template-columns:1fr}.hero h1{font-size:2rem}}
    </style>
</head>
<body>
<!-- Hero -->
<section class="hero">
    <div class="container">
        <div class="top">
            <a href="${ctx}/" class="brand"><span class="logo"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg></span>Kaoutar<span>Care</span></a>
            <a href="${ctx}/patient/dashboard" class="back"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M15 18l-6-6 6-6"/></svg> My space</a>
        </div>
        <h1>Book an Appointment</h1>
        <p>Find an available specialist and pick a time slot that works for you.</p>
    </div>
</section>

<div class="container">
    <!-- Search card -->
    <div class="search-card">
        <form action="${ctx}/availability/search" method="get" class="search-form" onsubmit="return validateSearch()">
            <div class="fg">
                <label for="specialty">Medical specialty</label>
                <div class="field">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M4 3v7a5 5 0 0 0 10 0V3"/><path d="M4 3h3M11 3h3"/><path d="M14 8a5 5 0 0 0 5 5v2a4 4 0 0 1-4 4h-2"/><circle cx="20" cy="8" r="2"/></svg>
                    <select id="specialty" name="name" required>
                        <option value="" disabled ${empty searchedName ? 'selected' : ''}>Select a specialty...</option>
                        <c:forEach var="sp" items="${specialities}">
                            <option value="${sp.name}" ${searchedName == sp.name ? 'selected' : ''}>${sp.name}</option>
                        </c:forEach>
                    </select>
                    <svg class="chev" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6"/></svg>
                </div>
            </div>
            <div class="fg">
                <label for="searchDate">Preferred date</label>
                <div class="field">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                    <input type="date" id="searchDate" name="date" value="${searchedDate}" required>
                </div>
            </div>
            <button type="submit" class="btn-search">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></svg>
                Search
            </button>
        </form>
    </div>

    <div class="content">
        <c:if test="${not empty error}">
            <div class="alert err"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></svg>${error}</div>
        </c:if>
        <c:if test="${not empty sessionScope.success}">
            <div class="alert ok"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg>${sessionScope.success}</div>
            <c:remove var="success" scope="session"/>
        </c:if>

        <c:if test="${not empty doctorsWithSlots}">
            <div class="results-head">
                <h3>Available doctors</h3>
                <span class="count">${searchedName} · ${searchedDate}</span>
            </div>
            <div class="doctors-grid">
                <c:forEach var="entry" items="${doctorsWithSlots}">
                    <div class="doctor-card">
                        <div class="doctor-header">
                            <div class="doctor-avatar">${entry.key.firstName.substring(0,1)}${entry.key.lastName.substring(0,1)}</div>
                            <div class="doctor-info">
                                <h4>Dr. ${entry.key.firstName} ${entry.key.lastName}</h4>
                                <span class="doctor-specialty"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M8 2v4a4 4 0 0 0 8 0V2"/><path d="M6 4a4 4 0 0 0-2 3.5V11a6 6 0 0 0 12 0V7.5A4 4 0 0 0 14 4"/><circle cx="18" cy="16" r="3"/></svg>${entry.key.speciality.name}</span>
                            </div>
                        </div>
                        <div class="slots-section">
                            <h5><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg>Available slots</h5>
                            <div class="slots-grid">
                                <c:forEach var="slot" items="${entry.value}">
                                    <div class="slot-card" onclick="openModal('${entry.key.firstName}','${entry.key.lastName}','${entry.key.speciality.name}','${searchedDate}','${slot}')">${slot}</div>
                                </c:forEach>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty doctorsWithSlots and not empty searchedName}">
            <div class="empty-state">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/><path d="m9 16 2 2 4-4"/></svg>
                <h3>No slots available</h3>
                <p>Try another specialty or a different date.</p>
            </div>
        </c:if>
    </div>
</div>

<!-- Booking Modal -->
<div id="appointmentModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m22 4-10 10-3-3"/></svg>Confirm appointment</h3>
            <button class="close-btn" onclick="closeModal()">&times;</button>
        </div>
        <div class="modal-body">
            <div class="info-row">
                <div class="info-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M8 2v4a4 4 0 0 0 8 0V2"/><path d="M6 4a4 4 0 0 0-2 3.5V11a6 6 0 0 0 12 0V7.5A4 4 0 0 0 14 4"/><circle cx="18" cy="16" r="3"/></svg></div>
                <div class="info-content"><strong>Doctor</strong><span id="modalDoctor"></span></div>
            </div>
            <div class="info-row">
                <div class="info-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M4 3v7a5 5 0 0 0 10 0V3"/><circle cx="20" cy="8" r="2"/></svg></div>
                <div class="info-content"><strong>Specialty</strong><span id="modalSpecialty"></span></div>
            </div>
            <div class="info-row">
                <div class="info-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></svg></div>
                <div class="info-content"><strong>Date &amp; time</strong><span id="modalDate"></span></div>
            </div>
        </div>
        <div class="modal-footer">
            <button class="btn btn-cancel" onclick="closeModal()">Cancel</button>
            <button class="btn btn-confirm" onclick="confirmAppointment()">Confirm booking</button>
        </div>
    </div>
</div>

<form id="appointmentForm" action="${ctx}/appointment/create" method="post" style="display:none;">
    <input type="hidden" name="firstName" id="formDoctorFirstName">
    <input type="hidden" name="lastName" id="formDoctorLastName">
    <input type="hidden" name="startAt" id="formStartAt">
    <input type="hidden" name="endAt" id="formEndAt">
</form>

<script>
    const appointmentDuration = 30;
    let selectedFirstName=null, selectedLastName=null, selectedStartAt=null, selectedEndAt=null;
    function pad(n){return n.toString().padStart(2,'0');}

    function openModal(firstName, lastName, specialty, date, timeSlot){
        selectedFirstName=firstName; selectedLastName=lastName;
        selectedStartAt=date+"T"+timeSlot+":00";
        const startDate=new Date(date+"T"+timeSlot);
        const endDate=new Date(startDate.getTime()+appointmentDuration*60000);
        selectedEndAt=endDate.getFullYear()+"-"+pad(endDate.getMonth()+1)+"-"+pad(endDate.getDate())+"T"+pad(endDate.getHours())+":"+pad(endDate.getMinutes())+":00";
        document.getElementById('modalDoctor').textContent='Dr. '+firstName+' '+lastName;
        document.getElementById('modalSpecialty').textContent=specialty;
        document.getElementById('modalDate').textContent=date+' at '+timeSlot;
        document.getElementById('appointmentModal').classList.add('active');
        document.body.style.overflow='hidden';
    }
    function closeModal(){document.getElementById('appointmentModal').classList.remove('active');document.body.style.overflow='auto';}
    function confirmAppointment(){
        if(!selectedFirstName||!selectedLastName||!selectedStartAt||!selectedEndAt){alert('Missing information');return;}
        document.getElementById('formDoctorFirstName').value=selectedFirstName;
        document.getElementById('formDoctorLastName').value=selectedLastName;
        document.getElementById('formStartAt').value=selectedStartAt;
        document.getElementById('formEndAt').value=selectedEndAt;
        closeModal();
        document.getElementById('appointmentForm').submit();
    }
    function validateSearch(){
        const s=document.getElementById('specialty').value.trim();
        const d=document.getElementById('searchDate').value;
        if(!s||!d){alert('Please select a specialty and a date.');return false;}
        return true;
    }
    document.addEventListener('click',function(e){if(e.target.id==='appointmentModal')closeModal();});
    document.addEventListener('DOMContentLoaded',function(){
        const today=new Date().toISOString().split('T')[0];
        document.getElementById('searchDate').setAttribute('min',today);
    });
</script>
</body>
</html>
