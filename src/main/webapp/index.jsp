<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>KaoutarCare — Modern Private Medical Clinic</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="KaoutarCare is a modern private clinic offering expert medical care, advanced equipment and patient-centered service.">
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@500;600;700&family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root{
            --blue:#1e6fd6;
            --blue-dark:#1550a8;
            --blue-soft:#eaf2fe;
            --green:#12b981;
            --green-d:#0e9a6c;
            --green-soft:#e6f8f1;
            --ink:#0f2742;
            --muted:#5c6b7f;
            --line:#e7eef6;
            --bg:#ffffff;
            --soft:#f6faff;
            --radius:18px;
            --shadow:0 18px 40px -18px rgba(16,52,96,.22);
            --shadow-sm:0 8px 24px -12px rgba(16,52,96,.18);
            --container:1200px;
        }
        *{box-sizing:border-box;margin:0;padding:0}
        html{scroll-behavior:smooth}
        body{
            font-family:'Inter',-apple-system,BlinkMacSystemFont,sans-serif;
            background:var(--bg);color:var(--ink);line-height:1.7;font-size:16px;
            -webkit-font-smoothing:antialiased;overflow-x:hidden;
        }
        h1,h2,h3,h4{font-family:'Lora',Georgia,serif;line-height:1.18;font-weight:600}
        a{text-decoration:none;color:inherit}
        img{display:block;max-width:100%}
        .container{max-width:var(--container);margin:0 auto;padding:0 28px}
        .eyebrow{
            display:inline-flex;align-items:center;gap:8px;font-weight:600;font-size:13px;
            letter-spacing:.14em;text-transform:uppercase;color:var(--blue);
            background:var(--blue-soft);padding:7px 16px;border-radius:30px;margin-bottom:18px;
        }
        .section{padding:110px 0}
        .section-head{max-width:680px;margin:0 auto 60px;text-align:center}
        .section-head h2{font-size:42px;letter-spacing:-.5px;margin-bottom:16px}
        .section-head p{color:var(--muted);font-size:18px}
        .btn{
            display:inline-flex;align-items:center;justify-content:center;gap:9px;
            padding:14px 30px;border-radius:12px;font-weight:600;font-size:15px;
            cursor:pointer;border:1.5px solid transparent;transition:all .25s ease;font-family:inherit;
        }
        .btn-primary{background:var(--blue);color:#fff;box-shadow:0 12px 26px -12px rgba(30,111,214,.7)}
        .btn-primary:hover{background:var(--blue-dark);transform:translateY(-2px)}
        .btn-green{background:var(--green);color:#fff;box-shadow:0 12px 26px -12px rgba(18,185,129,.6)}
        .btn-green:hover{background:var(--green-d);transform:translateY(-2px)}
        .btn-ghost{background:#fff;color:var(--ink);border-color:var(--line)}
        .btn-ghost:hover{border-color:var(--blue);color:var(--blue);transform:translateY(-2px)}
        .btn-outline-w{background:rgba(255,255,255,.12);color:#fff;border-color:rgba(255,255,255,.5)}
        .btn-outline-w:hover{background:#fff;color:var(--blue)}

        /* ============ HEADER ============ */
        header.site-header{position:sticky;top:0;z-index:1000;background:rgba(255,255,255,.9);backdrop-filter:blur(12px);border-bottom:1px solid var(--line)}
        .nav-wrap{display:flex;align-items:center;justify-content:space-between;padding:16px 0}
        .brand{display:flex;align-items:center;gap:10px;font-family:'Lora',serif;font-weight:700;font-size:22px;letter-spacing:-.3px}
        .brand .logo{width:38px;height:38px;border-radius:11px;background:linear-gradient(135deg,var(--blue),var(--green));display:flex;align-items:center;justify-content:center;color:#fff}
        .brand span{color:var(--blue)}
        nav.primary{display:flex;gap:32px;align-items:center}
        nav.primary a{color:var(--muted);font-size:15px;font-weight:500;transition:color .25s}
        nav.primary a:hover{color:var(--blue)}
        .header-actions{display:flex;gap:12px;align-items:center}
        .mobile-toggle{display:none;width:44px;height:44px;border-radius:11px;border:1px solid var(--line);background:#fff;align-items:center;justify-content:center;cursor:pointer;color:var(--ink)}

        /* ============ HERO ============ */
        .hero{position:relative;color:#fff;overflow:hidden}
        .hero::before{
            content:"";position:absolute;inset:0;
            background:linear-gradient(115deg,rgba(11,37,70,.92) 0%,rgba(17,72,140,.82) 45%,rgba(14,120,110,.6) 100%),
            url('https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&w=1600&q=75') center/cover;
            z-index:-1;
        }
        .hero-inner{display:grid;grid-template-columns:1.1fr .9fr;gap:40px;align-items:center;padding:120px 0 110px}
        .hero h1{font-size:60px;letter-spacing:-1.5px;margin-bottom:22px;color:#fff}
        .hero h1 em{font-style:normal;color:#7ff0c6}
        .hero p.lead{font-size:19px;color:rgba(255,255,255,.86);max-width:520px;margin-bottom:34px}
        .hero-ctas{display:flex;gap:14px;flex-wrap:wrap;margin-bottom:38px}
        .hero-trust{display:flex;gap:26px;flex-wrap:wrap}
        .hero-trust .t{display:flex;align-items:center;gap:10px;font-size:14px;color:rgba(255,255,255,.9)}
        .hero-trust .t svg{color:#7ff0c6;flex-shrink:0}
        .hero-card{
            background:rgba(255,255,255,.14);border:1px solid rgba(255,255,255,.28);border-radius:22px;
            padding:26px;backdrop-filter:blur(6px);
        }
        .hero-card h3{color:#fff;font-size:20px;margin-bottom:6px}
        .hero-card p{color:rgba(255,255,255,.82);font-size:14px;margin-bottom:18px}
        .hero-card .hc-row{display:flex;align-items:center;gap:14px;padding:12px 0;border-top:1px solid rgba(255,255,255,.18)}
        .hero-card .hc-ic{width:42px;height:42px;border-radius:12px;background:rgba(255,255,255,.16);display:flex;align-items:center;justify-content:center;color:#7ff0c6}
        .hero-card .hc-row strong{display:block;font-size:15px;color:#fff}
        .hero-card .hc-row small{color:rgba(255,255,255,.75)}

        /* ============ ABOUT ============ */
        .about-grid{display:grid;grid-template-columns:1fr 1fr;gap:64px;align-items:center}
        .about-media{position:relative}
        .about-media img{width:100%;border-radius:22px;box-shadow:var(--shadow)}
        .about-media .badge-float{
            position:absolute;bottom:-26px;right:-14px;background:#fff;border-radius:18px;padding:18px 22px;
            box-shadow:var(--shadow);display:flex;align-items:center;gap:14px;border:1px solid var(--line);
        }
        .about-media .badge-float .bf-ic{width:46px;height:46px;border-radius:12px;background:var(--green-soft);color:var(--green-d);display:flex;align-items:center;justify-content:center}
        .about-media .badge-float strong{font-size:22px;font-family:'Lora',serif}
        .about-media .badge-float small{color:var(--muted);font-size:13px;display:block}
        .about-text h2{font-size:40px;letter-spacing:-.5px;margin-bottom:18px}
        .about-text>p{color:var(--muted);font-size:17px;margin-bottom:20px}
        .about-list{list-style:none;margin:24px 0 32px;display:grid;gap:14px}
        .about-list li{display:flex;gap:12px;align-items:flex-start;font-weight:500}
        .about-list li svg{color:var(--green-d);flex-shrink:0;margin-top:3px}

        /* stats */
        .stats{background:linear-gradient(180deg,var(--soft),#fff)}
        .stats-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:24px}
        .stat-card{background:#fff;border:1px solid var(--line);border-radius:var(--radius);padding:34px 26px;text-align:center;box-shadow:var(--shadow-sm);transition:transform .3s ease,box-shadow .3s ease}
        .stat-card:hover{transform:translateY(-8px);box-shadow:var(--shadow)}
        .stat-card .s-ic{width:56px;height:56px;margin:0 auto 16px;border-radius:16px;display:flex;align-items:center;justify-content:center;background:var(--blue-soft);color:var(--blue)}
        .stat-card:nth-child(even) .s-ic{background:var(--green-soft);color:var(--green-d)}
        .stat-card .num{font-family:'Lora',serif;font-size:44px;font-weight:700;color:var(--ink);line-height:1}
        .stat-card .lbl{color:var(--muted);font-size:15px;margin-top:8px}

        /* ============ SERVICES ============ */
        .services{background:var(--soft)}
        .cards-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:26px}
        .service-card{background:#fff;border:1px solid var(--line);border-radius:var(--radius);padding:32px 26px;transition:all .3s ease;position:relative;overflow:hidden}
        .service-card::after{content:"";position:absolute;left:0;top:0;height:4px;width:0;background:linear-gradient(90deg,var(--blue),var(--green));transition:width .35s ease}
        .service-card:hover{transform:translateY(-8px);box-shadow:var(--shadow);border-color:transparent}
        .service-card:hover::after{width:100%}
        .service-card .s-ic{width:58px;height:58px;border-radius:16px;background:var(--blue-soft);color:var(--blue);display:flex;align-items:center;justify-content:center;margin-bottom:20px;transition:all .3s}
        .service-card:hover .s-ic{background:var(--blue);color:#fff;transform:rotate(-6deg)}
        .service-card h3{font-size:20px;margin-bottom:10px}
        .service-card p{color:var(--muted);font-size:15px}

        /* ============ WHY CHOOSE ============ */
        .why-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:26px}
        .why-card{display:flex;gap:18px;align-items:flex-start;background:#fff;border:1px solid var(--line);border-radius:var(--radius);padding:28px;box-shadow:var(--shadow-sm);transition:all .3s}
        .why-card:hover{transform:translateY(-6px);box-shadow:var(--shadow)}
        .why-card .w-ic{width:52px;height:52px;flex-shrink:0;border-radius:14px;background:var(--green-soft);color:var(--green-d);display:flex;align-items:center;justify-content:center}
        .why-card:nth-child(3n+2) .w-ic{background:var(--blue-soft);color:var(--blue)}
        .why-card h3{font-size:18px;margin-bottom:6px}
        .why-card p{color:var(--muted);font-size:14.5px}

        /* ============ DOCTORS ============ */
        .doctors{background:var(--soft)}
        .doctors-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:26px}
        .doctor-card{background:#fff;border:1px solid var(--line);border-radius:var(--radius);overflow:hidden;box-shadow:var(--shadow-sm);transition:all .3s}
        .doctor-card:hover{transform:translateY(-8px);box-shadow:var(--shadow)}
        .doctor-photo{position:relative;height:280px;overflow:hidden}
        .doctor-photo img{width:100%;height:100%;object-fit:cover;transition:transform .5s ease}
        .doctor-card:hover .doctor-photo img{transform:scale(1.06)}
        .doctor-photo .exp{position:absolute;top:14px;left:14px;background:rgba(255,255,255,.92);color:var(--blue);font-size:12px;font-weight:600;padding:6px 12px;border-radius:20px}
        .doctor-body{padding:22px}
        .doctor-body h3{font-size:19px;margin-bottom:3px}
        .doctor-body .spec{color:var(--green-d);font-weight:600;font-size:14px;margin-bottom:10px}
        .doctor-body p{color:var(--muted);font-size:14px;margin-bottom:16px}
        .doctor-body .btn{width:100%;padding:11px}

        /* ============ TESTIMONIALS ============ */
        .testimonials{background:linear-gradient(160deg,#0f2742,#164a8a);color:#fff;position:relative;overflow:hidden}
        .testimonials .section-head h2{color:#fff}
        .testimonials .section-head p{color:rgba(255,255,255,.75)}
        .carousel{max-width:820px;margin:0 auto;position:relative}
        .slides{overflow:hidden;border-radius:22px}
        .slides-track{display:flex;transition:transform .5s ease}
        .slide{min-width:100%;padding:48px 54px;background:rgba(255,255,255,.08);border:1px solid rgba(255,255,255,.16);border-radius:22px}
        .slide .quote-mark{font-family:'Lora',serif;font-size:70px;line-height:.6;color:#7ff0c6;height:34px}
        .slide p.q{font-size:20px;line-height:1.7;margin:14px 0 26px;color:#fff}
        .slide .person{display:flex;align-items:center;gap:16px}
        .slide .person img{width:60px;height:60px;border-radius:50%;object-fit:cover;border:2px solid #7ff0c6}
        .slide .person strong{display:block;font-size:16px}
        .slide .person small{color:rgba(255,255,255,.7)}
        .slide .stars{color:#ffd166;margin-top:4px;font-size:14px}
        .carousel-nav{display:flex;justify-content:center;gap:10px;margin-top:26px}
        .dot{width:11px;height:11px;border-radius:50%;background:rgba(255,255,255,.3);border:none;cursor:pointer;transition:all .3s}
        .dot.active{background:#7ff0c6;width:30px;border-radius:6px}
        .car-arrow{position:absolute;top:50%;transform:translateY(-50%);width:46px;height:46px;border-radius:50%;background:rgba(255,255,255,.14);border:1px solid rgba(255,255,255,.3);color:#fff;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:all .3s}
        .car-arrow:hover{background:#fff;color:var(--blue)}
        .car-arrow.prev{left:-64px}.car-arrow.next{right:-64px}

        /* ============ APPOINTMENT CTA ============ */
        .appt{position:relative;color:#fff;overflow:hidden}
        .appt::before{content:"";position:absolute;inset:0;background:linear-gradient(115deg,rgba(14,120,110,.94),rgba(17,72,140,.9)),url('https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=1600&q=70') center/cover;z-index:-1}
        .appt-inner{text-align:center;max-width:720px;margin:0 auto;padding:96px 0}
        .appt-inner h2{font-size:44px;color:#fff;margin-bottom:16px;letter-spacing:-.5px}
        .appt-inner p{font-size:18px;color:rgba(255,255,255,.9);margin-bottom:32px}
        .appt-ctas{display:flex;gap:14px;justify-content:center;flex-wrap:wrap}
        .appt-phone{margin-top:26px;font-size:15px;color:rgba(255,255,255,.9)}
        .appt-phone strong{font-size:20px;font-family:'Lora',serif}

        /* ============ GALLERY ============ */
        .gallery-grid{display:grid;grid-template-columns:repeat(4,1fr);grid-auto-rows:200px;gap:16px}
        .gallery-grid figure{position:relative;overflow:hidden;border-radius:16px;cursor:pointer}
        .gallery-grid figure img{width:100%;height:100%;object-fit:cover;transition:transform .6s ease}
        .gallery-grid figure::after{content:attr(data-cap);position:absolute;inset:0;display:flex;align-items:flex-end;padding:16px;color:#fff;font-weight:600;font-size:14px;background:linear-gradient(0deg,rgba(11,37,70,.75),transparent 55%);opacity:0;transition:opacity .35s}
        .gallery-grid figure:hover img{transform:scale(1.08)}
        .gallery-grid figure:hover::after{opacity:1}
        .g-wide{grid-column:span 2}.g-tall{grid-row:span 2}

        /* ============ NEWS ============ */
        .news{background:var(--soft)}
        .news-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:26px}
        .news-card{background:#fff;border:1px solid var(--line);border-radius:var(--radius);overflow:hidden;box-shadow:var(--shadow-sm);transition:all .3s}
        .news-card:hover{transform:translateY(-8px);box-shadow:var(--shadow)}
        .news-card .n-img{height:200px;overflow:hidden}
        .news-card .n-img img{width:100%;height:100%;object-fit:cover;transition:transform .5s}
        .news-card:hover .n-img img{transform:scale(1.07)}
        .news-body{padding:24px}
        .news-body .tag{display:inline-block;font-size:12px;font-weight:600;color:var(--blue);background:var(--blue-soft);padding:5px 12px;border-radius:20px;margin-bottom:12px}
        .news-body h3{font-size:19px;margin-bottom:10px;line-height:1.35}
        .news-body p{color:var(--muted);font-size:14.5px;margin-bottom:14px}
        .news-body .meta{display:flex;justify-content:space-between;align-items:center;font-size:13px;color:var(--muted)}
        .news-body .read{color:var(--green-d);font-weight:600}

        /* ============ CONTACT ============ */
        .contact-grid{display:grid;grid-template-columns:1fr 1fr;gap:44px}
        .contact-info h2{font-size:38px;margin-bottom:14px;letter-spacing:-.5px}
        .contact-info>p{color:var(--muted);font-size:17px;margin-bottom:28px}
        .info-row{display:flex;gap:16px;align-items:flex-start;margin-bottom:22px}
        .info-row .i-ic{width:50px;height:50px;flex-shrink:0;border-radius:14px;background:var(--blue-soft);color:var(--blue);display:flex;align-items:center;justify-content:center}
        .info-row:nth-child(even) .i-ic{background:var(--green-soft);color:var(--green-d)}
        .info-row strong{display:block;font-size:16px}
        .info-row span{color:var(--muted);font-size:15px}
        .map-embed{margin-top:8px;border-radius:18px;overflow:hidden;border:1px solid var(--line);box-shadow:var(--shadow-sm)}
        .map-embed iframe{width:100%;height:220px;border:0;display:block}
        .contact-form{background:#fff;border:1px solid var(--line);border-radius:22px;padding:38px;box-shadow:var(--shadow)}
        .contact-form h3{font-size:24px;margin-bottom:6px}
        .contact-form>p{color:var(--muted);font-size:15px;margin-bottom:22px}
        .form-row{display:grid;grid-template-columns:1fr 1fr;gap:16px}
        .form-group{display:flex;flex-direction:column;gap:8px;margin-bottom:18px}
        .form-group label{font-weight:600;font-size:14px}
        .form-group input,.form-group textarea,.form-group select{
            padding:13px 16px;border-radius:12px;border:1.5px solid var(--line);font-size:15px;font-family:inherit;background:var(--soft);transition:border-color .25s,background .25s;color:var(--ink);
        }
        .form-group input:focus,.form-group textarea:focus,.form-group select:focus{outline:none;border-color:var(--blue);background:#fff}
        .form-group textarea{min-height:120px;resize:vertical}
        .contact-form .btn{width:100%}
        #formStatus{display:block;margin-top:14px;text-align:center;font-size:14px}

        /* ============ FOOTER ============ */
        footer.site-footer{background:#0c2036;color:#a9bace;padding:76px 0 30px}
        .footer-grid{display:grid;grid-template-columns:2fr 1fr 1fr 1.3fr;gap:44px;margin-bottom:44px}
        .footer-brand .brand{color:#fff;margin-bottom:16px}
        .footer-brand p{font-size:14.5px;line-height:1.7;margin-bottom:20px}
        .socials{display:flex;gap:10px}
        .socials a{width:40px;height:40px;border-radius:11px;background:rgba(255,255,255,.08);display:flex;align-items:center;justify-content:center;color:#fff;transition:all .3s}
        .socials a:hover{background:var(--blue);transform:translateY(-3px)}
        .footer-col h4{color:#fff;font-family:'Inter',sans-serif;font-size:16px;font-weight:600;margin-bottom:18px}
        .footer-col ul{list-style:none;display:grid;gap:11px}
        .footer-col ul a{font-size:14.5px;color:#a9bace;transition:color .25s}
        .footer-col ul a:hover{color:#fff}
        .footer-col .fc-row{display:flex;gap:10px;align-items:flex-start;font-size:14.5px;margin-bottom:12px}
        .footer-col .fc-row svg{color:#7ff0c6;flex-shrink:0;margin-top:3px}
        .footer-bottom{border-top:1px solid rgba(255,255,255,.1);padding-top:24px;text-align:center;font-size:13.5px}

        /* ============ REVEAL ANIM ============ */
        .reveal{opacity:0;transform:translateY(34px);transition:opacity .8s ease,transform .8s ease}
        .reveal.visible{opacity:1;transform:none}

        /* ============ RESPONSIVE ============ */
        @media(max-width:1080px){
            .cards-grid,.doctors-grid,.gallery-grid{grid-template-columns:repeat(2,1fr)}
            .stats-grid{grid-template-columns:repeat(2,1fr)}
            .why-grid,.news-grid{grid-template-columns:repeat(2,1fr)}
            .hero h1{font-size:48px}
            .car-arrow{display:none}
        }
        @media(max-width:820px){
            nav.primary{display:none}
            .mobile-toggle{display:flex}
            .hero-inner,.about-grid,.contact-grid{grid-template-columns:1fr}
            .hero-card{display:none}
            .section{padding:78px 0}
            .section-head h2,.hero h1,.appt-inner h2{font-size:36px}
            .about-media .badge-float{right:12px}
        }
        @media(max-width:560px){
            .cards-grid,.doctors-grid,.why-grid,.news-grid,.stats-grid,.form-row{grid-template-columns:1fr}
            .gallery-grid{grid-template-columns:repeat(2,1fr);grid-auto-rows:150px}
            .g-wide{grid-column:span 2}.g-tall{grid-row:span 1}
            .hero h1{font-size:34px}
            .slide{padding:34px 26px}
        }
    </style>
</head>
<body>

<!-- ======= HEADER ======= -->
<header class="site-header">
    <div class="container nav-wrap">
        <a href="${pageContext.request.contextPath}/" class="brand">
            <span class="logo">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg>
            </span>
            Kaoutar<span>Care</span>
        </a>
        <nav class="primary">
            <a href="#about">About</a>
            <a href="#services">Services</a>
            <a href="#doctors">Doctors</a>
            <a href="#gallery">Gallery</a>
            <a href="#news">News</a>
            <a href="#contact">Contact</a>
        </nav>
        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/login" class="btn btn-ghost">Sign In</a>
            <a href="${pageContext.request.contextPath}/register-patient" class="btn btn-primary">Book Appointment</a>
            <button class="mobile-toggle" id="mobileToggle" aria-label="Menu">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 6h16M4 12h16M4 18h16" stroke-linecap="round"/></svg>
            </button>
        </div>
    </div>
    <div id="mobileMenu" style="display:none;border-top:1px solid var(--line);background:#fff">
        <div class="container" style="padding:20px 28px;display:flex;flex-direction:column;gap:14px">
            <a href="#about">About</a><a href="#services">Services</a><a href="#doctors">Doctors</a>
            <a href="#gallery">Gallery</a><a href="#news">News</a><a href="#contact">Contact</a>
            <a href="${pageContext.request.contextPath}/login" class="btn btn-ghost">Sign In</a>
            <a href="${pageContext.request.contextPath}/register-patient" class="btn btn-primary">Book Appointment</a>
        </div>
    </div>
</header>

<!-- ======= 1. HERO ======= -->
<section class="hero">
    <div class="container hero-inner">
        <div>
            <span class="eyebrow" style="background:rgba(255,255,255,.16);color:#7ff0c6">Certified Private Clinic</span>
            <h1>Your Health, <em>Our Priority</em></h1>
            <p class="lead">At KaoutarCare we combine experienced physicians, advanced medical technology and a warm, patient-first approach to deliver care you can truly trust.</p>
            <div class="hero-ctas">
                <a href="${pageContext.request.contextPath}/register-patient" class="btn btn-green">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                    Book Appointment
                </a>
                <a href="#contact" class="btn btn-outline-w">Contact Us</a>
            </div>
            <div class="hero-trust">
                <div class="t"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg> 20+ Years of Care</div>
                <div class="t"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg> 50+ Expert Doctors</div>
                <div class="t"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5"/></svg> 24/7 Emergency</div>
            </div>
        </div>
        <div class="hero-card">
            <h3>Need urgent care?</h3>
            <p>Our emergency team is available around the clock, every day of the year.</p>
            <div class="hc-row">
                <div class="hc-ic"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.7 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.9.34 1.85.57 2.81.7A2 2 0 0 1 22 16.92z"/></svg></div>
                <div><strong>+212 522 000 000</strong><small>Emergency Hotline</small></div>
            </div>
            <div class="hc-row">
                <div class="hc-ic"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg></div>
                <div><strong>Mon &ndash; Sun</strong><small>Open 24 hours</small></div>
            </div>
        </div>
    </div>
</section>

<!-- ======= 2. ABOUT ======= -->
<section class="section" id="about">
    <div class="container about-grid">
        <div class="about-media reveal">
            <img src="https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?auto=format&fit=crop&w=900&q=75" alt="KaoutarCare medical team">
            <div class="badge-float">
                <div class="bf-ic"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2 4 5v6c0 5 3.4 8.5 8 10 4.6-1.5 8-5 8-10V5l-8-3z"/><path d="m9 12 2 2 4-4"/></svg></div>
                <div><strong>100%</strong><small>Trusted Care</small></div>
            </div>
        </div>
        <div class="about-text reveal">
            <span class="eyebrow">About Our Clinic</span>
            <h2>A modern clinic built around your wellbeing</h2>
            <p>KaoutarCare is a private multi-specialty clinic dedicated to providing accessible, high-quality healthcare. From routine check-ups to specialized treatments, our team delivers compassionate care in a calm, state-of-the-art environment.</p>
            <ul class="about-list">
                <li><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M20 6 9 17l-5-5"/></svg> Board-certified specialists across every major field</li>
                <li><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M20 6 9 17l-5-5"/></svg> Advanced diagnostic and imaging technology</li>
                <li><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M20 6 9 17l-5-5"/></svg> Personalized treatment plans for every patient</li>
            </ul>
            <a href="#services" class="btn btn-primary">Explore Our Services</a>
        </div>
    </div>
</section>

<!-- ======= STATISTICS ======= -->
<section class="section stats" style="padding-top:40px">
    <div class="container">
        <div class="stats-grid">
            <div class="stat-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 8v8M8 12h8"/><circle cx="12" cy="12" r="10"/></svg></div>
                <div class="num" data-target="20" data-suffix="+">0</div><div class="lbl">Years of Experience</div>
            </div>
            <div class="stat-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg></div>
                <div class="num" data-target="50" data-suffix="+">0</div><div class="lbl">Qualified Doctors</div>
            </div>
            <div class="stat-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.6l-1-1a5.5 5.5 0 0 0-7.8 7.8l1 1L12 21l7.8-7.6 1-1a5.5 5.5 0 0 0 0-7.8z"/></svg></div>
                <div class="num" data-target="15000" data-suffix="+">0</div><div class="lbl">Happy Patients</div>
            </div>
            <div class="stat-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 21h18M6 21V7l6-4 6 4v14M10 9h4M10 13h4M10 17h4"/></svg></div>
                <div class="num" data-target="12" data-suffix="">0</div><div class="lbl">Medical Departments</div>
            </div>
        </div>
    </div>
</section>

<!-- ======= 3. SERVICES ======= -->
<section class="section services" id="services">
    <div class="container">
        <div class="section-head reveal">
            <span class="eyebrow">What We Offer</span>
            <h2>Our Medical Services</h2>
            <p>Comprehensive care under one roof, delivered by specialists using the latest medical technology.</p>
        </div>
        <div class="cards-grid">
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M8 2v4M16 2v4M4 8h16M6 8v10a4 4 0 0 0 4 4h1M18 8v4"/><circle cx="18" cy="16" r="3"/><path d="M18 14v.01"/></svg></div>
                <h3>General Medicine</h3><p>Routine check-ups, preventive care and management of everyday health conditions.</p>
            </div>
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.6l-1-1a5.5 5.5 0 0 0-7.8 7.8L12 21l8.8-8.6a5.5 5.5 0 0 0 0-7.8z"/><path d="M3.5 12H8l2-4 3 6 2-3h5"/></svg></div>
                <h3>Cardiology</h3><p>Advanced heart care, diagnostics and treatment for cardiovascular conditions.</p>
            </div>
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="8" r="4"/><path d="M6 21v-1a6 6 0 0 1 12 0v1"/><path d="M12 12v3"/></svg></div>
                <h3>Pediatrics</h3><p>Gentle, specialized medical care for infants, children and adolescents.</p>
            </div>
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="9"/><path d="M8 12a4 4 0 0 1 8 0M9 9h.01M15 9h.01"/></svg></div>
                <h3>Dermatology</h3><p>Diagnosis and treatment of skin, hair and nail conditions for all ages.</p>
            </div>
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 5.5c-2-2-6-2-6 2 0 5 2 12 4 12s1.5-4 2-4 0 4 2 4 4-7 4-12c0-4-4-4-6-2z"/></svg></div>
                <h3>Dentistry</h3><p>Complete dental care from cleanings and fillings to cosmetic treatments.</p>
            </div>
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 2v6l-4 8a4 4 0 0 0 4 6h6a4 4 0 0 0 4-6l-4-8V2"/><path d="M8 2h8M7 14h10"/></svg></div>
                <h3>Laboratory</h3><p>Fast, accurate lab testing and blood analysis with same-day results.</p>
            </div>
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="9"/><path d="M12 3v18M3 12h18" opacity=".4"/><circle cx="12" cy="12" r="3"/></svg></div>
                <h3>Radiology</h3><p>X-ray, ultrasound, MRI and CT imaging for precise diagnosis.</p>
            </div>
            <div class="service-card reveal">
                <div class="s-ic"><svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2a10 10 0 1 0 10 10"/><path d="M12 6v6l4 2"/><path d="M16 2h6v6"/></svg></div>
                <h3>Emergency Care</h3><p>24/7 emergency department ready to respond to any urgent medical need.</p>
            </div>
        </div>
    </div>
</section>

<!-- ======= 4. WHY CHOOSE US ======= -->
<section class="section" id="why">
    <div class="container">
        <div class="section-head reveal">
            <span class="eyebrow">Why KaoutarCare</span>
            <h2>Why Choose Us</h2>
            <p>Thousands of patients trust us for one reason &mdash; we put their health and comfort first.</p>
        </div>
        <div class="why-grid">
            <div class="why-card reveal"><div class="w-ic"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 15a4 4 0 0 0 4-4V5a4 4 0 0 0-8 0v6a4 4 0 0 0 4 4zM6 11a6 6 0 0 0 12 0M12 17v4"/></svg></div><div><h3>Experienced Doctors</h3><p>A team of highly qualified, board-certified specialists.</p></div></div>
            <div class="why-card reveal"><div class="w-ic"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="14" rx="2"/><path d="M8 21h8M12 18v3M7 9h4M9 7v4"/></svg></div><div><h3>Modern Equipment</h3><p>State-of-the-art diagnostic and treatment technology.</p></div></div>
            <div class="why-card reveal"><div class="w-ic"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M12 6v12M15 9.5a3 3 0 0 0-3-1.5c-2 0-3 1-3 2s1 1.6 3 2 3 1 3 2-1 2-3 2a3 3 0 0 1-3-1.5"/></svg></div><div><h3>Affordable Care</h3><p>Transparent pricing and flexible payment options.</p></div></div>
            <div class="why-card reveal"><div class="w-ic"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M12 7v5l3 2"/></svg></div><div><h3>24/7 Emergency</h3><p>Round-the-clock emergency services, every day.</p></div></div>
            <div class="why-card reveal"><div class="w-ic"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M13 2 3 14h7l-1 8 10-12h-7l1-8z"/></svg></div><div><h3>Fast Appointments</h3><p>Book online in minutes with minimal waiting time.</p></div></div>
            <div class="why-card reveal"><div class="w-ic"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20.8 4.6a5.5 5.5 0 0 0-7.8 0L12 5.6l-1-1a5.5 5.5 0 0 0-7.8 7.8L12 21l7.8-7.6 1-1a5.5 5.5 0 0 0 0-7.8z"/></svg></div><div><h3>Patient-Centered Care</h3><p>Every treatment plan is tailored to you and your needs.</p></div></div>
        </div>
    </div>
</section>

<!-- ======= 5. DOCTORS ======= -->
<section class="section doctors" id="doctors">
    <div class="container">
        <div class="section-head reveal">
            <span class="eyebrow">Our Specialists</span>
            <h2>Meet Our Doctors</h2>
            <p>Compassionate experts committed to delivering the highest standard of care.</p>
        </div>
        <div class="doctors-grid">
            <div class="doctor-card reveal">
                <div class="doctor-photo"><span class="exp">15 yrs exp.</span><img src="https://images.unsplash.com/photo-1612531386530-97286d97c2d2?auto=format&fit=crop&w=500&q=70" alt="Dr. Youssef El Hassani"></div>
                <div class="doctor-body"><h3>Dr. Youssef El Hassani</h3><div class="spec">Cardiologist</div><p>Specialist in interventional cardiology and preventive heart care.</p><a href="${pageContext.request.contextPath}/register-patient" class="btn btn-primary">Book Appointment</a></div>
            </div>
            <div class="doctor-card reveal">
                <div class="doctor-photo"><span class="exp">12 yrs exp.</span><img src="https://images.unsplash.com/photo-1594824476967-48c8b964273f?auto=format&fit=crop&w=500&q=70" alt="Dr. Nadia Tazi"></div>
                <div class="doctor-body"><h3>Dr. Nadia Tazi</h3><div class="spec">Pediatrician</div><p>Dedicated to the health and development of children of all ages.</p><a href="${pageContext.request.contextPath}/register-patient" class="btn btn-primary">Book Appointment</a></div>
            </div>
            <div class="doctor-card reveal">
                <div class="doctor-photo"><span class="exp">18 yrs exp.</span><img src="https://images.unsplash.com/photo-1622253692010-333f2da6031d?auto=format&fit=crop&w=500&q=70" alt="Dr. Julien Moreau"></div>
                <div class="doctor-body"><h3>Dr. Julien Moreau</h3><div class="spec">Neurologist</div><p>Expert in diagnosis and treatment of neurological disorders.</p><a href="${pageContext.request.contextPath}/register-patient" class="btn btn-primary">Book Appointment</a></div>
            </div>
            <div class="doctor-card reveal">
                <div class="doctor-photo"><span class="exp">10 yrs exp.</span><img src="https://images.unsplash.com/photo-1582750433449-648ed127bb54?auto=format&fit=crop&w=500&q=70" alt="Dr. Leila Amrani"></div>
                <div class="doctor-body"><h3>Dr. Leila Amrani</h3><div class="spec">Dermatologist</div><p>Focused on medical and cosmetic skin health for every patient.</p><a href="${pageContext.request.contextPath}/register-patient" class="btn btn-primary">Book Appointment</a></div>
            </div>
        </div>
    </div>
</section>

<!-- ======= 6. TESTIMONIALS ======= -->
<section class="section testimonials" id="testimonials">
    <div class="container">
        <div class="section-head reveal">
            <span class="eyebrow" style="background:rgba(255,255,255,.16);color:#7ff0c6">Testimonials</span>
            <h2>What Our Patients Say</h2>
            <p>Real stories from people who trusted us with their health.</p>
        </div>
        <div class="carousel reveal">
            <button class="car-arrow prev" id="carPrev" aria-label="Previous"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M15 18l-6-6 6-6"/></svg></button>
            <button class="car-arrow next" id="carNext" aria-label="Next"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 18l6-6-6-6"/></svg></button>
            <div class="slides">
                <div class="slides-track" id="slidesTrack">
                    <div class="slide">
                        <div class="quote-mark">&ldquo;</div>
                        <p class="q">The care I received at KaoutarCare was exceptional. The doctors truly listened, and the whole team made me feel safe and supported throughout my treatment.</p>
                        <div class="person"><img src="https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=200&q=70" alt="Karim A."><div><strong>Karim Alaoui</strong><small>Cardiology Patient</small><div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div></div></div>
                    </div>
                    <div class="slide">
                        <div class="quote-mark">&ldquo;</div>
                        <p class="q">Booking was effortless and there was almost no waiting time. The clinic is spotless and modern &mdash; it feels reassuring the moment you walk in.</p>
                        <div class="person"><img src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=200&q=70" alt="Fatima B."><div><strong>Fatima Benkirane</strong><small>General Medicine</small><div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div></div></div>
                    </div>
                    <div class="slide">
                        <div class="quote-mark">&ldquo;</div>
                        <p class="q">My daughter is always nervous about doctors, but the pediatric team was so warm and patient with her. We finally found a clinic we can rely on.</p>
                        <div class="person"><img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=200&q=70" alt="Chloé D."><div><strong>Chloé Durand</strong><small>Parent, Pediatrics</small><div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div></div></div>
                    </div>
                    <div class="slide">
                        <div class="quote-mark">&ldquo;</div>
                        <p class="q">From the emergency team to the follow-up, everything was handled with professionalism and genuine kindness. I highly recommend KaoutarCare.</p>
                        <div class="person"><img src="https://images.unsplash.com/photo-1607990281513-2c110a25bd8c?auto=format&fit=crop&w=200&q=70" alt="Mehdi N."><div><strong>Mehdi Nasri</strong><small>Emergency Care</small><div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div></div></div>
                    </div>
                </div>
            </div>
            <div class="carousel-nav" id="carDots"></div>
        </div>
    </div>
</section>

<!-- ======= 7. APPOINTMENT CTA ======= -->
<section class="appt">
    <div class="container appt-inner reveal">
        <span class="eyebrow" style="background:rgba(255,255,255,.16);color:#fff">Ready When You Are</span>
        <h2>Book Your Appointment Today</h2>
        <p>Take the first step toward better health. Schedule a visit with one of our specialists in just a few clicks.</p>
        <div class="appt-ctas">
            <a href="${pageContext.request.contextPath}/register-patient" class="btn btn-green">Book Appointment</a>
            <a href="#contact" class="btn btn-outline-w">Contact Us</a>
        </div>
        <div class="appt-phone">Or call us directly: <strong>+212 522 000 000</strong></div>
    </div>
</section>

<!-- ======= 8. GALLERY ======= -->
<section class="section" id="gallery">
    <div class="container">
        <div class="section-head reveal">
            <span class="eyebrow">Our Facility</span>
            <h2>Inside Our Clinic</h2>
            <p>A calm, clean and modern environment designed for your comfort and recovery.</p>
        </div>
        <div class="gallery-grid reveal">
            <figure class="g-wide g-tall" data-cap="Reception &amp; Waiting Area"><img src="https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&w=800&q=70" alt="Clinic reception"></figure>
            <figure data-cap="Consultation Room"><img src="https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&w=500&q=70" alt="Consultation room"></figure>
            <figure data-cap="Medical Equipment"><img src="https://images.unsplash.com/photo-1580281658626-ee379f3cce93?auto=format&fit=crop&w=500&q=70" alt="Medical equipment"></figure>
            <figure data-cap="Our Medical Staff"><img src="https://images.unsplash.com/photo-1584982751601-97dcc096659c?auto=format&fit=crop&w=500&q=70" alt="Medical staff"></figure>
            <figure data-cap="Patient Room"><img src="https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=500&q=70" alt="Hospital room"></figure>
            <figure class="g-wide" data-cap="Laboratory"><img src="https://images.unsplash.com/photo-1516841273335-e39b37888115?auto=format&fit=crop&w=800&q=70" alt="Laboratory"></figure>
        </div>
    </div>
</section>

<!-- ======= 9. NEWS ======= -->
<section class="section news" id="news">
    <div class="container">
        <div class="section-head reveal">
            <span class="eyebrow">Health &amp; Wellness</span>
            <h2>Latest Medical News</h2>
            <p>Tips, insights and updates from our medical experts to help you stay healthy.</p>
        </div>
        <div class="news-grid">
            <article class="news-card reveal">
                <div class="n-img"><img src="https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?auto=format&fit=crop&w=600&q=70" alt="Heart health"></div>
                <div class="news-body"><span class="tag">Cardiology</span><h3>5 Everyday Habits for a Healthier Heart</h3><p>Simple, science-backed lifestyle changes that can dramatically reduce your risk of heart disease.</p><div class="meta"><span>Jul 10, 2026</span><a href="#" class="read">Read more &rarr;</a></div></div>
            </article>
            <article class="news-card reveal">
                <div class="n-img"><img src="https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=600&q=70" alt="Vaccination"></div>
                <div class="news-body"><span class="tag">Pediatrics</span><h3>Your Complete Child Vaccination Guide</h3><p>Everything parents need to know about keeping their children's immunizations on schedule.</p><div class="meta"><span>Jul 4, 2026</span><a href="#" class="read">Read more &rarr;</a></div></div>
            </article>
            <article class="news-card reveal">
                <div class="n-img"><img src="https://images.unsplash.com/photo-1629909613654-28e377c37b09?auto=format&fit=crop&w=600&q=70" alt="Preventive care"></div>
                <div class="news-body"><span class="tag">Wellness</span><h3>Why Regular Check-Ups Matter More Than You Think</h3><p>Preventive screenings can catch health issues early &mdash; when they're easiest to treat.</p><div class="meta"><span>Jun 28, 2026</span><a href="#" class="read">Read more &rarr;</a></div></div>
            </article>
        </div>
    </div>
</section>

<!-- ======= 10. CONTACT ======= -->
<section class="section" id="contact" style="background:var(--soft)">
    <div class="container contact-grid">
        <div class="contact-info reveal">
            <span class="eyebrow">Get In Touch</span>
            <h2>Contact &amp; Visit Us</h2>
            <p>Have a question or need to schedule a visit? Our team is here to help you every step of the way.</p>
            <div class="info-row"><div class="i-ic"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 12-9 12s-9-5-9-12a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg></div><div><strong>Address</strong><span>123 Boulevard Zerktouni, Casablanca, Morocco</span></div></div>
            <div class="info-row"><div class="i-ic"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6A19.79 19.79 0 0 1 2.09 4.18 2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.7 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.9.34 1.85.57 2.81.7A2 2 0 0 1 22 16.92z"/></svg></div><div><strong>Phone</strong><span>+212 522 000 000</span></div></div>
            <div class="info-row"><div class="i-ic"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="4" width="20" height="16" rx="2"/><path d="m22 7-10 6L2 7"/></svg></div><div><strong>Email</strong><span>contact@kaoutarcare.com</span></div></div>
            <div class="info-row"><div class="i-ic"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg></div><div><strong>Opening Hours</strong><span>Mon &ndash; Fri: 8:00 &ndash; 20:00 &middot; Sat &ndash; Sun: 9:00 &ndash; 18:00 &middot; Emergency 24/7</span></div></div>
            <div class="map-embed">
                <iframe src="https://www.google.com/maps?q=Casablanca%2C%20Morocco&t=&z=12&ie=UTF8&iwloc=&output=embed" loading="lazy" title="Clinic location map"></iframe>
            </div>
        </div>
        <div class="contact-form reveal">
            <h3>Send Us a Message</h3>
            <p>Fill in the form and we'll get back to you shortly.</p>
            <form id="contactForm" onsubmit="handleSubmit(event)">
                <div class="form-row">
                    <div class="form-group"><label for="fname">Full Name</label><input id="fname" type="text" required placeholder="Your name"></div>
                    <div class="form-group"><label for="fphone">Phone</label><input id="fphone" type="text" placeholder="+212 ..."></div>
                </div>
                <div class="form-group"><label for="femail">Email</label><input id="femail" type="email" required placeholder="you@example.com"></div>
                <div class="form-group"><label for="fdept">Department</label>
                    <select id="fdept"><option>General Medicine</option><option>Cardiology</option><option>Pediatrics</option><option>Dermatology</option><option>Dentistry</option><option>Emergency Care</option></select>
                </div>
                <div class="form-group"><label for="fmsg">Message</label><textarea id="fmsg" placeholder="How can we help you?"></textarea></div>
                <button type="submit" class="btn btn-green">Send Message</button>
                <small id="formStatus"></small>
            </form>
        </div>
    </div>
</section>

<!-- ======= 11. FOOTER ======= -->
<footer class="site-footer">
    <div class="container">
        <div class="footer-grid">
            <div class="footer-brand">
                <a href="#" class="brand"><span class="logo"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M22 12h-4l-3 9L9 3l-3 9H2"/></svg></span>Kaoutar<span style="color:#7ff0c6">Care</span></a>
                <p>A modern private clinic dedicated to providing trusted, patient-centered healthcare with compassion and expertise.</p>
                <div class="socials">
                    <a href="#" aria-label="Facebook"><svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"><path d="M13 22v-8h3l1-4h-4V8c0-1 .5-1.5 2-1.5h2V3.1C18.5 3 17.3 3 16.2 3 13.5 3 12 4.7 12 7.4V10H9v4h3v8h1z"/></svg></a>
                    <a href="#" aria-label="Twitter"><svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"><path d="M22 5.9c-.7.3-1.5.6-2.3.7.8-.5 1.5-1.3 1.8-2.3-.8.5-1.7.8-2.6 1a4 4 0 0 0-6.9 3.7A11.4 11.4 0 0 1 3.8 4.6a4 4 0 0 0 1.2 5.4c-.6 0-1.2-.2-1.8-.5a4 4 0 0 0 3.2 4c-.5.1-1.1.2-1.7.1a4 4 0 0 0 3.7 2.8A8 8 0 0 1 2 19.5 11.3 11.3 0 0 0 8.1 21c7.4 0 11.5-6.2 11.5-11.5v-.5c.8-.6 1.5-1.3 2-2.1z"/></svg></a>
                    <a href="#" aria-label="Instagram"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="2" width="20" height="20" rx="5"/><circle cx="12" cy="12" r="4"/><path d="M17.5 6.5h.01"/></svg></a>
                    <a href="#" aria-label="LinkedIn"><svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"><path d="M4.98 3.5A2.5 2.5 0 1 0 5 8.5a2.5 2.5 0 0 0-.02-5zM3 9h4v12H3zM9 9h3.8v1.7h.05c.53-1 1.8-2 3.7-2 4 0 4.7 2.6 4.7 6V21h-4v-5.3c0-1.3 0-3-1.8-3s-2.1 1.4-2.1 2.9V21H9z"/></svg></a>
                </div>
            </div>
            <div class="footer-col">
                <h4>Quick Links</h4>
                <ul><li><a href="#about">About Us</a></li><li><a href="#doctors">Our Doctors</a></li><li><a href="#gallery">Gallery</a></li><li><a href="#news">Medical News</a></li><li><a href="${pageContext.request.contextPath}/login">Patient Login</a></li></ul>
            </div>
            <div class="footer-col">
                <h4>Services</h4>
                <ul><li><a href="#services">General Medicine</a></li><li><a href="#services">Cardiology</a></li><li><a href="#services">Pediatrics</a></li><li><a href="#services">Laboratory</a></li><li><a href="#services">Emergency Care</a></li></ul>
            </div>
            <div class="footer-col">
                <h4>Contact</h4>
                <div class="fc-row"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 12-9 12s-9-5-9-12a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg><span>123 Boulevard Zerktouni, Casablanca</span></div>
                <div class="fc-row"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6A19.79 19.79 0 0 1 2.09 4.18 2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.7 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.9.34 1.85.57 2.81.7A2 2 0 0 1 22 16.92z"/></svg><span>+212 522 000 000</span></div>
                <div class="fc-row"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="4" width="20" height="16" rx="2"/><path d="m22 7-10 6L2 7"/></svg><span>contact@kaoutarcare.com</span></div>
            </div>
        </div>
        <div class="footer-bottom">&copy; 2026 KaoutarCare Medical Clinic. All rights reserved.</div>
    </div>
</footer>

<script>
    // Mobile menu
    var mt=document.getElementById('mobileToggle'),mm=document.getElementById('mobileMenu');
    mt.addEventListener('click',function(){mm.style.display=mm.style.display==='none'?'block':'none';});

    // Smooth scroll + close mobile menu
    document.querySelectorAll('a[href^="#"]').forEach(function(a){
        a.addEventListener('click',function(e){
            var href=this.getAttribute('href');
            if(!href||href==='#')return;
            var t=document.querySelector(href);
            if(t){e.preventDefault();t.scrollIntoView({behavior:'smooth'});if(window.innerWidth<=820)mm.style.display='none';}
        });
    });

    // Reveal on scroll
    var io=new IntersectionObserver(function(entries){
        entries.forEach(function(en){if(en.isIntersecting){en.target.classList.add('visible');io.unobserve(en.target);}});
    },{threshold:0.12});
    document.querySelectorAll('.reveal').forEach(function(el){io.observe(el);});

    // Animated stat counters
    var counted=false;
    var statObserver=new IntersectionObserver(function(entries){
        entries.forEach(function(en){
            if(en.isIntersecting&&!counted){
                counted=true;
                document.querySelectorAll('.num[data-target]').forEach(function(el){
                    var target=parseInt(el.getAttribute('data-target'),10);
                    var suffix=el.getAttribute('data-suffix')||'';
                    var start=0,dur=1600,t0=null;
                    function step(ts){
                        if(!t0)t0=ts;var p=Math.min((ts-t0)/dur,1);
                        var val=Math.floor(p*(target-start)+start);
                        el.textContent=val.toLocaleString()+suffix;
                        if(p<1)requestAnimationFrame(step);else el.textContent=target.toLocaleString()+suffix;
                    }
                    requestAnimationFrame(step);
                });
            }
        });
    },{threshold:0.4});
    var statsSection=document.querySelector('.stats-grid');
    if(statsSection)statObserver.observe(statsSection);

    // Testimonial carousel
    (function(){
        var track=document.getElementById('slidesTrack');
        var slides=track?track.children.length:0;
        var dotsWrap=document.getElementById('carDots');
        var idx=0,timer=null;
        if(!track)return;
        for(var i=0;i<slides;i++){
            var d=document.createElement('button');d.className='dot'+(i===0?' active':'');
            (function(n){d.addEventListener('click',function(){go(n);});})(i);
            dotsWrap.appendChild(d);
        }
        function go(n){
            idx=(n+slides)%slides;
            track.style.transform='translateX(-'+(idx*100)+'%)';
            Array.prototype.forEach.call(dotsWrap.children,function(dot,i){dot.classList.toggle('active',i===idx);});
            restart();
        }
        function restart(){if(timer)clearInterval(timer);timer=setInterval(function(){go(idx+1);},6000);}
        document.getElementById('carNext').addEventListener('click',function(){go(idx+1);});
        document.getElementById('carPrev').addEventListener('click',function(){go(idx-1);});
        restart();
    })();

    // Contact form (client-side only)
    function handleSubmit(e){
        e.preventDefault();
        var btn=e.target.querySelector('button[type="submit"]');
        var status=document.getElementById('formStatus');
        btn.disabled=true;btn.textContent='Sending...';
        setTimeout(function(){
            status.textContent='✓ Thank you! Your message has been sent. We will contact you soon.';
            status.style.color='#0e9a6c';
            btn.disabled=false;btn.textContent='Send Message';e.target.reset();
        },900);
    }
</script>
</body>
</html>
