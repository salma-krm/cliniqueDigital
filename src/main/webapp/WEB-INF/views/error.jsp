<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Erreur</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(160deg,#f6faff,#eaf2fe);
            color: #0f2742;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .error-container {
            text-align: center;
            background: #fff;
            padding: 3rem 2rem;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .error-code {
            font-size: 6rem;
            font-weight: 700;
            font-family: 'Lora', Georgia, serif;
            background: linear-gradient(135deg,#1e6fd6,#12b981);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1rem;
        }

        .error-message {
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
            color: #2D2D2D;
        }

        .error-description {
            font-size: 1rem;
            color: #6B7280;
            margin-bottom: 2rem;
        }

        .btn-back {
            display: inline-block;
            padding: 0.75rem 2rem;
            background: #1e6fd6;
            color: white;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            box-shadow: 0 12px 26px -12px rgba(30,111,214,.7);
            transition: all 0.25s;
        }

        .btn-back:hover { background: #1550a8; transform: translateY(-2px); }
    </style>
</head>
<body>

<header class="site-header" role="banner">
   
</header>

<div class="error-container">
    <div class="error-code">
        <c:out value="${statusCode}" default="404"/>
    </div>
    <div class="error-message">
        <c:out value="${message}" default="Page non trouvée"/>
    </div>
    <div class="error-description">
        <c:out value="${description}" default="Désolé, la page que vous cherchez n'existe pas ou a été déplacée."/>
    </div>
    <a href="${pageContext.request.contextPath}/patient/dashboard" class="btn-back">⬅ Retour au tableau de bord</a>
</div>

</body>
</html>
