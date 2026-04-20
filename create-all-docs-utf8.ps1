# Script pour créer toutes les pages de documentation avec le bon encodage UTF-8
$docsPath = "C:\Users\Shaima\CascadeProjects\portfolio-professionnel\docs"

# Créer le dossier docs s'il n'existe pas
if (!(Test-Path $docsPath)) {
    New-Item -ItemType Directory -Path $docsPath
}

# Fonction pour créer le template HTML
function Create-DocPage {
    param(
        [string]$filename,
        [string]$title,
        [string]$subtitle,
        [string]$icon,
        [string]$intro,
        [string[]]$concepts,
        [string[]]$advantages
    )
    
    $conceptsHtml = ""
    foreach ($concept in $concepts) {
        $conceptsHtml += "                    <li>$concept</li>`n"
    }
    
    $advantagesHtml = ""
    foreach ($advantage in $advantages) {
        $advantagesHtml += "                    <li>$advantage</li>`n"
    }
    
    $pdfname = $filename -replace '\.html$', ''
    
    $html = @"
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
                        <iframe src="../documents/$pdfname-documentation.pdf" width="100%" height="600px"></iframe>
                    </div>
                    <div class="pdf-download">
                        <a href="../documents/$pdfname-documentation.pdf" download class="btn btn-primary">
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
    
    $filePath = Join-Path $docsPath $filename
    [System.IO.File]::WriteAllText($filePath, $html, [System.Text.Encoding]::UTF8)
    Write-Host "Créé: $filename" -ForegroundColor Green
}

# Créer toutes les pages
Create-DocPage -filename "docker.html" -title "Docker" -subtitle "Conteneurisation et déploiement d'applications" -icon "fab fa-docker" `
    -intro "Docker est une plateforme de conteneurisation qui permet de créer, déployer et exécuter des applications dans des conteneurs." `
    -concepts @(
        "<strong>Images :</strong> Modèles en lecture seule pour créer des conteneurs",
        "<strong>Conteneurs :</strong> Instances exécutables d'une image",
        "<strong>Dockerfile :</strong> Fichier de configuration pour construire une image",
        "<strong>Docker Hub :</strong> Registre cloud pour partager des images",
        "<strong>Docker Compose :</strong> Outil pour applications multi-conteneurs"
    ) `
    -advantages @(
        "Portabilité entre environnements",
        "Isolation des applications",
        "Déploiement rapide",
        "Utilisation efficace des ressources",
        "Scalabilité facilitée"
    )

Create-DocPage -filename "powershell.html" -title "PowerShell" -subtitle "Automatisation et administration Windows" -icon "fas fa-terminal" `
    -intro "PowerShell est un framework d'automatisation de Microsoft, comprenant un shell de ligne de commande et un langage de script associé." `
    -concepts @(
        "<strong>Cmdlets :</strong> Commandes PowerShell suivant le format Verbe-Nom",
        "<strong>Pipeline :</strong> Passage d'objets entre commandes",
        "<strong>Scripts :</strong> Automatisation de tâches complexes",
        "<strong>Modules :</strong> Packages de fonctionnalités réutilisables",
        "<strong>Remoting :</strong> Exécution de commandes à distance"
    ) `
    -advantages @(
        "Intégration native avec Windows et Azure",
        "Manipulation d'objets .NET",
        "Automatisation puissante",
        "Gestion à distance simplifiée",
        "Extensibilité via modules"
    )

Create-DocPage -filename "dhcp.html" -title "DHCP" -subtitle "Attribution dynamique d'adresses IP" -icon "fas fa-network-wired" `
    -intro "DHCP (Dynamic Host Configuration Protocol) est un protocole réseau qui permet l'attribution automatique d'adresses IP et d'autres paramètres de configuration réseau." `
    -concepts @(
        "<strong>Pool d'adresses :</strong> Plage d'IP disponibles",
        "<strong>Bail (Lease) :</strong> Durée d'attribution d'une IP",
        "<strong>Réservation :</strong> Attribution d'IP fixe par MAC",
        "<strong>Options DHCP :</strong> Passerelle, DNS, domaine",
        "<strong>Relay DHCP :</strong> Relais entre sous-réseaux"
    ) `
    -advantages @(
        "Configuration automatique des clients",
        "Gestion centralisée des IP",
        "Réduction des conflits d'adresses",
        "Mobilité des utilisateurs facilitée",
        "Administration simplifiée"
    )

Create-DocPage -filename "dns.html" -title "DNS" -subtitle "Système de noms de domaine" -icon "fas fa-globe" `
    -intro "DNS (Domain Name System) est un système de résolution de noms qui traduit les noms de domaine en adresses IP et vice-versa." `
    -concepts @(
        "<strong>Zone DNS :</strong> Espace de noms géré",
        "<strong>Enregistrements :</strong> A, AAAA, CNAME, MX, PTR",
        "<strong>Résolution :</strong> Récursive et itérative",
        "<strong>Cache DNS :</strong> Optimisation des requêtes",
        "<strong>DNS inverse :</strong> IP vers nom de domaine"
    ) `
    -advantages @(
        "Navigation simplifiée sur Internet",
        "Redondance et haute disponibilité",
        "Équilibrage de charge",
        "Gestion centralisée des noms",
        "Sécurité avec DNSSEC"
    )

Create-DocPage -filename "active-directory.html" -title "Active Directory" -subtitle "Service d'annuaire et gestion centralisée Windows" -icon "fas fa-users-cog" `
    -intro "Active Directory (AD) est un service d'annuaire développé par Microsoft pour les domaines Windows. Il permet de centraliser la gestion des utilisateurs, des ordinateurs et des ressources réseau." `
    -concepts @(
        "<strong>Domaine :</strong> Unité administrative de base",
        "<strong>Contrôleur de domaine :</strong> Serveur hébergeant AD",
        "<strong>Unités d'Organisation (OU) :</strong> Conteneurs pour organiser",
        "<strong>Stratégies de groupe (GPO) :</strong> Politiques centralisées",
        "<strong>Forêt et Arborescence :</strong> Structure hiérarchique"
    ) `
    -advantages @(
        "Authentification unique (SSO)",
        "Gestion centralisée des droits",
        "Distribution automatique de logiciels",
        "Configuration des postes via GPO",
        "Réplication multi-sites"
    )

Create-DocPage -filename "nat.html" -title "NAT" -subtitle "Translation d'adresses réseau" -icon "fas fa-exchange-alt" `
    -intro "NAT (Network Address Translation) est une technique qui permet de modifier les adresses IP dans les en-têtes des paquets IP lors de leur transit." `
    -concepts @(
        "<strong>NAT statique :</strong> Mapping 1-to-1 permanent",
        "<strong>NAT dynamique :</strong> Pool d'adresses publiques",
        "<strong>PAT/NAT Overload :</strong> Partage d'une IP publique",
        "<strong>Port forwarding :</strong> Redirection de ports",
        "<strong>DMZ :</strong> Zone démilitarisée"
    ) `
    -advantages @(
        "Conservation des adresses IPv4",
        "Sécurité par masquage du réseau interne",
        "Flexibilité de configuration réseau",
        "Support de multiples services",
        "Migration réseau simplifiée"
    )

Create-DocPage -filename "linux.html" -title "Linux" -subtitle "Système d'exploitation open source" -icon "fab fa-linux" `
    -intro "Linux est un système d'exploitation open source basé sur Unix, largement utilisé pour les serveurs, l'embarqué et les postes de travail." `
    -concepts @(
        "<strong>Distributions :</strong> Ubuntu, Debian, RedHat, CentOS",
        "<strong>Shell :</strong> Bash, ligne de commande",
        "<strong>Système de fichiers :</strong> ext4, permissions",
        "<strong>Gestion des paquets :</strong> apt, yum, dnf",
        "<strong>Services :</strong> systemd, init.d"
    ) `
    -advantages @(
        "Open source et gratuit",
        "Stabilité et sécurité",
        "Personnalisation complète",
        "Performance optimale",
        "Large communauté de support"
    )

Create-DocPage -filename "cisco.html" -title "Cisco" -subtitle "Équipements et technologies réseau" -icon "fas fa-router" `
    -intro "Cisco est le leader mondial des équipements réseau. Maîtriser les technologies Cisco est essentiel pour tout administrateur réseau." `
    -concepts @(
        "<strong>IOS :</strong> Système d'exploitation Cisco",
        "<strong>CLI :</strong> Interface ligne de commande",
        "<strong>VLAN :</strong> Réseaux locaux virtuels",
        "<strong>Protocoles de routage :</strong> OSPF, EIGRP, BGP",
        "<strong>Sécurité :</strong> ACL, VPN, AAA"
    ) `
    -advantages @(
        "Standard de l'industrie",
        "Fiabilité éprouvée",
        "Support technique excellent",
        "Large gamme de produits",
        "Certifications reconnues (CCNA, CCNP)"
    )

Create-DocPage -filename "routage-statique.html" -title "Routage Statique/Dynamique" -subtitle "Acheminement des paquets réseau" -icon "fas fa-route" `
    -intro "Le routage est le processus de sélection du chemin optimal pour acheminer les paquets à travers un réseau." `
    -concepts @(
        "<strong>Routage statique :</strong> Routes configurées manuellement",
        "<strong>Routage dynamique :</strong> Protocoles adaptatifs",
        "<strong>Métrique :</strong> Coût du chemin",
        "<strong>Table de routage :</strong> Base de données des routes",
        "<strong>Protocoles :</strong> RIP, OSPF, EIGRP, BGP"
    ) `
    -advantages @(
        "Optimisation du trafic réseau",
        "Redondance et tolérance aux pannes",
        "Adaptation automatique (dynamique)",
        "Équilibrage de charge",
        "Scalabilité du réseau"
    )

Create-DocPage -filename "switch.html" -title "Switch" -subtitle "Commutation de niveau 2" -icon "fas fa-network-wired" `
    -intro "Un switch est un équipement réseau de niveau 2 qui interconnecte les dispositifs dans un réseau local en utilisant les adresses MAC." `
    -concepts @(
        "<strong>Table MAC :</strong> Apprentissage des adresses",
        "<strong>VLAN :</strong> Segmentation logique",
        "<strong>Spanning Tree :</strong> Prévention des boucles",
        "<strong>Port Security :</strong> Sécurité des ports",
        "<strong>Trunking :</strong> Transport multi-VLAN"
    ) `
    -advantages @(
        "Performance élevée",
        "Segmentation du trafic",
        "Sécurité améliorée",
        "QoS (Quality of Service)",
        "Administration centralisée"
    )

Create-DocPage -filename "routeur.html" -title "Routeur" -subtitle "Interconnexion de réseaux" -icon "fas fa-router" `
    -intro "Un routeur est un équipement de niveau 3 qui interconnecte différents réseaux et détermine le meilleur chemin pour les paquets." `
    -concepts @(
        "<strong>Routage IP :</strong> Acheminement niveau 3",
        "<strong>NAT/PAT :</strong> Translation d'adresses",
        "<strong>Firewall :</strong> Filtrage de paquets",
        "<strong>QoS :</strong> Priorisation du trafic",
        "<strong>VPN :</strong> Tunnels sécurisés"
    ) `
    -advantages @(
        "Interconnexion de réseaux hétérogènes",
        "Sécurité périmétrique",
        "Gestion du trafic WAN",
        "Support de multiples protocoles",
        "Haute disponibilité"
    )

Create-DocPage -filename "apache.html" -title "Apache" -subtitle "Serveur web open source" -icon "fas fa-feather-alt" `
    -intro "Apache HTTP Server est le serveur web open source le plus populaire, offrant flexibilité et performance pour héberger des sites web." `
    -concepts @(
        "<strong>Virtual Hosts :</strong> Hébergement multi-sites",
        "<strong>Modules :</strong> Extensions fonctionnelles",
        "<strong>.htaccess :</strong> Configuration par répertoire",
        "<strong>mod_rewrite :</strong> Réécriture d'URL",
        "<strong>SSL/TLS :</strong> Chiffrement HTTPS"
    ) `
    -advantages @(
        "Open source et gratuit",
        "Multi-plateforme",
        "Hautement configurable",
        "Large communauté",
        "Documentation extensive"
    )

Create-DocPage -filename "mysql.html" -title "MySQL" -subtitle "Système de gestion de base de données" -icon "fas fa-database" `
    -intro "MySQL est un système de gestion de base de données relationnelle open source, largement utilisé pour les applications web." `
    -concepts @(
        "<strong>Tables et relations :</strong> Structure des données",
        "<strong>SQL :</strong> Langage de requête",
        "<strong>Index :</strong> Optimisation des performances",
        "<strong>Transactions :</strong> ACID compliance",
        "<strong>Réplication :</strong> Haute disponibilité"
    ) `
    -advantages @(
        "Performance élevée",
        "Fiabilité éprouvée",
        "Scalabilité horizontale",
        "Support des transactions",
        "Large écosystème d'outils"
    )

Create-DocPage -filename "glpi.html" -title "GLPI" -subtitle "Gestion de parc informatique" -icon "fas fa-ticket-alt" `
    -intro "GLPI est une solution open source de gestion de parc informatique et de helpdesk, permettant la gestion complète des ressources IT." `
    -concepts @(
        "<strong>Inventaire :</strong> Gestion des assets",
        "<strong>Ticketing :</strong> Support utilisateur",
        "<strong>CMDB :</strong> Base de données de configuration",
        "<strong>Planning :</strong> Gestion des interventions",
        "<strong>Reporting :</strong> Tableaux de bord"
    ) `
    -advantages @(
        "Solution complète ITSM",
        "Open source et extensible",
        "Interface web intuitive",
        "Multi-entités",
        "Intégration avec OCS Inventory"
    )

Create-DocPage -filename "zabbix.html" -title "Zabbix" -subtitle "Supervision et monitoring" -icon "fas fa-chart-line" `
    -intro "Zabbix est une solution open source de supervision réseau et d'applications, offrant une surveillance en temps réel." `
    -concepts @(
        "<strong>Agents :</strong> Collecte de métriques",
        "<strong>Templates :</strong> Modèles de supervision",
        "<strong>Triggers :</strong> Alertes conditionnelles",
        "<strong>Graphiques :</strong> Visualisation des données",
        "<strong>Actions :</strong> Réponses automatisées"
    ) `
    -advantages @(
        "Supervision complète",
        "Scalabilité importante",
        "Alerting flexible",
        "API REST complète",
        "Dashboards personnalisables"
    )

Create-DocPage -filename "stormshield.html" -title "Firewall Stormshield" -subtitle "Sécurité réseau avancée" -icon "fas fa-fire" `
    -intro "Stormshield est une solution de sécurité réseau française offrant protection firewall, VPN et prévention d'intrusion." `
    -concepts @(
        "<strong>Filtrage stateful :</strong> Inspection des connexions",
        "<strong>IPS/IDS :</strong> Prévention d'intrusion",
        "<strong>VPN IPSec/SSL :</strong> Connexions sécurisées",
        "<strong>Antivirus :</strong> Protection temps réel",
        "<strong>QoS :</strong> Gestion de bande passante"
    ) `
    -advantages @(
        "Certification ANSSI",
        "Solution souveraine française",
        "Interface intuitive",
        "Haute performance",
        "Support local réactif"
    )

Create-DocPage -filename "intervlan.html" -title "Routage InterVLAN" -subtitle "Communication entre VLANs" -icon "fas fa-sitemap" `
    -intro "Le routage inter-VLAN permet la communication entre différents VLANs, essentiels pour la segmentation réseau." `
    -concepts @(
        "<strong>Router-on-a-stick :</strong> Routage via trunk",
        "<strong>Switch L3 :</strong> Routage intégré",
        "<strong>Sous-interfaces :</strong> Configuration trunk",
        "<strong>SVI :</strong> Interface VLAN virtuelle",
        "<strong>ACL :</strong> Contrôle du trafic inter-VLAN"
    ) `
    -advantages @(
        "Segmentation sécurisée",
        "Performance optimisée",
        "Gestion du trafic granulaire",
        "Isolation des broadcast",
        "Flexibilité de configuration"
    )

Create-DocPage -filename "ssh.html" -title "SSH" -subtitle "Accès distant sécurisé" -icon "fas fa-key" `
    -intro "SSH (Secure Shell) est un protocole de communication sécurisé permettant l'accès distant et le transfert de fichiers chiffrés." `
    -concepts @(
        "<strong>Authentification :</strong> Clés publiques/privées",
        "<strong>Chiffrement :</strong> AES, RSA",
        "<strong>Port forwarding :</strong> Tunnels SSH",
        "<strong>SFTP/SCP :</strong> Transfert sécurisé",
        "<strong>SSH Agent :</strong> Gestion des clés"
    ) `
    -advantages @(
        "Communication chiffrée",
        "Authentification forte",
        "Tunneling sécurisé",
        "Multi-plateforme",
        "Standard de l'industrie"
    )

Create-DocPage -filename "vlan.html" -title "VLAN" -subtitle "Réseaux locaux virtuels" -icon "fas fa-layer-group" `
    -intro "Les VLANs permettent de créer des réseaux logiques séparés sur une infrastructure physique commune." `
    -concepts @(
        "<strong>VLAN ID :</strong> Identification 802.1Q",
        "<strong>Trunk :</strong> Transport multi-VLAN",
        "<strong>Access :</strong> Port d'accès VLAN",
        "<strong>Native VLAN :</strong> VLAN par défaut",
        "<strong>VTP :</strong> Protocole de gestion VLAN"
    ) `
    -advantages @(
        "Segmentation logique",
        "Sécurité améliorée",
        "Réduction du broadcast",
        "Flexibilité de configuration",
        "Optimisation des ressources"
    )

Create-DocPage -filename "packet-tracer.html" -title "TP Cisco Packet Tracer" -subtitle "Simulation de réseaux" -icon "fas fa-project-diagram" `
    -intro "Cisco Packet Tracer est un outil de simulation réseau permettant de concevoir, configurer et dépanner des réseaux virtuels." `
    -concepts @(
        "<strong>Simulation :</strong> Environnement virtuel",
        "<strong>Topologies :</strong> Conception de réseaux",
        "<strong>Configuration :</strong> CLI et GUI",
        "<strong>Protocoles :</strong> Implémentation pratique",
        "<strong>Dépannage :</strong> Outils d'analyse"
    ) `
    -advantages @(
        "Apprentissage sans matériel",
        "Environnement sécurisé",
        "Scénarios complexes",
        "Validation CCNA",
        "Gratuit pour étudiants"
    )

Write-Host "`nToutes les pages ont été créées avec succès en UTF-8!" -ForegroundColor Green
