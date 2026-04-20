# Script pour créer les pages de documentation avec le bon encodage UTF-8

$docsPath = "C:\Users\Shaima\CascadeProjects\portfolio-professionnel\docs"

# Template HTML pour chaque page
function Get-HtmlTemplate {
    param(
        [string]$title,
        [string]$subtitle,
        [string]$icon,
        [string]$intro,
        [string[]]$concepts,
        [string[]]$advantages,
        [string]$filename
    )
    
    $conceptsHtml = ""
    foreach ($concept in $concepts) {
        if ($concept -match '^([^:]+):(.+)$') {
            $conceptsHtml += "                    <li><strong>$($matches[1]):</strong>$($matches[2])</li>`n"
        } else {
            $conceptsHtml += "                    <li>$concept</li>`n"
        }
    }
    
    $advantagesHtml = ""
    foreach ($advantage in $advantages) {
        $advantagesHtml += "                    <li>$advantage</li>`n"
    }

    return @"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Documentation - $title</title>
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
            <h1><i class="$icon"></i> $title</h1>
            <p>$subtitle</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="doc-detail">
                <h2>Introduction à $title</h2>
                <p>$intro</p>
                
                <h3>Concepts clés :</h3>
                <ul>
$conceptsHtml                </ul>

                <h3>Avantages :</h3>
                <ul>
$advantagesHtml                </ul>

                <div class="pdf-section">
                    <h3>Documentation complète</h3>
                    <div class="pdf-viewer">
                        <iframe src="../documents/$filename-documentation.pdf" width="100%" height="600px"></iframe>
                    </div>
                    <div class="pdf-download">
                        <a href="../documents/$filename-documentation.pdf" download class="btn btn-primary">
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
}

# Créer PowerShell
$html = Get-HtmlTemplate -title "PowerShell" -subtitle "Automatisation et administration Windows" `
    -icon "fas fa-terminal" -filename "powershell" `
    -intro "PowerShell est un framework d'automatisation de Microsoft, comprenant un shell de ligne de commande et un langage de script associé." `
    -concepts @(
        "Cmdlets : Commandes PowerShell suivant le format Verbe-Nom",
        "Pipeline : Passage d'objets entre commandes",
        "Scripts : Automatisation de tâches complexes",
        "Modules : Packages de fonctionnalités réutilisables",
        "Remoting : Exécution de commandes à distance"
    ) `
    -advantages @(
        "Intégration native avec Windows et Azure",
        "Manipulation d'objets .NET",
        "Automatisation puissante",
        "Gestion à distance simplifiée",
        "Extensibilité via modules"
    )
[System.IO.File]::WriteAllText("$docsPath\powershell.html", $html, [System.Text.Encoding]::UTF8)

# Créer DHCP
$html = Get-HtmlTemplate -title "DHCP" -subtitle "Attribution dynamique d'adresses IP" `
    -icon "fas fa-network-wired" -filename "dhcp" `
    -intro "DHCP (Dynamic Host Configuration Protocol) est un protocole réseau qui permet l'attribution automatique d'adresses IP et d'autres paramètres de configuration réseau." `
    -concepts @(
        "Pool d'adresses : Plage d'IP disponibles",
        "Bail (Lease) : Durée d'attribution d'une IP",
        "Réservation : Attribution d'IP fixe par MAC",
        "Options DHCP : Passerelle, DNS, domaine",
        "Relay DHCP : Relais entre sous-réseaux"
    ) `
    -advantages @(
        "Configuration automatique des clients",
        "Gestion centralisée des IP",
        "Réduction des conflits d'adresses",
        "Mobilité des utilisateurs facilitée",
        "Administration simplifiée"
    )
[System.IO.File]::WriteAllText("$docsPath\dhcp.html", $html, [System.Text.Encoding]::UTF8)

# Créer DNS
$html = Get-HtmlTemplate -title "DNS" -subtitle "Système de noms de domaine" `
    -icon "fas fa-globe" -filename "dns" `
    -intro "DNS (Domain Name System) est un système de résolution de noms qui traduit les noms de domaine en adresses IP et vice-versa." `
    -concepts @(
        "Zone DNS : Espace de noms géré",
        "Enregistrements : A, AAAA, CNAME, MX, PTR",
        "Résolution récursive et itérative",
        "Cache DNS : Optimisation des requêtes",
        "DNS inverse : IP vers nom de domaine"
    ) `
    -advantages @(
        "Navigation simplifiée sur Internet",
        "Redondance et haute disponibilité",
        "Équilibrage de charge",
        "Gestion centralisée des noms",
        "Sécurité avec DNSSEC"
    )
[System.IO.File]::WriteAllText("$docsPath\dns.html", $html, [System.Text.Encoding]::UTF8)

# Créer NAT
$html = Get-HtmlTemplate -title "NAT" -subtitle "Translation d'adresses réseau" `
    -icon "fas fa-exchange-alt" -filename "nat" `
    -intro "NAT (Network Address Translation) est une technique qui permet de modifier les adresses IP dans les en-têtes des paquets IP lors de leur transit." `
    -concepts @(
        "NAT statique : Mapping 1-to-1 permanent",
        "NAT dynamique : Pool d'adresses publiques",
        "PAT/NAT Overload : Partage d'une IP publique",
        "Port forwarding : Redirection de ports",
        "DMZ : Zone démilitarisée"
    ) `
    -advantages @(
        "Conservation des adresses IPv4",
        "Sécurité par masquage du réseau interne",
        "Flexibilité de configuration réseau",
        "Support de multiples services",
        "Migration réseau simplifiée"
    )
[System.IO.File]::WriteAllText("$docsPath\nat.html", $html, [System.Text.Encoding]::UTF8)

# Créer Linux
$html = Get-HtmlTemplate -title "Linux" -subtitle "Système d'exploitation open source" `
    -icon "fab fa-linux" -filename "linux" `
    -intro "Linux est un système d'exploitation open source basé sur Unix, largement utilisé pour les serveurs, l'embarqué et les postes de travail." `
    -concepts @(
        "Distributions : Ubuntu, Debian, RedHat, CentOS",
        "Shell : Bash, ligne de commande",
        "Système de fichiers : ext4, permissions",
        "Gestion des paquets : apt, yum, dnf",
        "Services : systemd, init.d"
    ) `
    -advantages @(
        "Open source et gratuit",
        "Stabilité et sécurité",
        "Personnalisation complète",
        "Performance optimale",
        "Large communauté de support"
    )
[System.IO.File]::WriteAllText("$docsPath\linux.html", $html, [System.Text.Encoding]::UTF8)

# Créer Cisco
$html = Get-HtmlTemplate -title "Cisco" -subtitle "Équipements et technologies réseau" `
    -icon "fas fa-router" -filename "cisco" `
    -intro "Cisco est le leader mondial des équipements réseau. Maîtriser les technologies Cisco est essentiel pour tout administrateur réseau." `
    -concepts @(
        "IOS : Système d'exploitation Cisco",
        "CLI : Interface ligne de commande",
        "VLAN : Réseaux locaux virtuels",
        "Protocoles de routage : OSPF, EIGRP, BGP",
        "Sécurité : ACL, VPN, AAA"
    ) `
    -advantages @(
        "Standard de l'industrie",
        "Fiabilité éprouvée",
        "Support technique excellent",
        "Large gamme de produits",
        "Certifications reconnues (CCNA, CCNP)"
    )
[System.IO.File]::WriteAllText("$docsPath\cisco.html", $html, [System.Text.Encoding]::UTF8)

Write-Host "Pages créées avec succès!"
