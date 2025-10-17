<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Gestion des Départements</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        /* 🌙 RESET */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }

        body {
            background: #f4f6fa;
            color: #2c3e50;
            display: flex;
            height: 100vh;
            overflow: hidden;
        }

        /* ⚙️ CONTAINER GÉNÉRAL */
        .dashboard-container {
            display: flex;
            width: 100%;
            height: 100vh;
        }

        /* 🧭 SIDEBAR */
        .sidebar {
            width: 280px;
            background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%);
            color: white;
            padding: 2rem 1rem;
            position: relative;
            transition: all 0.3s ease;
            flex-shrink: 0;
        }

        .sidebar.collapsed {
            transform: translateX(-100%);
            position: fixed;
            z-index: 1000;
        }

        .sidebar-brand {
            display: block;
            font-size: 1.5rem;
            font-weight: 700;
            color: white;
            text-decoration: none;
            margin-bottom: 2rem;
            text-align: center;
        }

        .sidebar-brand span {
            color: #00bfa6;
        }

        .sidebar-nav {
            list-style: none;
        }

        .nav-section-title {
            font-size: 0.85rem;
            text-transform: uppercase;
            opacity: 0.6;
            margin-bottom: 0.8rem;
        }

        .nav-item {
            margin-bottom: 1rem;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 1rem;
            color: white;
            text-decoration: none;
            padding: 0.8rem 1rem;
            border-radius: 10px;
            transition: background 0.3s ease;
        }

        .nav-link:hover, .nav-link.active {
            background: rgba(255,255,255,0.1);
        }

        /* 🔘 TOGGLE BUTTON */
        .sidebar-toggle {
            position: fixed;
            top: 1rem;
            left: 1rem;
            background: #00bfa6;
            border: none;
            color: white;
            border-radius: 10px;
            padding: 0.7rem 1rem;
            cursor: pointer;
            z-index: 1100;
        }

        /* 📄 CONTENU PRINCIPAL */
        .main-content {
            flex: 1;
            width: 100%;
            height: 100vh;
            overflow-y: auto;
            padding: 2rem 2.5rem;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            background: #fff;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            border-bottom: 2px solid #ecf0f1;
            padding-bottom: 1rem;
        }

        .page-title {
            font-size: 1.5rem;
            font-weight: 700;
        }

        .btn {
            background: #00bfa6;
            color: white;
            border: none;
            padding: 0.8rem 1.5rem;
            border-radius: 10px;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn:hover {
            background: #009e8b;
        }

        /* 🔍 RECHERCHE */
        .search-box {
            display: flex;
            align-items: center;
            background: #f9fafb;
            border: 1px solid #ddd;
            border-radius: 12px;
            padding: 0.5rem 1rem;
            margin-bottom: 1.5rem;
            max-width: 400px;
        }

        .search-icon {
            margin-right: 0.5rem;
        }

        .search-input {
            border: none;
            background: transparent;
            outline: none;
            flex: 1;
        }

        /* 📊 TABLE */
        .data-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }

        .data-table th, .data-table td {
            padding: 1rem;
            text-align: left;
        }

        .data-table th {
            background: #00bfa6;
            color: white;
        }

        .data-table tr:nth-child(even) {
            background: #f9fafb;
        }

        .btn-icon {
            border: none;
            background: #f4f6fa;
            cursor: pointer;
            font-size: 1.2rem;
            padding: 0.6rem;
            border-radius: 8px;
            margin: 0 0.3rem;
            transition: all 0.3s;
        }

        .btn-icon.edit:hover { background: #00bfa6; color: white; }
        .btn-icon.delete:hover { background: #ff6b6b; color: white; }

        /* 📱 RESPONSIVE */
        @media (max-width: 1024px) {
            .sidebar { position: fixed; left: 0; top: 0; height: 100%; z-index: 1001; transform: translateX(-100%); }
            .sidebar.active { transform: translateX(0); }
            .main-content { padding: 1.5rem; }
        }
    </style>
</head>
<body>
<button class="sidebar-toggle" id="sidebarToggle">☰</button>

<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />
    <main class="main-content" id="mainContent">
        <header class="page-header">
            <h1 class="page-title">🏥 Gestion des Départements</h1>
            <a href="${pageContext.request.contextPath}/department/create" class="btn">➕ Nouveau département</a>
        </header>

        <div class="search-box">
            <span class="search-icon">🔍</span>
            <input type="text" id="searchInput" class="search-input" placeholder="Rechercher un département...">
        </div>

        <c:choose>
            <c:when test="${empty departments}">
                <p style="text-align:center; color:#7f8c8d;">Aucun département trouvé.</p>
            </c:when>
            <c:otherwise>
                <table class="data-table">
                    <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Code</th>
                        <th>Description</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody id="departmentTableBody">
                    <c:forEach var="dept" items="${departments}">
                        <tr>
                            <td>${dept.name}</td>
                            <td>${dept.code}</td>
                            <td>${dept.description} </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/department/update?id=${dept.id}" class="btn-icon edit">✏️</a>

                                <form action="${pageContext.request.contextPath}/department/delete" method="post" style="display:inline;">
                                    <input type="hidden" name="id" value="${dept.id}" />
                                    <button type="submit" class="btn-icon delete">🗑️</button>
                                </form>
                            </td>

                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </main>
</div>

<script>
    const sidebar = document.getElementById('sidebar');
    const sidebarToggle = document.getElementById('sidebarToggle');

    sidebarToggle.addEventListener('click', () => {
        sidebar.classList.toggle('active');
    });

    // 🔎 Recherche
    const searchInput = document.getElementById('searchInput');
    searchInput.addEventListener('input', function() {
        const filter = this.value.toLowerCase();
        const rows = document.querySelectorAll('#departmentTableBody tr');
        rows.forEach(row => {
            const name = row.cells[0].textContent.toLowerCase();
            const code = row.cells[1].textContent.toLowerCase();
            row.style.display = (name.includes(filter) || code.includes(filter)) ? '' : 'none';
        });
    });
</script>
</body>
</html>
