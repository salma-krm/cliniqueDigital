<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Soins médicaux professionnels</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@400;500;600;700&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Complete redesign with professional aesthetic inspired by design brief */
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

        /* Hero */
        .hero{
            padding:120px 0 100px;
            background:var(--white);
        }
        .hero-content{
            max-width:800px;
            margin:0 auto;
            text-align:center;
        }
        .badge{
            display:inline-flex;
            align-items:center;
            gap:8px;
            padding:8px 20px;
            border-radius:24px;
            background:var(--teal-light);
            color:var(--teal);
            font-weight:500;
            font-size:14px;
            margin-bottom:32px;
        }
        .hero h1{
            font-size:64px;
            margin:0 0 28px;
            color: var(--charcoal);
            font-weight:600;
            letter-spacing:-1px;
        }
        .hero p.lead{
            color:var(--gray);
            max-width:600px;
            margin:0 auto 40px;
            font-size:20px;
            line-height:1.6;
        }

        .hero-ctas{
            display:flex;
            gap:16px;
            justify-content:center;
            margin-bottom:80px;
        }

        .stats-row{
            display:flex;
            gap:64px;
            justify-content:center;
            padding-top:60px;
            border-top:1px solid var(--light-gray);
        }
        .stat{
            text-align:center;
        }
        .stat .n{
            font-family:'Lora', serif;
            font-weight:600;
            font-size:48px;
            color:var(--teal);
            display:block;
            margin-bottom:8px;
        }
        .stat .l{
            font-size:15px;
            color:var(--gray);
        }

        /* Services */
        .services{
            padding:120px 0;
            background:var(--cream);
        }
        .section-header{
            text-align:center;
            max-width:700px;
            margin:0 auto 80px;
        }
        .section-header h2{
            font-size:48px;
            font-weight:600;
            margin-bottom:20px;
            color:var(--charcoal);
            letter-spacing:-0.5px;
        }
        .section-header p{
            color:var(--gray);
            font-size:20px;
            line-height:1.6;
        }
        .services-grid{
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:32px;
        }
        .service-card{
            background:var(--white);
            border-radius:var(--radius);
            padding:48px 40px;
            transition:transform .3s;
        }
        .service-card:hover{
            transform:translateY(-8px);
        }
        .service-icon{
            font-size:40px;
            margin-bottom:24px;
            display:inline-block;
        }
        .service-card h3{
            margin:0 0 16px;
            font-size:22px;
            color:var(--charcoal);
            font-weight:600;
        }
        .service-card p{
            margin:0;
            color:var(--gray);
            font-size:16px;
            line-height:1.7;
        }

        /* Testimonials */
        .testimonials{
            padding:120px 0;
            background:var(--white);
        }
        .test-grid{
            display:grid;
            grid-template-columns:repeat(3,1fr);
            gap:32px;
        }
        .testimonial{
            padding:40px;
            border-radius:var(--radius);
            background:var(--cream);
        }
        .testimonial p{
            color:var(--charcoal);
            font-size:18px;
            line-height:1.7;
            margin-bottom:24px;
            font-style:italic;
        }
        .testimonial .name{
            font-weight:500;
            color:var(--gray);
            font-size:15px;
        }

        /* Contact form */
        .contact{
            padding:120px 0;
            background:var(--cream);
        }
        .contact-wrapper{
            max-width:700px;
            margin:0 auto;
            background:var(--white);
            padding:64px;
            border-radius:var(--radius);
        }
        .form-group{
            display:flex;
            flex-direction:column;
            gap:10px;
            margin-bottom:28px;
        }
        label{
            font-weight:500;
            font-size:15px;
            color:var(--charcoal);
        }
        input[type="text"],
        input[type="email"],
        textarea,
        select{
            padding:14px 18px;
            border-radius:var(--radius);
            border:1px solid var(--light-gray);
            font-size:16px;
            font-family:inherit;
            background:var(--white);
            transition: border-color 0.3s;
            color:var(--charcoal);
        }
        input:focus, textarea:focus, select:focus{
            outline:none;
            border-color:var(--teal);
        }
        textarea{ min-height:140px; resize:vertical; }

        .btn-submit{
            background:var(--coral);
            color:var(--white);
            width:100%;
            padding:16px;
            font-size:16px;
            font-weight:600;
        }
        .btn-submit:hover{
            background:var(--coral-dark);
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
            .services-grid{ grid-template-columns:repeat(2,1fr) }
            .test-grid{ grid-template-columns:repeat(2,1fr) }
            .footer-grid{ grid-template-columns:1fr 1fr }
            .hero h1{ font-size:52px }
        }
        @media (max-width:768px){
            nav.primary{ display:none }
            .mobile-toggle{ display:flex }
            .hero h1{ font-size:40px }
            .hero{ padding:80px 0 60px }
            .section-header h2{ font-size:36px }
            .services-grid{ grid-template-columns:1fr }
            .test-grid{ grid-template-columns:1fr }
            .footer-grid{ grid-template-columns:1fr }
            .services, .testimonials, .contact{ padding:80px 0 }
            .stats-row{ flex-direction:column; gap:32px }
            .contact-wrapper{ padding:40px 32px }
            .container{ padding:0 24px }
        }

        /* Animations */
        .reveal{
            opacity:0;
            transform:translateY(30px);
            transition: all 0.8s ease;
        }
        .reveal.visible{
            opacity:1;
            transform:none;
        }
    </style>
</head>
<body>
<header class="site-header" role="banner">
    <div class="container nav-wrap">
        <a href="#" class="brand">KaoutarCare</a>

        <nav class="primary" role="navigation">
            <a href="#services">Services</a>
            <a href="#testimonials">Témoignages</a>
            <a href="#contact">Contact</a>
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
                <a href="#services" style="color:var(--gray);text-decoration:none;font-weight:400">Services</a>
                <a href="#testimonials" style="color:var(--gray);text-decoration:none;font-weight:400">Témoignages</a>
                <a href="#contact" style="color:var(--gray);text-decoration:none;font-weight:400">Contact</a>
            </nav>
        </div>
    </div>
</header>

<main role="main">
    <section class="hero">
        <div class="container">
            <div class="hero-content">
                <span class="badge">Plateforme médicale certifiée</span>
                <h1>Votre santé mérite le meilleur accompagnement</h1>
                <p class="lead">Une plateforme moderne et sécurisée pour gérer vos rendez-vous médicaux, accéder à votre dossier de santé et communiquer avec vos praticiens.</p>

                <div class="hero-ctas">
                    <a href="register.jsp" class="btn btn-primary">Créer un compte</a>
                    <a href="#contact" class="btn btn-text">Prendre rendez-vous →</a>
                </div>

                <div class="stats-row">
                    <div class="stat">
                        <span class="n">5000+</span>
                        <span class="l">Patients actifs</span>
                    </div>
                    <div class="stat">
                        <span class="n">150+</span>
                        <span class="l">Médecins partenaires</span>
                    </div>
                    <div class="stat">
                        <span class="n">98%</span>
                        <span class="l">Satisfaction</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section id="services" class="services">
        <div class="container">
            <div class="section-header reveal">
                <h2>Services professionnels</h2>
                <p>Tous les outils pour gérer efficacement votre parcours de santé</p>
            </div>

            <div class="services-grid">
                <div class="service-card reveal">
                    <div class="service-icon">📅</div>
                    <h3>Prise de rendez-vous</h3>
                    <p>Réservez vos consultations en ligne 24/7 avec nos praticiens partenaires.</p>
                </div>
                <div class="service-card reveal">
                    <div class="service-icon">📋</div>
                    <h3>Dossier médical</h3>
                    <p>Accédez à votre historique, ordonnances et résultats en toute sécurité.</p>
                </div>
                <div class="service-card reveal">
                    <div class="service-icon">🔒</div>
                    <h3>Sécurité maximale</h3>
                    <p>Données cryptées et conformes aux normes de confidentialité médicale.</p>
                </div>
                <div class="service-card reveal">
                    <div class="service-icon">💬</div>
                    <h3>Messagerie sécurisée</h3>
                    <p>Communiquez directement avec vos médecins via notre plateforme.</p>
                </div>
                <div class="service-card reveal">
                    <div class="service-icon">🔔</div>
                    <h3>Rappels automatiques</h3>
                    <p>Notifications pour vos rendez-vous et prises de médicaments.</p>
                </div>
                <div class="service-card reveal">
                    <div class="service-icon">📊</div>
                    <h3>Suivi personnalisé</h3>
                    <p>Recommandations adaptées à votre profil et historique de santé.</p>
                </div>
            </div>
        </div>
    </section>

    <section id="testimonials" class="testimonials">
        <div class="container">
            <div class="section-header reveal">
                <h2>Témoignages patients</h2>
                <p>Découvrez l'expérience de ceux qui nous font confiance</p>
            </div>
            <div class="test-grid">
                <div class="testimonial reveal">
                    <p>"Une plateforme intuitive qui a simplifié la gestion de mes rendez-vous médicaux. Je recommande vivement."</p>
                    <div class="name">— Leila M.</div>
                </div>
                <div class="testimonial reveal">
                    <p>"La messagerie sécurisée m'a permis d'obtenir des réponses rapides sans me déplacer. Service excellent."</p>
                    <div class="name">— Karim B.</div>
                </div>
                <div class="testimonial reveal">
                    <p>"Interface professionnelle et équipe réactive. Mon dossier médical est enfin centralisé et accessible."</p>
                    <div class="name">— Amal K.</div>
                </div>
            </div>
        </div>
    </section>

    <section id="contact" class="contact">
        <div class="container">
            <div class="section-header reveal">
                <h2>Prendre rendez-vous</h2>
                <p>Remplissez le formulaire ci-dessous et nous vous recontacterons rapidement</p>
            </div>

            <div class="contact-wrapper reveal">
                <form id="contactForm" onsubmit="handleSubmit(event)">
                    <div class="form-group">
                        <label for="name">Nom complet</label>
                        <input id="name" name="name" type="text" required placeholder="Votre nom complet">
                    </div>

                    <div class="form-group">
                        <label for="email">Adresse email</label>
                        <input id="email" name="email" type="email" required placeholder="email@exemple.com">
                    </div>

                    <div class="form-group">
                        <label for="service">Service souhaité</label>
                        <select id="service" name="service">
                            <option>Consultation généraliste</option>
                            <option>Téléconsultation</option>
                            <option>Consultation spécialisée</option>
                            <option>Autre demande</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="message">Message (optionnel)</label>
                        <textarea id="message" name="message" placeholder="Décrivez brièvement votre demande..."></textarea>
                    </div>

                    <button type="submit" class="btn btn-submit">Envoyer la demande</button>
                    <small id="formStatus" style="display:block;margin-top:16px;color:var(--gray);text-align:center"></small>
                </form>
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
                    <li><a href="#services">Rendez-vous</a></li>
                    <li><a href="#services">Téléconsultation</a></li>
                    <li><a href="#services">Dossier médical</a></li>
                    <li><a href="#services">Messagerie</a></li>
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
    mobileToggle.addEventListener('click', () => {
        const isOpen = mobileMenu.style.display !== 'none';
        mobileMenu.style.display = isOpen ? 'none' : 'block';
    });

    // Smooth scroll
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            const href = this.getAttribute('href');
            if(!href || href === '#') return;
            const target = document.querySelector(href);
            if(target){
                e.preventDefault();
                target.scrollIntoView({behavior:'smooth'});
                if(window.innerWidth <= 768) {
                    mobileMenu.style.display = 'none';
                }
            }
        });
    });

    // Reveal on scroll
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if(entry.isIntersecting){
                entry.target.classList.add('visible');
            }
        });
    }, {threshold: 0.1});

    document.querySelectorAll('.reveal').forEach(el => observer.observe(el));

    // Form handler
    function handleSubmit(e){
        e.preventDefault();
        const btn = e.target.querySelector('button[type="submit"]');
        const status = document.getElementById('formStatus');

        btn.disabled = true;
        btn.textContent = 'Envoi en cours...';
        status.textContent = '';

        const data = {
            name: document.getElementById('name').value.trim(),
            email: document.getElementById('email').value.trim(),
            service: document.getElementById('service').value,
            message: document.getElementById('message').value.trim()
        };

        if(!data.name || !data.email){
            status.textContent = 'Veuillez renseigner votre nom et email.';
            status.style.color = '#DC2626';
            btn.disabled = false;
            btn.textContent = 'Envoyer la demande';
            return;
        }

        // Simulate form submission
        setTimeout(() => {
            status.textContent = '✓ Votre demande a été envoyée avec succès';
            status.style.color = '#0A7373';
            btn.disabled = false;
            btn.textContent = 'Envoyer la demande';
            e.target.reset();
        }, 1000);
    }
</script>
</body>
</html>
