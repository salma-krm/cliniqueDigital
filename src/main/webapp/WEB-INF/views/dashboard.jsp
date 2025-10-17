<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des Patients — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@400;500;600;700&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root{
            --cream: #FAF8F5;
            --white: #FFFFFF;
            --charcoal: #2D2D2D;
            --gray: #6B7280;
            --light-gray: #E5E7EB;
            --teal: #0A7373;
            --teal-dark: #085858;
            --teal-light: #E6F3F3;
            --coral: #E07856;
            --coral-dark: #C96543;
            --container: 1400px;
            --radius: 8px;
            --sidebar-width: 280px;
        }

        *{box-sizing:border-box;margin:0;padding:0}
        html{scroll-behavior:smooth}
        body{
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background: var(--cream);
            color:var(--charcoal);
            -webkit-font-smoothing:antialiased;
            line-height:1.7;
            font-size:16px;
        }

        h1,h2,h3,h4{
            font-family: 'Lora', Georgia, serif;
            font-weight:600;
            line-height:1.2;
        }

        .dashboard-container{
            display:flex;
            min-height:100vh;
        }

        .sidebar{
            width:var(--sidebar-width);
            background:var(--white);
            border-right:1px solid var(--light-gray);
            padding:32px 0;
            position:fixed;
            height:100vh;
            overflow-y:auto;
        }

        .sidebar-brand{
            font-family: 'Lora', serif;
            font-weight:600;
            font-size:24px;
            color:var(--charcoal);
            text-decoration:none;
            padding:0 32px;
            display:block;
            margin-bottom:48px;
            letter-spacing:-0.5px;
        }

        .sidebar-nav{
            list-style:none;
        }

        .nav-section{
            margin-bottom:32px;
        }

        .nav-section-title{
            font-size:12px;
            text-transform:uppercase;
            letter-spacing:1px;
            color:var(--gray);
            font-weight:600;
            padding:0 32px;
            margin-bottom:12px;
        }

        .nav-item{
            margin-bottom:4px;
        }

        .nav-link{
            display:flex;
            align-items:center;
            gap:12px;
            padding:12px 32px;
            color:var(--gray);
            text-decoration:none;
            font-weight:400;
            font-size:15px;
            transition: all 0.3s;
            border-left:3px solid transparent;
        }

        .nav-link:hover{
            background:var(--cream);
            color:var(--charcoal);
        }

        .nav-link.active{
            background:var(--teal-light);
            color:var(--teal);
            border-left-color:var(--teal);
            font-weight:500;
        }

        .nav-icon{
            font-size:20px;
        }

        .main-content{
            margin-left:var(--sidebar-width);
            flex:1;
            padding:32px;
        }

        .page-header{
            background:var(--white);
            padding:32px;
            border-radius:var(--radius);
            margin-bottom:32px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            flex-wrap:wrap;
            gap:20px;
        }

        .page-title{
            font-size:32px;
            color:var(--charcoal);
            margin:0;
        }

        .header-actions{
            display:flex;
            gap:12px;
            align-items:center;
        }

        .btn{
            display:inline-flex;
            align-items:center;
            justify-content:center;
            gap:8px;
            padding:12px 24px;
            border-radius:var(--radius);
            font-weight:500;
            cursor:pointer;
            border:none;
            text-decoration:none;
            font-size:15px;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
        }

        .btn-primary{
            background:var(--teal);
            color:var(--white);
        }
        .btn-primary:hover{
            background:var(--teal-dark);
        }

        .btn-secondary{
            background:var(--white);
            color:var(--charcoal);
            border:1px solid var(--light-gray);
        }
        .btn-secondary:hover{
            background:var(--cream);
        }

        .btn-danger{
            background:#DC2626;
            color:var(--white);
        }
        .btn-danger:hover{
            background:#B91C1C;
        }

        .stats-grid{
            display:grid;
            grid-template-columns:repeat(4, 1fr);
            gap:24px;
            margin-bottom:32px;
        }

        .stat-card{
            background:var(--white);
            padding:28px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
        }

        .stat-header{
            display:flex;
            justify-content:space-between;
            align-items:flex-start;
            margin-bottom:16px;
        }

        .stat-icon{
            width:48px;
            height:48px;
            border-radius:var(--radius);
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:24px;
        }

        .stat-icon.teal{ background:var(--teal-light); }
        .stat-icon.coral{ background:#FEF3F0; }
        .stat-icon.yellow{ background:#FEF9E7; }
        .stat-icon.green{ background:#F0FDF4; }

        .stat-value{
            font-family:'Lora', serif;
            font-size:36px;
            font-weight:600;
            color:var(--charcoal);
            line-height:1;
            margin-bottom:8px;
        }

        .stat-label{
            color:var(--gray);
            font-size:14px;
            font-weight:500;
        }

        .content-header{
            background:var(--white);
            padding:24px;
            border-radius:var(--radius);
            margin-bottom:24px;
            display:flex;
            gap:16px;
            flex-wrap:wrap;
            align-items:center;
        }

        .search-box{
            flex:1;
            min-width:300px;
            position:relative;
        }

        .search-input{
            width:100%;
            padding:12px 16px 12px 44px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
            font-size:15px;
            font-family:inherit;
            background:var(--cream);
            transition: border-color 0.3s;
        }

        .search-input:focus{
            outline:none;
            border-color:var(--teal);
            background:var(--white);
        }

        .search-icon{
            position:absolute;
            left:16px;
            top:50%;
            transform:translateY(-50%);
            color:var(--gray);
        }

        .filter-group{
            display:flex;
            gap:12px;
        }

        select.filter-select{
            padding:12px 16px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
            font-size:15px;
            font-family:inherit;
            background:var(--white);
            color:var(--charcoal);
            cursor:pointer;
        }

        .data-table-container{
            background:var(--white);
            border-radius:var(--radius);
            overflow:hidden;
        }

        .data-table{
            width:100%;
            border-collapse:collapse;
        }

        .data-table thead{
            background:var(--cream);
        }

        .data-table th{
            padding:16px 20px;
            text-align:left;
            font-weight:600;
            font-size:13px;
            text-transform:uppercase;
            letter-spacing:0.5px;
            color:var(--charcoal);
            border-bottom:1px solid var(--light-gray);
        }

        .data-table td{
            padding:20px;
            border-bottom:1px solid var(--light-gray);
            font-size:15px;
        }

        .data-table tbody tr{
            transition: background 0.2s;
        }

        .data-table tbody tr:hover{
            background:var(--cream);
        }

        .patient-info{
            display:flex;
            align-items:center;
            gap:12px;
        }

        .patient-avatar{
            width:40px;
            height:40px;
            border-radius:50%;
            background:var(--teal-light);
            color:var(--teal);
            display:flex;
            align-items:center;
            justify-content:center;
            font-weight:600;
            font-size:16px;
        }

        .patient-details{
            display:flex;
            flex-direction:column;
        }

        .patient-name{
            font-weight:500;
            color:var(--charcoal);
        }

        .patient-id{
            font-size:13px;
            color:var(--gray);
        }

        .badge{
            display:inline-flex;
            padding:4px 12px;
            border-radius:24px;
            font-size:13px;
            font-weight:500;
        }

        .badge.success{
            background:#F0FDF4;
            color:#16A34A;
        }

        .badge.male{
            background:#E0F2FE;
            color:#0369A1;
        }

        .badge.female{
            background:#FCE7F3;
            color:#BE185D;
        }

        .action-buttons{
            display:flex;
            gap:8px;
        }

        .btn-icon{
            width:36px;
            height:36px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
            background:var(--white);
            display:flex;
            align-items:center;
            justify-content:center;
            cursor:pointer;
            transition: all 0.3s;
            font-size:16px;
        }

        .btn-icon:hover{
            background:var(--cream);
            border-color:var(--teal);
            color:var(--teal);
        }

        .btn-icon.delete:hover{
            border-color:#DC2626;
            color:#DC2626;
        }

        .modal{
            display:none;
            position:fixed;
            top:0;
            left:0;
            width:100%;
            height:100%;
            background:rgba(0,0,0,0.5);
            z-index:2000;
            align-items:center;
            justify-content:center;
            padding:20px;
        }

        .modal.active{
            display:flex;
        }

        .modal-content{
            background:var(--white);
            border-radius:var(--radius);
            max-width:700px;
            width:100%;
            max-height:90vh;
            overflow-y:auto;
        }

        .modal-header{
            padding:24px 32px;
            border-bottom:1px solid var(--light-gray);
            display:flex;
            justify-content:space-between;
            align-items:center;
        }

        .modal-title{
            font-size:24px;
            margin:0;
        }

        .modal-close{
            width:32px;
            height:32px;
            border-radius:50%;
            border:none;
            background:var(--cream);
            cursor:pointer;
            display:flex;
            align-items:center;
            justify-content:center;
            transition: background 0.3s;
        }

        .modal-close:hover{
            background:var(--light-gray);
        }

        .modal-body{
            padding:32px;
        }

        .form-group{
            margin-bottom:24px;
        }

        .form-label{
            display:block;
            font-weight:500;
            font-size:14px;
            color:var(--charcoal);
            margin-bottom:8px;
        }

        .form-input{
            width:100%;
            padding:12px 16px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
            font-size:15px;
            font-family:inherit;
            background:var(--white);
            transition: border-color 0.3s;
        }

        .form-input:focus{
            outline:none;
            border-color:var(--teal);
        }

        .form-row{
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:16px;
        }

        .modal-footer{
            padding:24px 32px;
            border-top:1px solid var(--light-gray);
            display:flex;
            gap:12px;
            justify-content:flex-end;
        }

        .alert{
            padding:16px 20px;
            border-radius:var(--radius);
            margin-bottom:24px;
            display:flex;
            align-items:center;
            gap:12px;
        }

        .alert.success{
            background:#F0FDF4;
            color:#16A34A;
            border:1px solid #BBF7D0;
        }

        .alert.error{
            background:#FEF2F2;
            color:#DC2626;
            border:1px solid #FECACA;
        }

        @media (max-width:1200px){
            .stats-grid{ grid-template-columns:repeat(2, 1fr); }
        }

        @media (max-width:768px){
            .sidebar{
                transform:translateX(-100%);
                transition: transform 0.3s;
                z-index:1000;
            }
            .sidebar.open{
                transform:translateX(0);
            }
            .main-content{
                margin-left:0;
                padding:16px;
            }
            .stats-grid{ grid-template-columns:1fr; }
            .content-header{
                flex-direction:column;
                align-items:stretch;
            }
            .search-box{
                min-width:auto;
            }
            .data-table-container{
                overflow-x:auto;
            }
            .form-row{
                grid-template-columns:1fr;
            }
        }
    </style>
</head>
<body>
<div class="dashboard-container">
<aside class="sidebar" id="sidebar">
    <a href="${pageContext.request.contextPath}/" class="sidebar-brand">KaoutarCare</a>

    <ul class="sidebar-nav">
        <li class="nav-section">
            <div class="nav-section-title">Principal</div>
            <ul>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/dashboard" class="nav-link">
                        <span class="nav-icon">📊</span>
                        <span>Tableau de bord</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/patient" class="nav-link active">
                        <span class="nav-icon">👥</span>
                        <span>Patients</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/appointments" class="nav-link">
                        <span class="nav-icon">📅</span>
                        <span>Rendez-vous</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/medical-records" class="nav-link">
                        <span class="nav-icon">📋</span>
                        <span>Dossiers médicaux</span>
                    </a>
                </li>
            </ul>
        </li>

        <li class="nav-section">
            <div class="nav-section-title">Gestion</div>
            <ul>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/doctors" class="nav-link">
                        <span class="nav-icon">👨‍⚕️</span>
                        <span>Médecins</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/messages" class="nav-link">
                        <span class="nav-icon">💬</span>
                        <span>Messages</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/settings" class="nav-link">
                        <span class="nav-icon">⚙️</span>
                        <span>Paramètres</span>
                    </a>
                </li>
            </ul>
        </li>
    </ul>
</aside>

<main class="main-content">
<header class="page-header">
    <h1 class="page-title">Gestion des Patients</h1>
    <div class="header-actions">
        <button class="btn btn-secondary" onclick="exportPatients()">
            📥 Exporter
        </button>
        <button class="btn btn-primary" onclick="openCreateModal()">
            ➕ Nouveau patient
        </button>
    </div>
</header>

<div id="alertContainer"></div>

<div class="stats-grid">
    <div class="stat-card">
        <div class="stat-header">
            <div class="stat-icon teal">👥</div>
        </div>
        <div class="stat-value">${totalPatients}</div>
        <div class="stat-label">Total patients</div>
    </div>

    <div class="stat-card">
        <div class="stat-header">
            <div class="stat-icon coral">🚹</div>
        </div>
        <div class="stat-value" id="maleCount">0</div>
        <div class="stat-label">Hommes</div>
    </div>

    <div class="stat-card">
        <div class="stat-header">
            <div class="stat-icon coral">🚺</div>
        </div>
        <div class="stat-value" id="femaleCount">0</div>
        <div class="stat-label">Femmes</div>
    </div>

    <div class="stat-card">
        <div class="stat-header">
            <div class="stat-icon green">✅</div>
        </div>
        <div class="stat-value" id="newPatientsMonth">0</div>
        <div class="stat-label">Nouveaux ce mois</div>
    </div>
</div>

<div class="content-header">
    <div class="search-box">
        <span class="search-icon">🔍</span>
        <input type="text" id="searchInput" class="search-input" placeholder="Rechercher un patient par nom, email ou CIN...">
    </div>
    <div class="filter-group">
        <select class="filter-select" id="sexFilter" onchange="filterTable()">
            <option value="">Tous les sexes</option>
            <option value="M">Masculin</option>
            <option value="F">Féminin</option>
        </select>
        <select class="filter-select" id="bloodFilter" onchange="filterTable()">
            <option value="">Tous les groupes sanguins</option>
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

<div class="data-table-container">
<table class="data-table">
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
<tbody id="patientTableBody">
<c:forEach var="patient" items="${patients}">
    <tr data-patient-id="${patient.id}">
    <td>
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
    <td>${patient.cin}</td>
    <td><fmt:formatDate value="${patient.birthDate}" pattern="dd/MM/yyyy"/></td>
    <td>
    <span class="badge ${patient.sex == 'M' ? 'male' : 'female'}">
    ${patient.sex == 'M' ?