<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion — KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@400;600&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --cream: #FAF8F5;
            --white: #FFFFFF;
            --charcoal: #2D2D2D;
            --gray: #6B7280;
            --light-gray: #E5E7EB;
            --teal: #0A7373;
            --teal-dark: #085858;
            --radius: 8px;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--cream);
            color: var(--charcoal);
        }

        .container {
            max-width: 1200px;
            margin: auto;
            padding: 20px;
        }

        header {
            background: var(--white);
            padding: 20px 0;
            border-bottom: 1px solid var(--light-gray);
            text-align: center;
        }

        header .brand {
            font-family: 'Lora', serif;
            font-size: 28px;
            font-weight: bold;
            color: var(--charcoal);
            text-decoration: none;
        }

        main {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 80vh;
        }

        .login-box {
            background: var(--white);
            padding: 40px;
            border-radius: var(--radius);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            max-width: 500px;
            width: 100%;
        }

        .login-box h1 {
            font-size: 26px;
            margin-bottom: 10px;
        }

        .login-box p {
            font-size: 15px;
            margin-bottom: 30px;
            color: var(--gray);
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            border: 1px solid var(--light-gray);
            border-radius: var(--radius);
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: var(--teal);
        }

        .btn-submit {
            background: var(--teal);
            color: white;
            border: none;
            width: 100%;
            padding: 14px;
            font-size: 16px;
            font-weight: 600;
            border-radius: var(--radius);
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .btn-submit:hover {
            background: var(--teal-dark);
        }

        .register-link {
            margin-top: 16px;
            text-align: center;
            font-size: 14px;
        }

        .register-link a {
            color: var(--teal);
            text-decoration: none;
            font-weight: 500;
        }

        .register-link a:hover {
            color: var(--teal-dark);
        }

        .error-message {
            background-color: #FEE2E2;
            color: #B91C1C;
            padding: 12px;
            border-radius: var(--radius);
            margin-bottom: 20px;
            font-size: 14px;
        }

        .success-message {
            background-color: #DCFCE7;
            color: #15803D;
            padding: 12px;
            border-radius: var(--radius);
            margin-bottom: 20px;
            font-size: 14px;
        }

        @media (max-width: 600px) {
            .login-box {
                padding: 24px;
            }
        }
    </style>
</head>
<body>

<header>
    <div class="container">
        <a href="index.jsp" class="brand">KaoutarCare</a>
    </div>
</header>

<main>
    <div class="login-box">
        <h1>Connexion Patient</h1>
        <p>Veuillez vous connecter pour accéder à votre espace santé.</p>

        <!-- Message d'erreur -->
        <c:if test="${not empty error}">
            <div class="error-message">${error}</div>
        </c:if>

        <!-- Message de succès (facultatif) -->
        <c:if test="${not empty success}">
            <div class="success-message">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label for="email">Adresse e-mail</label>
                <input type="email" id="email" name="email" required placeholder="exemple@domaine.com" />
            </div>

            <div class="form-group">
                <label for="password">Mot de passe</label>
                <input type="password" id="password" name="password" required placeholder="••••••••" />
            </div>

            <button type="submit" class="btn-submit">Se connecter</button>
        </form>

        <div class="register-link">
            Pas encore inscrit ? <a href="register.jsp">Créer un compte</a>
        </div>
    </div>
</main>

</body>
</html>
