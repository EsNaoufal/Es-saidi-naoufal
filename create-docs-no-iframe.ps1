# Script pour créer toutes les pages de documentation sans iframes PDF
$docsPath = "C:\Users\Shaima\CascadeProjects\portfolio-professionnel\docs"

# Créer le dossier docs s'il n'existe pas
if (!(Test-Path $docsPath)) {
    New-Item -ItemType Directory -Path $docsPath
}

# Données pour toutes les pages
$pages = @(
    @{
        file = "docker.html"
        title = "Docker"
        icon = "fab fa-docker"
        subtitle = "Conteneurisation et déploiement d'applications"
        intro = "Docker est une plateforme de conteneurisation qui permet de créer, déployer et exécuter des applications dans des conteneurs."
        concepts = @(
            "<strong>Images :</strong> Modèles en lecture seule pour créer des conteneurs",
            "<strong>Conteneurs :</strong> Instances exécutables d'une image",
            "<strong>Dockerfile :</strong> Fichier de configuration pour construire une image",
            "<strong>Docker Hub :</strong> Registre cloud pour partager des images",
            "<strong>Docker Compose :</strong> Outil pour applications multi-conteneurs"
        )
        advantages = @(
            "Portabilité entre environnements",
            "Isolation des applications",
            "Déploiement rapide",
            "Utilisation efficace des ressources",
            "Scalabilité facilitée"
        )
    },
    @{
        file = "powershell.html"
        title = "PowerShell"
        icon = "fas fa-terminal"
        subtitle = "Automatisation et administration Windows"
        intro = "PowerShell est un framework d'automatisation de Microsoft, comprenant un shell de ligne de commande et un langage de script associé."
        concepts = @(
            "<strong>Cmdlets :</strong> Commandes PowerShell suivant le format Verbe-Nom",
            "<strong>Pipeline :</strong> Passage d'objets entre commandes",
            "<strong>Scripts :</strong> Automatisation de tâches complexes",
            "<strong>Modules :</strong> Packages de fonctionnalités réutilisables",
            "<strong>Remoting :</strong> Exécution de commandes à distance"
        )
        advantages = @(
            "Intégration native avec Windows et Azure",
            "Manipulation d'objets .NET",
            "Automatisation puissante",
            "Gestion à distance simplifiée",
            "Extensibilité via modules"
        )
    },
    @{
        file = "dhcp.html"
        title = "DHCP"
        icon = "fas fa-network-wired"
        subtitle = "Attribution dynamique d'adresses IP"
        intro = "DHCP (Dynamic Host Configuration Protocol) est un protocole réseau qui permet l'attribution automatique d'adresses IP et d'autres paramètres de configuration réseau."
        concepts = @(
            "<strong>Pool d'adresses :</strong> Plage d'IP disponibles",
            "<strong>Bail (Lease) :</strong> Durée d'attribution d'une IP",
            "<strong>Réservation :</strong> Attribution d'IP fixe par MAC",
            "<strong>Options DHCP :</strong> Passerelle, DNS, domaine",
            "<strong>Relay DHCP :</strong> Relais entre sous-réseaux"
        )
        advantages = @(
            "Configuration automatique des clients",
            "Gestion centralisée des IP",
            "Réduction des conflits d'adresses",
            "Mobilité des utilisateurs facilitée",
            "Administration simplifiée"
        )
    },
    @{
        file = "dns.html"
        title = "DNS"
        icon = "fas fa-globe"
        subtitle = "Système de noms de domaine"
        intro = "DNS (Domain Name System) est un système de résolution de noms qui traduit les noms de domaine en adresses IP et vice-versa."
        concepts = @(
            "<strong>Zone DNS :</strong> Espace de noms géré",
            "<strong>Enregistrements :</strong> A, AAAA, CNAME, MX, PTR",
            "<strong>Résolution :</strong> Récursive et itérative",
            "<strong>Cache DNS :</strong> Optimisation des requêtes",
            "<strong>DNS inverse :</strong> IP vers nom de domaine"
        )
        advantages = @(
            "Navigation simplifiée sur Internet",
            "Redondance et haute disponibilité",
            "Équilibrage de charge",
            "Gestion centralisée des noms",
            "Sécurité avec DNSSEC"
        )
    },
    @{
        file = "active-directory.html"
        title = "Active Directory"
        icon = "fas fa-users-cog"
        subtitle = "Service d'annuaire et gestion centralisée Windows"
        intro = "Active Directory (AD) est un service d'annuaire développé par Microsoft pour les domaines Windows."
        concepts = @(
            "<strong>Domaine :</strong> Unité administrative de base",
            "<strong>Contrôleur de domaine :</strong> Serveur hébergeant AD",
            "<strong>Unités d'Organisation (OU) :</strong> Conteneurs pour organiser",
            "<strong>Stratégies de groupe (GPO) :</strong> Politiques centralisées",
            "<strong>Forêt et Arborescence :</strong> Structure hiérarchique"
        )
        advantages = @(
            "Authentification unique (SSO)",
            "Gestion centralisée des droits",
            "Distribution automatique de logiciels",
            "Configuration des postes via GPO",
            "Réplication multi-sites"
        )
    },
    @{
        file = "nat.html"
        title = "NAT"
        icon = "fas fa-exchange-alt"
        subtitle = "Translation d'adresses réseau"
        intro = "NAT (Network Address Translation) est une technique qui permet de modifier les adresses IP dans les en-têtes des paquets IP lors de leur transit."
        concepts = @(
            "<strong>NAT statique :</strong> Mapping 1-to-1 permanent",
            "<strong>NAT dynamique :</strong> Pool d'adresses publiques",
            "<strong>PAT/NAT Overload :</strong> Partage d'une IP publique",
            "<strong>Port forwarding :</strong> Redirection de ports",
            "<strong>DMZ :</strong> Zone démilitarisée"
        )
        advantages = @(
            "Conservation des adresses IPv4",
            "Sécurité par masquage du réseau interne",
            "Flexibilité de configuration réseau",
            "Support de multiples services",
            "Migration réseau simplifiée"
        )
    },
    @{
        file = "linux.html"
        title = "Linux"
        icon = "fab fa-linux"
        subtitle = "Système d'exploitation open source"
        intro = "Linux est un système d'exploitation open source basé sur Unix, largement utilisé pour les serveurs."
        concepts = @(
            "<strong>Distributions :</strong> Ubuntu, Debian, RedHat, CentOS",
            "<strong>Shell :</strong> Bash, ligne de commande",
            "<strong>Système de fichiers :</strong> ext4, permissions",
            "<strong>Gestion des paquets :</strong> apt, yum, dnf",
            "<strong>Services :</strong> systemd, init.d"
        )
        advantages = @(
            "Open source et gratuit",
            "Stabilité et sécurité",
            "Personnalisation complète",
            "Performance optimale",
            "Large communauté de support"
        )
    },
    @{
        file = "cisco.html"
        title = "Cisco"
        icon = "fas fa-router"
        subtitle = "Équipements et technologies réseau"
        intro = "Cisco est le leader mondial des équipements réseau. Maîtriser les technologies Cisco est essentiel pour tout administrateur réseau."
        concepts = @(
            "<strong>IOS :</strong> Système d'exploitation Cisco",
            "<strong>CLI :</strong> Interface ligne de commande",
            "<strong>VLAN :</strong> Réseaux locaux virtuels",
            "<strong>Protocoles de routage :</strong> OSPF, EIGRP, BGP",
            "<strong>Sécurité :</strong> ACL, VPN, AAA"
        )
        advantages = @(
            "Standard de l'industrie",
            "Fiabilité éprouvée",
            "Support technique excellent",
            "Large gamme de produits",
            "Certifications reconnues (CCNA, CCNP)"
        )
    },
    @{
        file = "routage-statique.html"
        title = "Routage Statique/Dynamique"
        icon = "fas fa-route"
        subtitle = "Acheminement des paquets réseau"
        intro = "Le routage est le processus de sélection du chemin optimal pour acheminer les paquets à travers un réseau."
        concepts = @(
            "<strong>Routage statique :</strong> Routes configurées manuellement",
            "<strong>Routage dynamique :</strong> Protocoles adaptatifs",
            "<strong>Métrique :</strong> Coût du chemin",
            "<strong>Table de routage :</strong> Base de données des routes",
            "<strong>Protocoles :</strong> RIP, OSPF, EIGRP, BGP"
        )
        advantages = @(
            "Optimisation du trafic réseau",
            "Redondance et tolérance aux pannes",
            "Adaptation automatique (dynamique)",
            "Équilibrage de charge",
            "Scalabilité du réseau"
        )
    },
    @{
        file = "switch.html"
        title = "Switch"
        icon = "fas fa-network-wired"
        subtitle = "Commutation de niveau 2"
        intro = "Un switch est un équipement réseau de niveau 2 qui interconnecte les dispositifs dans un réseau local en utilisant les adresses MAC."
        concepts = @(
            "<strong>Table MAC :</strong> Apprentissage des adresses",
            "<strong>VLAN :</strong> Segmentation logique",
            "<strong>Spanning Tree :</strong> Prévention des boucles",
            "<strong>Port Security :</strong> Sécurité des ports",
            "<strong>Trunking :</strong> Transport multi-VLAN"
        )
        advantages = @(
            "Performance élevée",
            "Segmentation du trafic",
            "Sécurité améliorée",
            "QoS (Quality of Service)",
            "Administration centralisée"
        )
    },
    @{
        file = "routeur.html"
        title = "Routeur"
        icon = "fas fa-router"
        subtitle = "Interconnexion de réseaux"
        intro = "Un routeur est un équipement de niveau 3 qui interconnecte différents réseaux et détermine le meilleur chemin pour les paquets."
        concepts = @(
            "<strong>Routage IP :</strong> Acheminement niveau 3",
            "<strong>NAT/PAT :</strong> Translation d'adresses",
            "<strong>Firewall :</strong> Filtrage de paquets",
            "<strong>QoS :</strong> Priorisation du trafic",
            "<strong>VPN :</strong> Tunnels sécurisés"
        )
        advantages = @(
            "Interconnexion de réseaux hétérogènes",
            "Sécurité périmétrique",
            "Gestion du trafic WAN",
            "Support de multiples protocoles",
            "Haute disponibilité"
        )
    },
    @{
        file = "apache.html"
        title = "Apache"
        icon = "fas fa-feather-alt"
        subtitle = "Serveur web open source"
        intro = "Apache HTTP Server est le serveur web open source le plus populaire, offrant flexibilité et performance pour héberger des sites web."
        concepts = @(
            "<strong>Virtual Hosts :</strong> Hébergement multi-sites",
            "<strong>Modules :</strong> Extensions fonctionnelles",
            "<strong>.htaccess :</strong> Configuration par répertoire",
            "<strong>mod_rewrite :</strong> Réécriture d'URL",
            "<strong>SSL/TLS :</strong> Chiffrement HTTPS"
        )
        advantages = @(
            "Open source et gratuit",
            "Multi-plateforme",
            "Hautement configurable",
            "Large communauté",
            "Documentation extensive"
        )
    },
    @{
        file = "mysql.html"
        title = "MySQL"
        icon = "fas fa-database"
        subtitle = "Système de gestion de base de données"
        intro = "MySQL est un système de gestion de base de données relationnelle open source, largement utilisé pour les applications web."
        concepts = @(
            "<strong>Tables et relations :</strong> Structure des données",
            "<strong>SQL :</strong> Langage de requête",
            "<strong>Index :</strong> Optimisation des performances",
            "<strong>Transactions :</strong> ACID compliance",
            "<strong>Réplication :</strong> Haute disponibilité"
        )
        advantages = @(
            "Performance élevée",
            "Fiabilité éprouvée",
            "Scalabilité horizontale",
            "Support des transactions",
            "Large écosystème d'outils"
        )
    },
    @{
        file = "glpi.html"
        title = "GLPI"
        icon = "fas fa-ticket-alt"
        subtitle = "Gestion de parc informatique"
        intro = "GLPI est une solution open source de gestion de parc informatique et de helpdesk."
        concepts = @(
            "<strong>Inventaire :</strong> Gestion des assets",
            "<strong>Ticketing :</strong> Support utilisateur",
            "<strong>CMDB :</strong> Base de données de configuration",
            "<strong>Planning :</strong> Gestion des interventions",
            "<strong>Reporting :</strong> Tableaux de bord"
        )
        advantages = @(
            "Solution complète ITSM",
            "Open source et extensible",
            "Interface web intuitive",
            "Multi-entités",
            "Intégration avec OCS Inventory"
        )
    },
    @{
        file = "zabbix.html"
        title = "Zabbix"
        icon = "fas fa-chart-line"
        subtitle = "Supervision et monitoring"
        intro = "Zabbix est une solution open source de supervision réseau et d'applications."
        concepts = @(
            "<strong>Agents :</strong> Collecte de métriques",
            "<strong>Templates :</strong> Modèles de supervision",
            "<strong>Triggers :</strong> Alertes conditionnelles",
            "<strong>Graphiques :</strong> Visualisation des données",
            "<strong>Actions :</strong> Réponses automatisées"
        )
        advantages = @(
            "Supervision complète",
            "Scalabilité importante",
            "Alerting flexible",
            "API REST complète",
            "Dashboards personnalisables"
        )
    },
    @{
        file = "stormshield.html"
        title = "Firewall Stormshield"
        icon = "fas fa-fire"
        subtitle = "Sécurité réseau avancée"
        intro = "Stormshield est une solution de sécurité réseau française offrant protection firewall, VPN et prévention d'intrusion."
        concepts = @(
            "<strong>Filtrage stateful :</strong> Inspection des connexions",
            "<strong>IPS/IDS :</strong> Prévention d'intrusion",
            "<strong>VPN IPSec/SSL :</strong> Connexions sécurisées",
            "<strong>Antivirus :</strong> Protection temps réel",
            "<strong>QoS :</strong> Gestion de bande passante"
        )
        advantages = @(
            "Certification ANSSI",
            "Solution souveraine française",
            "Interface intuitive",
            "Haute performance",
            "Support local réactif"
        )
    },
    @{
        file = "intervlan.html"
        title = "Routage InterVLAN"
        icon = "fas fa-sitemap"
        subtitle = "Communication entre VLANs"
        intro = "Le routage inter-VLAN permet la communication entre différents VLANs."
        concepts = @(
            "<strong>Router-on-a-stick :</strong> Routage via trunk",
            "<strong>Switch L3 :</strong> Routage intégré",
            "<strong>Sous-interfaces :</strong> Configuration trunk",
            "<strong>SVI :</strong> Interface VLAN virtuelle",
            "<strong>ACL :</strong> Contrôle du trafic inter-VLAN"
        )
        advantages = @(
            "Segmentation sécurisée",
            "Performance optimisée",
            "Gestion du trafic granulaire",
            "Isolation des broadcast",
            "Flexibilité de configuration"
        )
    },
    @{
        file = "ssh.html"
        title = "SSH"
        icon = "fas fa-key"
        subtitle = "Accès distant sécurisé"
        intro = "SSH (Secure Shell) est un protocole de communication sécurisé permettant l'accès distant."
        concepts = @(
            "<strong>Authentification :</strong> Clés publiques/privées",
            "<strong>Chiffrement :</strong> AES, RSA",
            "<strong>Port forwarding :</strong> Tunnels SSH",
            "<strong>SFTP/SCP :</strong> Transfert sécurisé",
            "<strong>SSH Agent :</strong> Gestion des clés"
        )
        advantages = @(
            "Communication chiffrée",
            "Authentification forte",
            "Tunneling sécurisé",
            "Multi-plateforme",
            "Standard de l'industrie"
        )
    },
    @{
        file = "vlan.html"
        title = "VLAN"
        icon = "fas fa-layer-group"
        subtitle = "Réseaux locaux virtuels"
        intro = "Les VLANs permettent de créer des réseaux logiques séparés sur une infrastructure physique commune."
        concepts = @(
            "<strong>VLAN ID :</strong> Identification 802.1Q",
            "<strong>Trunk :</strong> Transport multi-VLAN",
            "<strong>Access :</strong> Port d'accès VLAN",
            "<strong>Native VLAN :</strong> VLAN par défaut",
            "<strong>VTP :</strong> Protocole de gestion VLAN"
        )
        advantages = @(
            "Segmentation logique",
            "Sécurité améliorée",
            "Réduction du broadcast",
            "Flexibilité de configuration",
            "Optimisation des ressources"
        )
    },
    @{
        file = "packet-tracer.html"
        title = "TP Cisco Packet Tracer"
        icon = "fas fa-project-diagram"
        subtitle = "Simulation de réseaux"
        intro = "Cisco Packet Tracer est un outil de simulation réseau permettant de concevoir et configurer des réseaux virtuels."
        concepts = @(
            "<strong>Simulation :</strong> Environnement virtuel",
            "<strong>Topologies :</strong> Conception de réseaux",
            "<strong>Configuration :</strong> CLI et GUI",
            "<strong>Protocoles :</strong> Implémentation pratique",
            "<strong>Dépannage :</strong> Outils d'analyse"
        )
        advantages = @(
            "Apprentissage sans matériel",
            "Environnement sécurisé",
            "Scénarios complexes",
            "Validation CCNA",
            "Gratuit pour étudiants"
        )
    }
)

# Template HTML
function Create-HTML {
    param($page)
    
    $conceptsHtml = ""
    foreach ($concept in $page.concepts) {
        $conceptsHtml += "                    <li>$concept</li>`n"
    }
    
    $advantagesHtml = ""
    foreach ($advantage in $page.advantages) {
        $advantagesHtml += "                    <li>$advantage</li>`n"
    }
    
    return @"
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
                <h2>Introduction à $($page.title)</h2>
                <p>$($page.intro)</p>
                
                <h3>Concepts clés :</h3>
                <ul>
$conceptsHtml                </ul>

                <h3>Avantages :</h3>
                <ul>
$advantagesHtml                </ul>

                <div class="pdf-section">
                    <h3>Documentation complète</h3>
                    <div class="pdf-download">
                        <p>La documentation PDF sera bientôt disponible.</p>
                        <button class="btn btn-primary" disabled>
                            <i class="fas fa-download"></i> Télécharger la documentation PDF (Bientôt disponible)
                        </button>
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

# Créer toutes les pages
foreach ($page in $pages) {
    $html = Create-HTML -page $page
    $filePath = Join-Path $docsPath $page.file
    [System.IO.File]::WriteAllText($filePath, $html, [System.Text.Encoding]::UTF8)
    Write-Host "Créé: $($page.file)" -ForegroundColor Green
}

Write-Host "`nToutes les pages ont été créées avec succès!" -ForegroundColor Green
