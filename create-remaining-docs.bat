@echo off
chcp 65001 > nul

echo Creating remaining documentation files...

REM Create each remaining file using echo with UTF-8 encoding
powershell -Command "[System.IO.File]::WriteAllText('docs\dhcp.html', (Get-Content -Path 'docs\dhcp.html' -Raw), [System.Text.Encoding]::UTF8)" 2>nul
powershell -Command "[System.IO.File]::WriteAllText('docs\dns.html', (Get-Content -Path 'docs\dns.html' -Raw), [System.Text.Encoding]::UTF8)" 2>nul

echo Creating active-directory.html...
(
echo ^<!DOCTYPE html^>
echo ^<html lang="fr"^>
echo ^<head^>
echo     ^<meta charset="UTF-8"^>
echo     ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo     ^<title^>Documentation - Active Directory^</title^>
echo     ^<link rel="stylesheet" href="../styles.css"^>
echo     ^<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"^>
echo ^</head^>
echo ^<body^>
echo     ^<nav class="navbar"^>
echo         ^<div class="nav-container"^>
echo             ^<a href="../index.html" class="nav-logo"^>Portfolio^</a^>
echo             ^<div class="nav-menu" id="nav-menu"^>
echo                 ^<a href="../index.html" class="nav-link"^>Accueil^</a^>
echo                 ^<a href="../projets.html" class="nav-link"^>Projets^</a^>
echo                 ^<a href="../documentation.html" class="nav-link active"^>Documentation^</a^>
echo                 ^<a href="../veille.html" class="nav-link"^>Veille Technologique^</a^>
echo                 ^<a href="../contact.html" class="nav-link"^>Contact^</a^>
echo             ^</div^>
echo             ^<div class="nav-toggle" id="nav-toggle"^>
echo                 ^<span class="bar"^>^</span^>
echo                 ^<span class="bar"^>^</span^>
echo                 ^<span class="bar"^>^</span^>
echo             ^</div^>
echo         ^</div^>
echo     ^</nav^>
echo.
echo     ^<section class="hero" style="min-height: 40vh;"^>
echo         ^<div class="hero-content"^>
echo             ^<h1^>^<i class="fas fa-users-cog"^>^</i^> Active Directory^</h1^>
echo             ^<p^>Service d'annuaire et gestion centralisée Windows^</p^>
echo         ^</div^>
echo     ^</section^>
echo.
echo     ^<section class="section"^>
echo         ^<div class="container"^>
echo             ^<div class="doc-detail"^>
echo                 ^<h2^>Introduction à Active Directory^</h2^>
echo                 ^<p^>Active Directory ^(AD^) est un service d'annuaire développé par Microsoft pour les domaines Windows.^</p^>
echo                 
echo                 ^<h3^>Concepts clés :^</h3^>
echo                 ^<ul^>
echo                     ^<li^>^<strong^>Domaine :^</strong^> Unité administrative de base^</li^>
echo                     ^<li^>^<strong^>Contrôleur de domaine :^</strong^> Serveur hébergeant AD^</li^>
echo                     ^<li^>^<strong^>Unités d'Organisation ^(OU^) :^</strong^> Conteneurs pour organiser^</li^>
echo                     ^<li^>^<strong^>Stratégies de groupe ^(GPO^) :^</strong^> Politiques centralisées^</li^>
echo                     ^<li^>^<strong^>Forêt et Arborescence :^</strong^> Structure hiérarchique^</li^>
echo                 ^</ul^>
echo.
echo                 ^<h3^>Avantages :^</h3^>
echo                 ^<ul^>
echo                     ^<li^>Authentification unique ^(SSO^)^</li^>
echo                     ^<li^>Gestion centralisée des droits^</li^>
echo                     ^<li^>Distribution automatique de logiciels^</li^>
echo                     ^<li^>Configuration des postes via GPO^</li^>
echo                     ^<li^>Réplication multi-sites^</li^>
echo                 ^</ul^>
echo.
echo                 ^<div class="pdf-section"^>
echo                     ^<h3^>Documentation complète^</h3^>
echo                     ^<div class="pdf-download"^>
echo                         ^<p^>La documentation PDF sera bientôt disponible.^</p^>
echo                         ^<button class="btn btn-primary" disabled^>
echo                             ^<i class="fas fa-download"^>^</i^> Télécharger la documentation PDF ^(Bientôt disponible^)
echo                         ^</button^>
echo                     ^</div^>
echo                 ^</div^>
echo             ^</div^>
echo         ^</div^>
echo     ^</section^>
echo.
echo     ^<footer class="footer"^>
echo         ^<div class="container"^>
echo             ^<div class="footer-content"^>
echo                 ^<div class="footer-section"^>
echo                     ^<h3^>Navigation^</h3^>
echo                     ^<a href="../index.html"^>Accueil^</a^>
echo                     ^<a href="../projets.html"^>Projets^</a^>
echo                     ^<a href="../veille.html"^>Veille Technologique^</a^>
echo                 ^</div^>
echo                 ^<div class="footer-section"^>
echo                     ^<h3^>Contact^</h3^>
echo                     ^<a href="mailto:naoufal.essaidi@example.com"^>naoufal.essaidi@example.com^</a^>
echo                     ^<a href="https://github.com/" target="_blank"^>Mon GitHub^</a^>
echo                     ^<a href="https://linkedin.com/" target="_blank"^>LinkedIn^</a^>
echo                 ^</div^>
echo                 ^<div class="footer-section"^>
echo                     ^<h3^>Mentions Légales^</h3^>
echo                     ^<a href="../mentions-legales.html"^>Mentions Légales^</a^>
echo                     ^<p^>Conditions d'utilisation^</p^>
echo                 ^</div^>
echo             ^</div^>
echo             ^<div class="footer-bottom"^>
echo                 ^<p^>^&copy; 2024 Naoufal ES-SAIDI. Tous droits réservés.^</p^>
echo             ^</div^>
echo         ^</div^>
echo     ^</footer^>
echo.
echo     ^<script^>
echo         const navToggle = document.getElementById^('nav-toggle'^);
echo         const navMenu = document.getElementById^('nav-menu'^);
echo         
echo         navToggle.addEventListener^('click', ^(^) =^> {
echo             navMenu.classList.toggle^('active'^);
echo         }^);
echo     ^</script^>
echo ^</body^>
echo ^</html^>
) > docs\active-directory.html

echo Done!
