<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Patient - KaoutarCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@400;500;600;700&family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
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

        * { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background: var(--cream);
            color: var(--charcoal);
            -webkit-font-smoothing: antialiased;
            line-height: 1.7;
            font-size: 16px;
        }

        h1, h2, h3, h4 {
            font-family: 'Lora', Georgia, serif;
            font-weight: 600;
            line-height: 1.2;
        }

        .container {
            max-width: var(--container);
            margin: 0 auto;
            padding: 0 32px;
        }

        /* Header */
        header.site-header {
            background: var(--white);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid var(--light-gray);
        }

        .site-header .nav-wrap {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 24px 0;
        }

        .brand {
            font-family: 'Lora', serif;
            font-weight: 600;
            font-size: 24px;
            color: var(--charcoal);
            text-decoration: none;
            letter-spacing: -0.5px;
        }

        nav.primary {
            display: flex;
            gap: 40px;
            align-items: center;
        }

        nav.primary a {
            color: var(--gray);
            text-decoration: none;
            font-weight: 400;
            font-size: 15px;
            transition: color 0.3s;
        }

        nav.primary a:hover { color: var(--charcoal); }

        .header-actions {
            display: flex;
            gap: 16px;
            align-items: center;
        }

        .user-badge {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 8px 16px;
            background: var(--teal-light);
            border-radius: 24px;
        }

        .user-avatar-small {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--teal);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 14px;
        }

        .user-name {
            color: var(--teal-dark);
            font-weight: 500;
            font-size: 14px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px 28px;
            border-radius: var(--radius);
            font-weight: 500;
            cursor: pointer;
            border: none;
            text-decoration: none;
            font-size: 15px;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
        }

        .btn-text {
            background: transparent;
            color: var(--charcoal);
            padding: 12px 16px;
        }

        .btn-text:hover { color: var(--teal); }

        .btn-primary {
            background: var(--charcoal);
            color: var(--white);
        }

        .btn-primary:hover { background: var(--teal); }

        .btn-logout {
            background: var(--coral);
            color: var(--white);
        }

        .btn-logout:hover { background: var(--coral-dark); }

        /* Mobile menu */
        .mobile-toggle {
            display: none;
            width: 44px;
            height: 44px;
            border-radius: var(--radius);
            border: 1px solid var(--light-gray);
            background: transparent;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            color: var(--charcoal);
        }

        /* Hero Section */
        .hero-dashboard {
            padding: 80px 0 60px;
            background: var(--white);
        }

        .hero-content {
            max-width: 900px;
            margin: 0 auto;
            text-align: center;
        }

        .welcome-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 20px;
            border-radius: 24px;
            background: var(--teal-light);
            color: var(--teal);
            font-weight: 500;
            font-size: 14px;
            margin-bottom: 24px;
        }

        .hero-dashboard h1 {
            font-size: 48px;
            margin: 0 0 20px;
            color: var(--charcoal);
            font-weight: 600;
            letter-spacing: -1px;
        }

        .hero-dashboard p.lead {
            color: var(--gray);
            font-size: 18px;
            line-height: 1.6;
            max-width: 700px;
            margin: 0 auto 40px;
        }

        /* Quick Actions */
        .quick-actions {
            padding: 80px 0;
            background: var(--cream);
        }

        .section-header {
            text-align: center;
            max-width: 700px;
            margin: 0 auto 60px;
        }

        .section-header h2 {
            font-size: 42px;
            font-weight: 600;
            margin-bottom: 16px;
            color: var(--charcoal);
            letter-spacing: -0.5px;
        }

        .section-header p {
            color: var(--gray);
            font-size: 18px;
            line-height: 1.6;
        }

        .actions-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 24px;
            max-width: 900px;
            margin: 0 auto;
        }

        .action-card {
            background: var(--white);
            border-radius: var(--radius);
            padding: 40px;
            transition: all 0.3s;
            cursor: pointer;
            text-decoration: none;
            display: block;
        }

        .action-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }

        .action-icon {
            font-size: 48px;
            margin-bottom: 20px;
            display: inline-block;
        }

        .action-card h3 {
            font-size: 24px;
            color: var(--charcoal);
            margin-bottom: 12px;
            font-weight: 600;
        }

        .action-card p {
            color: var(--gray);
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 16px;
        }

        .action-arrow {
            color: var(--teal);
            font-size: 20px;
            font-weight: 600;
        }

        /* Statistics Section */
        .statistics {
            padding: 80px 0;
            background: var(--white);
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 32px;
            max-width: 1000px;
            margin: 0 auto;
        }

        .stat-card {
            text-align: center;
            padding: 32px 24px;
            background: var(--cream);
            border-radius: var(--radius);
        }

        .stat-icon {
            font-size: 40px;
            margin-bottom: 16px;
        }

        .stat-number {
            font-family: 'Lora', serif;
            font-size: 36px;
            font-weight: 600;
            color: var(--teal);
            display: block;
            margin-bottom: 8px;
        }

        .stat-label {
            font-size: 14px;
            color: var(--gray);
        }

        /* Evaluation Section */
        .evaluation {
            padding: 80px 0;
            background: var(--cream);
        }

        .eval-content {
            max-width: 800px;
            margin: 0 auto;
            background: var(--white);
            padding: 60px;
            border-radius: var(--radius);
        }

        .rating-overview {
            text-align: center;
            margin-bottom: 48px;
            padding-bottom: 48px;
            border-bottom: 1px solid var(--light-gray);
        }

        .rating-number {
            font-family: 'Lora', serif;
            font-size: 72px;
            font-weight: 600;
            color: var(--teal);
            margin-bottom: 16px;
        }

        .stars {
            font-size: 32px;
            color: #FCD34D;
            margin-bottom: 12px;
        }

        .total-reviews {
            color: var(--gray);
            font-size: 16px;
        }

        .rating-bars {
            margin-bottom: 48px;
        }

        .rating-row {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 12px;
        }

        .rating-label {
            width: 80px;
            font-size: 14px;
            color: var(--gray);
        }

        .rating-bar {
            flex: 1;
            height: 8px;
            background: var(--light-gray);
            border-radius: 4px;
            overflow: hidden;
        }

        .rating-fill {
            height: 100%;
            background: var(--teal);
            border-radius: 4px;
        }

        .rating-count {
            width: 50px;
            text-align: right;
            font-size: 14px;
            color: var(--gray);
        }

        .testimonials-mini {
            display: grid;
            gap: 24px;
        }

        .testimonial-mini {
            padding: 24px;
            background: var(--cream);
            border-radius: var(--radius);
        }

        .testimonial-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }

        .testimonial-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--teal);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
        }

        .testimonial-info h4 {
            font-size: 16px;
            font-weight: 600;
            color: var(--charcoal);
            margin-bottom: 4px;
        }

        .testimonial-stars {
            color: #FCD34D;
            font-size: 14px;
        }

        .testimonial-mini p {
            color: var(--gray);
            font-size: 15px;
            line-height: 1.6;
            font-style: italic;
        }

        /* Footer */
        footer.site-footer {
            background: var(--charcoal);
            color: #9CA3AF;
            padding: 60px 0 30px;
        }

        .footer-content {
            text-align: center;
        }

        .footer-content p {
            font-size: 14px;
            margin-bottom: 20px;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 32px;
            list-style: none;
            margin-bottom: 20px;
        }

        .footer-links a {
            color: #9CA3AF;
            text-decoration: none;
            font-size: 14px;
            transition: color 0.3s;
        }

        .footer-links a:hover { color: var(--white); }

        .footer-bottom {
            text-align: center;
            padding-top: 24px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 13px;
        }

        /* Responsive */
        @media (max-width: 1100px) {
            .actions-grid { grid-template-columns: 1fr; }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 768px) {
            nav.primary { display: none; }
            .mobile-toggle { display: flex; }
            .user-badge { display: none; }
            .hero-dashboard h1 { font-size: 36px; }
            .section-header h2 { font-size: 32px; }
            .stats-grid { grid-template-columns: 1fr; }
            .eval-content { padding: 40px 24px; }
            .rating-number { font-size: 56px; }
            .container { padding: 0 24px; }
        }

        /* Animations */
        .reveal {
            opacity: 0;
            transform: translateY(30px);
            transition: all 0.8s ease;
        }

        .reveal.visible {
            opacity: 1;
            transform: none;
        }
    </style>
</head>
<body>
<header class="site-header" role="banner">
    <jsp:include page="/WEB-INF/views/includes/navBar.jsp" />
</header>

<main role="main">
    <!-- Hero Section -->
    <section class="hero-dashboard">
        <div class="container">
            <div class="hero-content">
                <span class="welcome-badge">✨ Espace Patient</span>
                <h1>Bienvenue, <c:out value="${sessionScope.user.firstName}" default="Patient"/> !</h1>
                <p class="lead">Gérez facilement vos rendez-vous médicaux, consultez votre historique et accédez à tous vos documents de santé en toute sécurité.</p>
            </div>
        </div>
    </section>

    <!-- Quick Actions -->
    <section class="quick-actions">
        <div class="container">
            <div class="section-header reveal">
                <h2>Actions rapides</h2>
                <p>Accédez rapidement à vos fonctionnalités essentielles</p>
            </div>

            <div class="actions-grid">
                <a href="${pageContext.request.contextPath}/availability/search" class="action-card reveal">
                    <div class="action-icon">🔍</div>
                    <h3>Rechercher un rendez-vous</h3>
                    <p>Trouvez rapidement un créneau disponible avec nos médecins partenaires selon votre spécialité.</p>
                    <span class="action-arrow">→</span>
                </a>

                <a href="${pageContext.request.contextPath}/appointment/list" class="action-card reveal">
                    <div class="action-icon">📅</div>
                    <h3>Mes rendez-vous</h3>
                    <p>Consultez, modifiez ou annulez vos rendez-vous programmés. Accédez à votre historique complet.</p>
                    <span class="action-arrow">→</span>
                </a>

                <a href="#" class="action-card reveal">
                    <div class="action-icon">📋</div>
                    <h3>Dossier médical</h3>
                    <p>Accédez à votre dossier de santé, ordonnances, résultats d'analyses et comptes rendus.</p>
                    <span class="action-arrow">→</span>
                </a>

                <a href="#" class="action-card reveal">
                    <div class="action-icon">💬</div>
                    <h3>Messagerie</h3>
                    <p>Communiquez en toute sécurité avec vos médecins traitants via notre messagerie cryptée.</p>
                    <span class="action-arrow">→</span>
                </a>
            </div>
        </div>
    </section>

    <!-- Statistics -->
    <section id="statistics" class="statistics">
        <div class="container">
            <div class="section-header reveal">
                <h2>Statistiques de la clinique</h2>
                <p>Des chiffres qui témoignent de notre excellence</p>
            </div>

            <div class="stats-grid">
                <div class="stat-card reveal">
                    <div class="stat-icon">👥</div>
                    <span class="stat-number">12,450+</span>
                    <span class="stat-label">Patients satisfaits</span>
                </div>

                <div class="stat-card reveal">
                    <div class="stat-icon">👨‍⚕️</div>
                    <span class="stat-number">180+</span>
                    <span class="stat-label">Médecins experts</span>
                </div>

                <div class="stat-card reveal">
                    <div class="stat-icon">🏥</div>
                    <span class="stat-number">25</span>
                    <span class="stat-label">Spécialités médicales</span>
                </div>

                <div class="stat-card reveal">
                    <div class="stat-icon">⭐</div>
                    <span class="stat-number">4.9/5</span>
                    <span class="stat-label">Note moyenne</span>
                </div>
            </div>
        </div>
    </section>

    <!-- Evaluation Section -->
    <section id="evaluation" class="evaluation">
        <div class="container">
            <div class="section-header reveal">
                <h2>Évaluations de nos patients</h2>
                <p>La confiance de nos patients est notre meilleure récompense</p>
            </div>

            <div class="eval-content reveal">
                <div class="rating-overview">
                    <div class="rating-number">4.9</div>
                    <div class="stars">★★★★★</div>
                    <p class="total-reviews">Basé sur 8,547 avis vérifiés</p>
                </div>

                <div class="rating-bars">
                    <div class="rating-row">
                        <span class="rating-label">5 étoiles</span>
                        <div class="rating-bar">
                            <div class="rating-fill" style="width: 85%"></div>
                        </div>
                        <span class="rating-count">7,265</span>
                    </div>
                    <div class="rating-row">
                        <span class="rating-label">4 étoiles</span>
                        <div class="rating-bar">
                            <div class="rating-fill" style="width: 10%"></div>
                        </div>
                        <span class="rating-count">855</span>
                    </div>
                    <div class="rating-row">
                        <span class="rating-label">3 étoiles</span>
                        <div class="rating-bar">
                            <div class="rating-fill" style="width: 3%"></div>
                        </div>
                        <span class="rating-count">256</span>
                    </div>
                    <div class="rating-row">
                        <span class="rating-label">2 étoiles</span>
                        <div class="rating-bar">
                            <div class="rating-fill" style="width: 1%"></div>
                        </div>
                        <span class="rating-count">85</span>
                    </div>
                    <div class="rating-row">
                        <span class="rating-label">1 étoile</span>
                        <div class="rating-bar">
                            <div class="rating-fill" style="width: 1%"></div>
                        </div>
                        <span class="rating-count">86</span>
                    </div>
                </div>

                <div class="testimonials-mini">
                    <div class="testimonial-mini">
                        <div class="testimonial-header">
                            <div class="testimonial-avatar">S</div>
                            <div class="testimonial-info">
                                <h4>Sarah Bennani</h4>
                                <div class="testimonial-stars">★★★★★</div>
                            </div>
                        </div>
                        <p>"Service exceptionnel ! La prise de rendez-vous est simple, le personnel est accueillant et les médecins sont très compétents. Je recommande vivement cette clinique."</p>
                    </div>

                    <div class="testimonial-mini">
                        <div class="testimonial-header">
                            <div class="testimonial-avatar">M</div>
                            <div class="testimonial-info">
                                <h4>Mohamed Alami</h4>
                                <div class="testimonial-stars">★★★★★</div>
                            </div>
                        </div>
                        <p>"Une plateforme moderne et intuitive. J'apprécie particulièrement la possibilité de consulter mon dossier médical en ligne et la réactivité de l'équipe médicale."</p>
                    </div>

                    <div class="testimonial-mini">
                        <div class="testimonial-header">
                            <div class="testimonial-avatar">F</div>
                            <div class="testimonial-info">
                                <h4>Fatima Zahra</h4>
                                <div class="testimonial-stars">★★★★★</div>
                            </div>
                        </div>
                        <p>"Excellente expérience du début à la fin. Les installations sont modernes, l'équipe professionnelle et les soins de très haute qualité. Merci KaoutarCare !"</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>

<footer class="site-footer" role="contentinfo">
    <div class="container">
        <div class="footer-content">
            <p>KaoutarCare - Votre santé, notre priorité</p>
            <ul class="footer-links">
                <li><a href="#">Confidentialité</a></li>
                <li><a href="#">Conditions d'utilisation</a></li>
                <li><a href="#">Support</a></li>
                <li><a href="#">Contact</a></li>
            </ul>
        </div>
        <div class="footer-bottom">
            <p>© 2025 KaoutarCare. Tous droits réservés.</p>
        </div>
    </div>
</footer>

<script>
    // Mobile menu toggle
    const mobileToggle = document.getElementById('mobileToggle');
    if (mobileToggle) {
        mobileToggle.addEventListener('click', () => {
            alert('Menu mobile - À implémenter');
        });
    }

    // Smooth scroll
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            const href = this.getAttribute('href');
            if (!href || href === '#') return;
            const target = document.querySelector(href);
            if (target) {
                e.preventDefault();
                target.scrollIntoView({ behavior: 'smooth' });
            }
        });
    });

    // Reveal on scroll
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
            }
        });
    }, { threshold: 0.1 });

    document.querySelectorAll('.reveal').forEach(el => observer.observe(el));
</script>
</body>
</html>