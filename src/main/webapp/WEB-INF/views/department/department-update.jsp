<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Modifier un Département</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        /* 🌙 RESET */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: #f4f6fa;
            color: #2c3e50;
            display: flex;
            height: 100vh;
            overflow: hidden;
        }

        /* ⚙️ CONTAINER */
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
            transition: all 0.3s ease;
            flex-shrink: 0;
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

        .nav-link {
            display: block;
            padding: 0.8rem 1rem;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            margin-bottom: 0.5rem;
            transition: 0.3s;
        }

        .nav-link:hover,
        .nav-link.active {
            background: rgba(255, 255, 255, 0.1);
        }

        /* 🔘 TOGGLE */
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

        /* 🧾 CONTENU PRINCIPAL */
        .main-content {
            flex: 1;
            width: 100%;
            height: 100vh;
            margin-left: 0;
            padding: 2.5rem;
            overflow-y: auto;
            transition: all 0.3s ease;
            background: #fff;
            display: flex;
            flex-direction: column;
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
            transition: 0.3s;
            cursor: pointer;
        }

        .btn:hover {
            background: #009e8b;
        }

        /* 📋 FORMULAIRE */
        .form-container {
            background: #fff;
            border-radius: 16px;
            padding: 3rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
            width: 100%;
            margin: 0;
            flex: 1;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        input[type="text"],
        textarea {
            width: 100%;
            padding: 1rem;
            border-radius: 10px;
            border: 1px solid #ccc;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        textarea:focus {
            border-color: #00bfa6;
            outline: none;
            box-shadow: 0 0 5px rgba(0, 191, 166, 0.3);
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 1rem;
        }

        .btn-cancel {
            background: #bdc3c7;
        }

        .btn-cancel:hover {
            background: #95a5a6;
        }

        /* 📱 RESPONSIVE */
        @media (max-width: 1024px) {
            .sidebar {
                position: fixed;
                left: -280px;
                top: 0;
                height: 100%;
                z-index: 1001;
            }

            .sidebar.active {
                left: 0;
            }

            .main-content {
                padding: 1.5rem;
            }
        }
    </style>
</head>
<body>
<button class="sidebar-toggle" id="sidebarToggle">☰</button>

<div class="dashboard-container">
    <jsp:include page="/WEB-INF/views/includes/sidebar.jsp" />

    <!-- 📄 CONTENU PRINCIPAL -->
    <main class="main-content">
        <header class="page-header">
            <h1 class="page-title">✏️ Modifier le Département</h1>
            <a href="${pageContext.request.contextPath}/department" class="btn btn-cancel">⬅ Retour</a>
        </header>

        <div class="form-container">
            <form action="${pageContext.request.contextPath}/department/update" method="post">
                <input type="hidden" name="id" value="${department.id}">

                <div class="form-group">
                    <label for="name">Nom du département :</label>
                    <input type="text" id="name" name="name" value="${department.name}" required>
                </div>

                <div class="form-group">
                    <label for="code">Code du département :</label>
                    <input type="text" id="code" name="code" value="${department.code}" required>
                </div>

                <div class="form-group">
                    <label for="description">Description :</label>
                    <textarea id="description" name="description">${department.description}</textarea>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn">💾 Mettre à jour</button>
                    <a href="${pageContext.request.contextPath}/department" class="btn btn-cancel">Annuler</a>
                </div>
            </form>
        </div>
    </main>
</div>

<script>
    // Sidebar toggle
    const sidebar = document.getElementById('sidebar');
    const sidebarToggle = document.getElementById('sidebarToggle');

    sidebarToggle.addEventListener('click', () => {
        sidebar.classList.toggle('active');
    });
</script>
</body>
</html>
