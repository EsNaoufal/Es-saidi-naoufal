# Script pour créer toutes les pages de documentation

$docsPath = "C:\Users\Shaima\CascadeProjects\portfolio-professionnel\docs"

# Créer le dossier docs s'il n'existe pas
if (!(Test-Path $docsPath)) {
    New-Item -ItemType Directory -Path $docsPath
}

# Définir les technologies et leurs informations
$technologies = @(
    @{
        file = "powershell.html"
        icon = "fas fa-terminal"
        color = "#012456"
        title = "PowerShell"
        subtitle = "Automatisation et administration Windows"
        intro = "PowerShell est un framework d'automatisation de Microsoft, comprenant un shell de ligne de commande et un langage de script associé."
        concepts = @(
            "Cmdlets : Commandes PowerShell suivant le format Verbe-Nom",
            "Pipeline : Passage d'objets entre commandes",
            "Scripts : Automatisation de tâches complexes",
            "Modules : Packages de fonctionnalités réutilisables",
            "Remoting : Exécution de commandes à distance"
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
        icon = "fas fa-network-wired"
        color = "#00A4EF"
        title = "DHCP"
        subtitle = "Attribution dynamique d'adresses IP"
        intro = "DHCP (Dynamic Host Configuration Protocol) est un protocole réseau qui permet l'attribution automatique d'adresses IP et d'autres paramètres de configuration réseau."
        concepts = @(
            "Pool d'adresses : Plage d'IP disponibles",
            "Bail (Lease) : Durée d'attribution d'une IP",
            "Réservation : Attribution d'IP fixe par MAC",
            "Options DHCP : Passerelle, DNS, domaine",
            "Relay DHCP : Relais entre sous-réseaux"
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
        icon = "fas fa-globe"
        color = "#4CAF50"
        title = "DNS"
        subtitle = "Système de noms de domaine"
        intro = "DNS (Domain Name System) est un système de résolution de noms qui traduit les noms de domaine en adresses IP et vice-versa."
        concepts = @(
            "Zone DNS : Espace de noms géré",
            "Enregistrements : A, AAAA, CNAME, MX, PTR",
            "Résolution récursive et itérative",
            "Cache DNS : Optimisation des requêtes",
            "DNS inverse : IP vers nom de domaine"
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
        file = "nat.html"
        icon = "fas fa-exchange-alt"
        color = "#FF6B35"
        title = "NAT"
        subtitle = "Translation d'adresses réseau"
        intro = "NAT (Network Address Translation) est une technique qui permet de modifier les adresses IP dans les en-têtes des paquets IP lors de leur transit."
        concepts = @(
            "NAT statique : Mapping 1-to-1 permanent",
            "NAT dynamique : Pool d'adresses publiques",
            "PAT/NAT Overload : Partage d'une IP publique",
            "Port forwarding : Redirection de ports",
            "DMZ : Zone démilitarisée"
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
        icon = "fab fa-linux"
        color = "#FCC624"
        title = "Linux"
        subtitle = "Système d'exploitation open source"
        intro = "Linux est un système d'exploitation open source basé sur Unix, largement utilisé pour les serveurs, l'embarqué et les postes de travail."
        concepts = @(
            "Distributions : Ubuntu, Debian, RedHat, CentOS",
            "Shell : Bash, ligne de commande",
            "Système de fichiers : ext4, permissions",
            "Gestion des paquets : apt, yum, dnf",
            "Services : systemd, init.d"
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
        icon = "fas fa-router"
        color = "#1BA0D7"
        title = "Cisco"
        subtitle = "Équipements et technologies réseau"
        intro = "Cisco est le leader mondial des équipements réseau. Maîtriser les technologies Cisco est essentiel pour tout administrateur réseau."
        concepts = @(
            "IOS : Système d'exploitation Cisco",
            "CLI : Interface ligne de commande",
            "VLAN : Réseaux locaux virtuels",
            "Protocoles de routage : OSPF, EIGRP, BGP",
            "Sécurité : ACL, VPN, AAA"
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
        icon = "fas fa-route"
        color = "#2ECC71"
        title = "Routage Statique/Dynamique"
        subtitle = "Acheminement des paquets réseau"
        intro = "Le routage est le processus de sélection du chemin optimal pour acheminer les paquets à travers un réseau."
        concepts = @(
            "Routage statique : Routes configurées manuellement",
            "Routage dynamique : Protocoles adaptatifs",
            "Métrique : Coût du chemin",
            "Table de routage : Base de données des routes",
            "Protocoles : RIP, OSPF, EIGRP, BGP"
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
        icon = "fas fa-network-wired"
        color = "#3498DB"
        title = "Switch"
        subtitle = "Commutation de niveau 2"
        intro = "Un switch est un équipement réseau de niveau 2 qui interconnecte les dispositifs dans un réseau local en utilisant les adresses MAC."
        concepts = @(
            "Table MAC : Apprentissage des adresses",
            "VLAN : Segmentation logique",
            "Spanning Tree : Prévention des boucles",
            "Port Security : Sécurité des ports",
            "Trunking : Transport multi-VLAN"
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
        icon = "fas fa-router"
        color = "#E74C3C"
        title = "Routeur"
        subtitle = "Interconnexion de réseaux"
        intro = "Un routeur est un équipement de niveau 3 qui interconnecte différents réseaux et détermine le meilleur chemin pour les paquets."
        concepts = @(
            "Routage IP : Acheminement niveau 3",
            "NAT/PAT : Translation d'adresses",
            "Firewall : Filtrage de paquets",
            "QoS : Priorisation du trafic",
            "VPN : Tunnels sécurisés"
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
        icon = "fas fa-feather-alt"
        color = "#D22128"
        title = "Apache"
        subtitle = "Serveur web open source"
        intro = "Apache HTTP Server est le serveur web open source le plus populaire, offrant flexibilité et performance pour héberger des sites web."
        concepts = @(
            "Virtual Hosts : Hébergement multi-sites",
            "Modules : Extensions fonctionnelles",
            ".htaccess : Configuration par répertoire",
            "mod_rewrite : Réécriture d'URL",
            "SSL/TLS : Chiffrement HTTPS"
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
        icon = "fas fa-database"
        color = "#4479A1"
        title = "MySQL"
        subtitle = "Système de gestion de base de données"
        intro = "MySQL est un système de gestion de base de données relationnelle open source, largement utilisé pour les applications web."
        concepts = @(
            "Tables et relations : Structure des données",
            "SQL : Langage de requête",
            "Index : Optimisation des performances",
            "Transactions : ACID compliance",
            "Réplication : Haute disponibilité"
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
        icon = "fas fa-ticket-alt"
        color = "#FEC72F"
        title = "GLPI"
        subtitle = "Gestion de parc informatique"
        intro = "GLPI est une solution open source de gestion de parc informatique et de helpdesk, permettant la gestion complète des ressources IT."
        concepts = @(
            "Inventaire : Gestion des assets",
            "Ticketing : Support utilisateur",
            "CMDB : Base de données de configuration",
            "Planning : Gestion des interventions",
            "Reporting : Tableaux de bord"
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
        icon = "fas fa-chart-line"
        color = "#D40000"
        title = "Zabbix"
        subtitle = "Supervision et monitoring"
        intro = "Zabbix est une solution open source de supervision réseau et d'applications, offrant une surveillance en temps réel."
        concepts = @(
            "Agents : Collecte de métriques",
            "Templates : Modèles de supervision",
            "Triggers : Alertes conditionnelles",
            "Graphiques : Visualisation des données",
            "Actions : Réponses automatisées"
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
        icon = "fas fa-fire"
        color = "#FF4500"
        title = "Firewall Stormshield"
        subtitle = "Sécurité réseau avancée"
        intro = "Stormshield est une solution de sécurité réseau française offrant protection firewall, VPN et prévention d'intrusion."
        concepts = @(
            "Filtrage stateful : Inspection des connexions",
            "IPS/IDS : Prévention d'intrusion",
            "VPN IPSec/SSL : Connexions sécurisées",
            "Antivirus : Protection temps réel",
            "QoS : Gestion de bande passante"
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
        icon = "fas fa-sitemap"
        color = "#9B59B6"
        title = "Routage InterVLAN"
        subtitle = "Communication entre VLANs"
        intro = "Le routage inter-VLAN permet la communication entre différents VLANs, essentiels pour la segmentation réseau."
        concepts = @(
            "Router-on-a-stick : Routage via trunk",
            "Switch L3 : Routage intégré",
            "Sous-interfaces : Configuration trunk",
            "SVI : Interface VLAN virtuelle",
            "ACL : Contrôle du trafic inter-VLAN"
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
        icon = "fas fa-key"
        color = "#231F20"
        title = "SSH"
        subtitle = "Accès distant sécurisé"
        intro = "SSH (Secure Shell) est un protocole de communication sécurisé permettant l'accès distant et le transfert de fichiers chiffrés."
        concepts = @(
            "Authentification : Clés publiques/privées",
            "Chiffrement : AES, RSA",
            "Port forwarding : Tunnels SSH",
            "SFTP/SCP : Transfert sécurisé",
            "SSH Agent : Gestion des clés"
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
        icon = "fas fa-layer-group"
        color = "#16A085"
        title = "VLAN"
        subtitle = "Réseaux locaux virtuels"
        intro = "Les VLANs permettent de créer des réseaux logiques séparés sur une infrastructure physique commune."
        concepts = @(
            "VLAN ID : Identification 802.1Q",
            "Trunk : Transport multi-VLAN",
            "Access : Port d'accès VLAN",
            "Native VLAN : VLAN par défaut",
            "VTP : Protocole de gestion VLAN"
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
        icon = "fas fa-project-diagram"
        color = "#00A4EF"
        title = "TP Cisco Packet Tracer"
        subtitle = "Simulation de réseaux"
        intro = "Cisco Packet Tracer est un outil de simulation réseau permettant de concevoir, configurer et dépanner des réseaux virtuels."
        concepts = @(
            "Simulation : Environnement virtuel",
            "Topologies : Conception de réseaux",
            "Configuration : CLI et GUI",
            "Protocoles : Implémentation pratique",
            "Dépannage : Outils d'analyse"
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

# Template HTML pour chaque page
$htmlTemplate = @'
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Documentation - {TITLE}</title>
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
            <h1><i class="{ICON}"></i> {TITLE}</h1>
            <p>{SUBTITLE}</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="doc-detail">
                <h2>Introduction à {TITLE}</h2>
                <p>{INTRO}</p>
                
                <h3>Concepts clés :</h3>
                <ul>
{CONCEPTS}
                </ul>

                <h3>Avantages :</h3>
                <ul>
{ADVANTAGES}
                </ul>

                <div class="pdf-section">
                    <h3>Documentation complète</h3>
                    <div class="pdf-viewer">
                        <iframe src="../documents/{FILENAME}-documentation.pdf" width="100%" height="600px"></iframe>
                    </div>
                    <div class="pdf-download">
                        <a href="../documents/{FILENAME}-documentation.pdf" download class="btn btn-primary">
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
'@

# Créer chaque fichier HTML
foreach ($tech in $technologies) {
    $html = $htmlTemplate
    $html = $html -replace '{TITLE}', $tech.title
    $html = $html -replace '{SUBTITLE}', $tech.subtitle
    $html = $html -replace '{ICON}', $tech.icon
    $html = $html -replace '{INTRO}', $tech.intro
    $html = $html -replace '{FILENAME}', ($tech.file -replace '\.html$', '')
    
    # Formater les concepts
    $conceptsList = ""
    foreach ($concept in $tech.concepts) {
        $parts = $concept -split ':', 2
        if ($parts.Count -eq 2) {
            $conceptsList += "                    <li><strong>$($parts[0]):</strong>$($parts[1])</li>`n"
        } else {
            $conceptsList += "                    <li>$concept</li>`n"
        }
    }
    $html = $html -replace '{CONCEPTS}', $conceptsList.TrimEnd()
    
    # Formater les avantages
    $advantagesList = ""
    foreach ($advantage in $tech.advantages) {
        $advantagesList += "                    <li>$advantage</li>`n"
    }
    $html = $html -replace '{ADVANTAGES}', $advantagesList.TrimEnd()
    
    # Écrire le fichier
    $filePath = Join-Path $docsPath $tech.file
    Set-Content -Path $filePath -Value $html -Encoding UTF8
    Write-Host "Créé: $($tech.file)"
}

Write-Host "`nToutes les pages de documentation ont été créées avec succès!"
