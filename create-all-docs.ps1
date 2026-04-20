# Script pour créer toutes les pages de documentation avec le bon encodage UTF-8
$docsPath = "C:\Users\Shaima\CascadeProjects\portfolio-professionnel\docs"

# Liste des pages à créer
$pages = @(
    @{name="routeur.html"; title="Routeur"; icon="fas fa-router"; subtitle="Interconnexion de réseaux"},
    @{name="apache.html"; title="Apache"; icon="fas fa-feather-alt"; subtitle="Serveur web open source"},
    @{name="mysql.html"; title="MySQL"; icon="fas fa-database"; subtitle="Système de gestion de base de données"},
    @{name="glpi.html"; title="GLPI"; icon="fas fa-ticket-alt"; subtitle="Gestion de parc informatique"},
    @{name="zabbix.html"; title="Zabbix"; icon="fas fa-chart-line"; subtitle="Supervision et monitoring"},
    @{name="stormshield.html"; title="Firewall Stormshield"; icon="fas fa-fire"; subtitle="Sécurité réseau avancée"},
    @{name="intervlan.html"; title="Routage InterVLAN"; icon="fas fa-sitemap"; subtitle="Communication entre VLANs"},
    @{name="ssh.html"; title="SSH"; icon="fas fa-key"; subtitle="Accès distant sécurisé"},
    @{name="vlan.html"; title="VLAN"; icon="fas fa-layer-group"; subtitle="Réseaux locaux virtuels"},
    @{name="packet-tracer.html"; title="TP Cisco Packet Tracer"; icon="fas fa-project-diagram"; subtitle="Simulation de réseaux"}
)

foreach ($page in $pages) {
    $content = @"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Documentation - $($page.title)</title>
    <link rel="stylesheet" href="../styles.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="../index.html" class="nav-logo">Portfolio</a>
            <div class="nav-menu" id="nav-menu">
                <a href="../index.html" class="nav-link">Accueil</a>
                <a href="../projets.html" class="nav-link">Projets</a>
                <a href="../documentation.html" class="nav-link active">Documentation</a>
                <a href="../veille.html" class="nav-link">Veille Technologique</a>
                <a href="../contact.html" class="nav-link">Contact</a>
            </div>
            <div class="nav-toggle" id="nav-toggle">
                <span class="bar"></span>
                <span class="bar"></span>
                <span class="bar"></span>
            </div>
        </div>
    </nav>

    <section class="hero" style="min-height: 40vh;">
        <div class="hero-content">
            <h1><i class="$($page.icon)"></i> $($page.title)</h1>
            <p>$($page.subtitle)</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="doc-detail">
                <h2>Introduction</h2>
                <p>Documentation complète sur $($page.title).</p>
                
                <h3>Concepts clés :</h3>
                <ul>
                    <li>Configuration et mise en place</li>
                    <li>Bonnes pratiques</li>
                    <li>Cas d'usage</li>
                    <li>Dépannage</li>
                    <li>Optimisation</li>
                </ul>

                <h3>Avantages :</h3>
                <ul>
                    <li>Solution professionnelle</li>
                    <li>Performance optimale</li>
                    <li>Sécurité renforcée</li>
                    <li>Facilité de gestion</li>
                    <li>Documentation complète</li>
                </ul>

                <div class="pdf-section">
                    <h3>Documentation complète</h3>
                    <div class="pdf-viewer">
                        <iframe src="../documents/$($page.name.Replace('.html',''))-documentation.pdf" width="100%" height="600px"></iframe>
                    </div>
                    <div class="pdf-download">
                        <a href="../documents/$($page.name.Replace('.html',''))-documentation.pdf" download class="btn btn-primary">
                            <i class="fas fa-download"></i> Télécharger la documentation PDF
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>Navigation</h3>
                    <a href="../index.html">Accueil</a>
                    <a href="../projets.html">Projets</a>
                    <a href="../veille.html">Veille Technologique</a>
                </div>
                <div class="footer-section">
                    <h3>Contact</h3>
                    <a href="mailto:naoufal.essaidi@example.com">naoufal.essaidi@example.com</a>
                    <a href="https://github.com/" target="_blank">Mon GitHub</a>
                    <a href="https://linkedin.com/" target="_blank">LinkedIn</a>
                </div>
                <div class="footer-section">
                    <h3>Mentions Légales</h3>
                    <a href="../mentions-legales.html">Mentions Légales</a>
                    <p>Conditions d'utilisation</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 Naoufal ES-SAIDI. Tous droits réservés.</p>
            </div>
        </div>
    </footer>

    <script>
        const navToggle = document.getElementById('nav-toggle');
        const navMenu = document.getElementById('nav-menu');
        
        navToggle.addEventListener('click', () => {
            navMenu.classList.toggle('active');
        });
    </script>
</body>
</html>
"@
    
    $content | Out-File -FilePath "$docsPath\$($page.name)" -Encoding UTF8
    Write-Host "Created: $($page.name)"
}

Write-Host "All pages created successfully!"
