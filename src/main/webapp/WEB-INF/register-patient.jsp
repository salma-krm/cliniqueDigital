<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription Patient — KaoutarCare</title>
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
            --container: 1200px;
            --radius: 8px;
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

        .container{
            max-width:var(--container);
            margin:0 auto;
            padding:0 32px;
        }

        /* Header */
        header.site-header{
            background: var(--white);
            position:sticky;
            top:0;
            z-index:1000;
            border-bottom: 1px solid var(--light-gray);
        }
        .site-header .nav-wrap{
            display:flex;
            align-items:center;
            justify-content:space-between;
            padding:24px 0;
        }
        .brand{
            font-family: 'Lora', serif;
            font-weight:600;
            font-size:24px;
            color:var(--charcoal);
            text-decoration:none;
            letter-spacing:-0.5px;
        }

        nav.primary{
            display:flex;
            gap:40px;
            align-items:center;
        }
        nav.primary a{
            color:var(--gray);
            text-decoration:none;
            font-weight:400;
            font-size:15px;
            transition: color 0.3s;
        }
        nav.primary a:hover{ color:var(--charcoal);}

        .header-actions{
            display:flex;
            gap:16px;
            align-items:center;
        }
        .btn{
            display:inline-flex;
            align-items:center;
            justify-content:center;
            gap:8px;
            padding:12px 28px;
            border-radius:var(--radius);
            font-weight:500;
            cursor:pointer;
            border:none;
            text-decoration:none;
            font-size:15px;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
        }

        .btn-text{
            background:transparent;
            color:var(--charcoal);
            padding:12px 16px;
        }
        .btn-text:hover{
            color:var(--teal);
        }
        .btn-primary{
            background:var(--charcoal);
            color:var(--white);
        }
        .btn-primary:hover{
            background:var(--teal);
        }

        /* Mobile menu */
        .mobile-toggle{
            display:none;
            width:44px;
            height:44px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
            background:transparent;
            align-items:center;
            justify-content:center;
            cursor:pointer;
            color:var(--charcoal);
        }

        /* Registration Section */
        .registration{
            padding:80px 0 120px;
            background:var(--cream);
        }

        .registration-container{
            max-width:1100px;
            margin:0 auto;
        }

        .registration-header{
            text-align:center;
            margin-bottom:60px;
        }

        .back-link{
            display:inline-flex;
            align-items:center;
            gap:8px;
            color:var(--gray);
            text-decoration:none;
            font-size:15px;
            font-weight:500;
            margin-bottom:24px;
            transition: color 0.3s;
        }
        .back-link:hover{
            color:var(--teal);
        }

        .registration-header h1{
            font-size:48px;
            margin-bottom:16px;
            color:var(--charcoal);
            letter-spacing:-0.5px;
        }

        .registration-header p{
            color:var(--gray);
            font-size:18px;
            max-width:600px;
            margin:0 auto;
        }

        .registration-layout{
            display:grid;
            grid-template-columns:1fr 380px;
            gap:48px;
            align-items:start;
        }

        .form-card{
            background:var(--white);
            border-radius:var(--radius);
            padding:48px;
        }

        .alert{
            padding:16px 20px;
            margin-bottom:32px;
            border-radius:var(--radius);
            font-size:15px;
            display:flex;
            align-items:center;
            gap:12px;
        }

        .alert-success{
            background-color:var(--teal-light);
            color:var(--teal-dark);
            border:1px solid var(--teal);
        }

        .alert-error{
            background-color:#FEE2E2;
            color:#991B1B;
            border:1px solid #DC2626;
        }

        .form-row{
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:24px;
            margin-bottom:24px;
        }

        .form-group{
            display:flex;
            flex-direction:column;
            gap:8px;
            margin-bottom:24px;
        }

        label{
            font-weight:500;
            font-size:14px;
            color:var(--charcoal);
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="date"],
        select{
            padding:14px 16px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
            font-size:16px;
            font-family:inherit;
            background:var(--white);
            transition: all 0.3s;
            color:var(--charcoal);
        }

        input:focus,
        select:focus{
            outline:none;
            border-color:var(--teal);
            box-shadow:0 0 0 3px var(--teal-light);
        }

        select{
            cursor:pointer;
            appearance:none;
            background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%236B7280' d='M6 9L1 4h10z'/%3E%3C/svg%3E");
            background-repeat:no-repeat;
            background-position:right 16px center;
            padding-right:40px;
        }

        .submit-btn{
            width:100%;
            padding:16px;
            background:var(--coral);
            color:var(--white);
            border:none;
            border-radius:var(--radius);
            font-size:16px;
            font-weight:600;
            cursor:pointer;
            transition: all 0.3s;
            margin-top:8px;
        }

        .submit-btn:hover{
            background:var(--coral-dark);
            transform:translateY(-2px);
            box-shadow:0 4px 12px rgba(224, 120, 86, 0.3);
        }

        .submit-btn:active{
            transform:translateY(0);
        }

        /* Sidebar */
        .info-sidebar{
            position:sticky;
            top:100px;
        }

        .info-card{
            background:var(--white);
            border-radius:var(--radius);
            padding:32px;
            margin-bottom:24px;
        }

        .info-card h3{
            font-size:20px;
            margin-bottom:20px;
            color:var(--charcoal);
        }

        .feature-list{
            list-style:none;
        }

        .feature-list li{
            padding:12px 0;
            color:var(--gray);
            font-size:15px;
            display:flex;
            align-items:start;
            gap:12px;
            border-bottom:1px solid var(--light-gray);
        }

        .feature-list li:last-child{
            border-bottom:none;
        }

        .feature-list li:before{
            content:'✓';
            color:var(--teal);
            font-weight:700;
            flex-shrink:0;
        }

        .stats-card{
            background:var(--teal);
            color:var(--white);
            border-radius:var(--radius);
            padding:32px;
        }

        .stats-card h3{
            font-size:18px;
            margin-bottom:24px;
            color:var(--white);
        }

        .stats-grid{
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:20px;
        }

        .stat-item{
            text-align:center;
        }

        .stat-number{
            font-family:'Lora', serif;
            font-size:32px;
            font-weight:600;
            display:block;
            margin-bottom:4px;
        }

        .stat-label{
            font-size:13px;
            opacity:0.9;
        }

        /* Footer */
        footer.site-footer{
            background:var(--charcoal);
            color:#9CA3AF;
            padding:80px 0 40px;
        }
        .footer-grid{
            display:grid;
            grid-template-columns:2fr 1fr 1fr 1fr;
            gap:48px;
            margin-bottom:48px;
        }
        .footer-brand h3{
            font-family:'Lora', serif;
            color:var(--white);
            margin:0 0 16px;
            font-size:24px;
            font-weight:600;
        }
        .footer-brand p{
            line-height:1.7;
            font-size:15px;
        }
        .footer-links{
            list-style:none;
        }
        .footer-links li{ margin-bottom:12px }
        .footer-links a{
            color:#9CA3AF;
            text-decoration:none;
            font-size:15px;
            transition: color 0.3s;
        }
        .footer-links a:hover{
            color:var(--white);
        }
        .footer-section h4{
            color:var(--white);
            margin:0 0 20px;
            font-size:16px;
            font-weight:600;
            font-family:'Inter', sans-serif;
        }
        .footer-bottom{
            padding-top:32px;
            border-top:1px solid rgba(255,255,255,0.1);
            font-size:14px;
            text-align:center;
        }

        /* Responsive */
        @media (max-width:1100px){
            .registration-layout{
                grid-template-columns:1fr;
            }
            .info-sidebar{
                position:static;
            }
            .stats-grid{
                grid-template-columns:repeat(4, 1fr);
            }
        }

        @media (max-width:768px){
            nav.primary{ display:none }
            .mobile-toggle{ display:flex }
            .registration-header h1{ font-size:36px }
            .form-card{ padding:32px 24px }
            .form-row{ grid-template-columns:1fr }
            .registration{ padding:60px 0 80px }
            .container{ padding:0 24px }
            .footer-grid{ grid-template-columns:1fr }
            .stats-grid{ grid-template-columns:1fr 1fr }
        }
    </style>
</head>
<body>
<header class="site-header" role="banner">
    <div class="container nav-wrap">
        <a href="index.jsp" class="brand">KaoutarCare</a>

        <nav class="primary" role="navigation">
            <a href="index.jsp#services">Services</a>
            <a href="index.jsp#testimonials">Témoignages</a>
            <a href="index.jsp#contact">Contact</a>
        </nav>

        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/login" class="btn btn-text">Connexion</a>
            <a href="${pageContext.request.contextPath}/register-patient" class="btn btn-primary">S'inscrire</a>

            <button class="mobile-toggle" id="mobileToggle" aria-label="Menu">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M4 6h16M4 12h16M4 18h16" stroke-linecap="round"/>
                </svg>
            </button>
        </div>
    </div>

    <div id="mobileMenu" style="display:none; border-top:1px solid var(--light-gray); background:var(--white);">
        <div class="container" style="padding:24px;">
            <nav style="display:flex;flex-direction:column;gap:16px;">
                <a href="index.jsp#services" style="color:var(--gray);text-decoration:none;font-weight:400">Services</a>
                <a href="index.jsp#testimonials" style="color:var(--gray);text-decoration:none;font-weight:400">Témoignages</a>
                <a href="index.jsp#contact" style="color:var(--gray);text-decoration:none;font-weight:400">Contact</a>
            </nav>
        </div>
    </div>
</header>

<main role="main">
    <section class="registration">
        <div class="container">
            <div class="registration-container">
                <div class="registration-header">
                    <a href="index.jsp" class="back-link">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M19 12H5M12 19l-7-7 7-7" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                        Retour à l'accueil
                    </a>
                    <h1>Créer votre compte patient</h1>
                    <p>Rejoignez notre plateforme médicale et bénéficiez d'un suivi personnalisé</p>
                </div>

                <div class="registration-layout">
                    <div class="form-card">
                        <c:if test="${not empty success}">
                            <div class="alert alert-success">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M20 6L9 17l-5-5" stroke-linecap="round" stroke-linejoin="round"/>
                                </svg>
                                    ${success}
                            </div>
                        </c:if>

                        <c:if test="${not empty error}">
                            <div class="alert alert-error">
                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <circle cx="12" cy="12" r="10"/>
                                    <path d="M15 9l-6 6M9 9l6 6" stroke-linecap="round"/>
                                </svg>
                                    ${error}
                            </div>
                        </c:if>

                        <form method="post" action="register-patient">
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="firstName">Prénom</label>
                                    <input type="text" id="firstName" name="firstName" required placeholder="Votre prénom">
                                </div>

                                <div class="form-group">
                                    <label for="lastName">Nom</label>
                                    <input type="text" id="lastName" name="lastName" required placeholder="Votre nom">
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="email">Adresse email</label>
                                <input type="email" id="email" name="email" required placeholder="email@exemple.com">
                            </div>

                            <div class="form-group">
                                <label for="password">Mot de passe</label>
                                <input type="password" id="password" name="password" required placeholder="Minimum 8 caractères">
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="cin">Numéro CIN</label>
                                    <input type="text" id="cin" name="cin" required placeholder="Ex: AB123456">
                                </div>

                                <div class="form-group">
                                    <label for="birthDate">Date de naissance</label>
                                    <input type="date" id="birthDate" name="birthDate" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="sex">Sexe</label>
                                    <select id="sex" name="sex" required>
                                        <option value="">Sélectionnez</option>
                                        <option value="M">Masculin</option>
                                        <option value="F">Féminin</option>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="blood">Groupe sanguin</label>
                                    <select id="blood" name="blood" required>
                                        <option value="">Sélectionnez</option>
                                        <option value="O_POSITIVE">O+</option>
                                        <option value="O_NEGATIVE">O-</option>
                                        <option value="A_POSITIVE">A+</option>
                                        <option value="A_NEGATIVE">A-</option>
                                        <option value="B_POSITIVE">B+</option>
                                        <option value="B_NEGATIVE">B-</option>
                                        <option value="AB_POSITIVE">AB+</option>
                                        <option value="AB_NEGATIVE">AB-</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="phone">Téléphone</label>
                                <input type="text" id="phone" name="phone" required placeholder="+212 6XX XXX XXX">
                            </div>

                            <div class="form-group">
                                <label for="address">Adresse complète</label>
                                <input type="text" id="address" name="address" required placeholder="Rue, ville, code postal">
                            </div>

                            <button type="submit" class="submit-btn">Créer mon compte</button>
                        </form>
                    </div>

                    <aside class="info-sidebar">
                        <div class="info-card">
                            <h3>Avantages de l'inscription</h3>
                            <ul class="feature-list">
                                <li>Dossier médical électronique sécurisé</li>
                                <li>Prise de rendez-vous en ligne 24/7</li>
                                <li>Suivi de vos consultations</li>
                                <li>Accès à votre historique médical</li>
                                <li>Notifications automatiques</li>
                                <li>Communication avec votre médecin</li>
                            </ul>
                        </div>

                        <div class="stats-card">
                            <h3>Ils nous font confiance</h3>
                            <div class="stats-grid">
                                <div class="stat-item">
                                    <span class="stat-number">5000+</span>
                                    <span class="stat-label">Patients</span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-number">150+</span>
                                    <span class="stat-label">Médecins</span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-number">98%</span>
                                    <span class="stat-label">Satisfaction</span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-number">24/7</span>
                                    <span class="stat-label">Support</span>
                                </div>
                            </div>
                        </div>
                    </aside>
                </div>
            </div>
        </div>
    </section>
</main>

<footer class="site-footer" role="contentinfo">
    <div class="container">
        <div class="footer-grid">
            <div class="footer-brand">
                <h3>KaoutarCare</h3>
                <p>La plateforme médicale professionnelle qui place votre santé au centre de ses priorités.</p>
            </div>
            <div class="footer-section">
                <h4>Services</h4>
                <ul class="footer-links">
                    <li><a href="index.jsp#services">Rendez-vous</a></li>
                    <li><a href="index.jsp#services">Téléconsultation</a></li>
                    <li><a href="index.jsp#services">Dossier médical</a></li>
                    <li><a href="index.jsp#services">Messagerie</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h4>Entreprise</h4>
                <ul class="footer-links">
                    <li><a href="#">À propos</a></li>
                    <li><a href="#">Nos médecins</a></li>
                    <li><a href="#">Carrières</a></li>
                    <li><a href="#">Contact</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h4>Légal</h4>
                <ul class="footer-links">
                    <li><a href="#">Confidentialité</a></li>
                    <li><a href="#">Conditions d'utilisation</a></li>
                    <li><a href="#">Mentions légales</a></li>
                </ul>
            </div>
        </div>

        <div class="footer-bottom">
            <p>© 2025 KaoutarCare. Tous droits réservés.</p>
        </div>
    </div>
</footer>

<script>
    // Mobile menu toggle
    const mobileToggle = document.getElementById('mobileToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    if(mobileToggle && mobileMenu){
        mobileToggle.addEventListener('click', () => {
            const isOpen = mobileMenu.style.display !== 'none';
            mobileMenu.style.display = isOpen ? 'none' : 'block';
        });
    }

    // Form validation
    const form = document.querySelector('form');
    if(form){
        form.addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            if (password.length < 8) {
                e.preventDefault();
                alert('Le mot de passe doit contenir au moins 8 caractères');
                return false;
            }
        });
    }

    // Input focus animations
    const inputs = document.querySelectorAll('input, select');
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'translateY(-2px)';
            this.parentElement.style.transition = 'transform 0.3s ease';
        });

        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'translateY(0)';
        });
    });
</script>
</body>
</html>
