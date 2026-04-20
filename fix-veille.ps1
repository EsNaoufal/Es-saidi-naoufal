$ErrorActionPreference = 'Stop'

$target = Join-Path $PSScriptRoot 'veille.html'

$html = @'
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Portfolio - Veille Technologique</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="veille.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-menu">
                <a href="index.html" class="nav-link">Accueil</a>
                <a href="realisations.html" class="nav-link">Projets</a>
                <a href="documentation.html" class="nav-link">Documentations</a>
                <a href="veille.html" class="nav-link active">Veille Technologique</a>
                <a href="contact.html" class="nav-link">Contact</a>
            </div>
            <div class="nav-toggle" id="nav-toggle">
                <span class="bar"></span>
                <span class="bar"></span>
                <span class="bar"></span>
            </div>
        </div>
    </nav>

    <main class="main-content">
        <section class="Titre">
            <h1 class="Titre_pro">Veille Technologique</h1>
            <hr id="hr1">
        </section>

        <section class="description_veille" id="description_veille">
            <br>
            <h2 class="titres"><strong>Ma veille technologique et mes outils</strong></h2>
            <p>
                Pour effectuer ma veille technologique, j'utilise « Google Alertes », qui me crée des alertes toutes les
                semaines.<br>
                Celui-ci me permet d'être toujours au courant de toutes les actualités que je souhaite.<br>
                J'ai ajouté à celui-ci, différentes sources telles que : ANSSI, Le Monde Informatique, ...
            </p>
            <p>Pour ma veille technologique j'ai choisi <strong>La Cybersécurité</strong></p>
            <br><br>
            <hr id="hr2">
            <h2 id="block"><strong>La cybersécurité c'est quoi ?</strong></h2>
            <p id="chain">
                La cybersécurité est l'ensemble des lois, politiques, stratégies, pratiques, processus, actions et outils
                conçus pour protéger les réseaux, les appareils, les programmes et les données contre les attaques,
                les dommages, les accès non autorisés ou le vol.<br>
                Elle vise à garantir la confidentialité, l'intégrité et la disponibilité des informations dans
                l'environnement numérique.
            </p>
            <br><br>
        </section>

        <section>
            <hr id="hr2">
            <h2 id="block"><strong>Mes articles</strong></h2>
        </section>

        <div>
            <main class="grid">
                <article>
                    <img src="https://images.unsplash.com/photo-1558494942-ef0f2a8b5b5a?w=400&h=220&fit=crop&crop=center&auto=format" alt="Nouvelle vague de ransomware">
                    <div class="text">
                        <h3>Nouvelle vague de ransomware : les entreprises françaises visées</h3>
                        <br>
                        <p>Une augmentation des attaques ransomware a été observée ces dernières semaines. Les experts recommandent la mise à jour immédiate des systèmes et une stratégie de sauvegardes.</p>
                        <br>
                        <hr>
                        <address>
                            2024-12-15 |
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star-half-full checked"></span>
                            <br>
                            Rédaction | Le Monde Informatique
                        </address>
                        <hr>
                        <a href="https://www.lemondeinformatique.fr/actualites/" class="btn btn-primary btn-block" target="_blank" rel="noreferrer">Plus d'informations</a>
                    </div>
                </article>

                <article>
                    <img src="https://images.unsplash.com/photo-1519389950473-1ba2f9925b72?w=400&h=220&fit=crop&crop=center&auto=format" alt="Faille zero-day Windows">
                    <div class="text">
                        <h3>Faille zero-day découverte dans Windows : des milliards d'utilisateurs concernés</h3>
                        <br>
                        <p>Une vulnérabilité critique non corrigée affecte plusieurs versions de Windows. Les chercheurs en sécurité recommandent une vigilance accrue et des mesures de protection temporaires.</p>
                        <br>
                        <hr>
                        <address>
                            2024-12-10 |
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <br>
                            Jean Martin | ZDNet France
                        </address>
                        <hr>
                        <a href="https://www.zdnet.fr/" class="btn btn-primary btn-block" target="_blank" rel="noreferrer">Plus d'informations</a>
                    </div>
                </article>

                <article>
                    <img src="https://images.unsplash.com/photo-1677442136019-21780ecad995?w=400&h=220&fit=crop&crop=center&auto=format" alt="IA et cybersécurité">
                    <div class="text">
                        <h3>Intelligence artificielle et cybersécurité : nouvelle arme ou nouvelle menace ?</h3>
                        <br>
                        <p>L'IA transforme la cybersécurité en permettant de détecter les menaces plus rapidement, mais offre aussi de nouvelles capacités aux attaquants. Le point sur cette double facette.</p>
                        <br>
                        <hr>
                        <address>
                            2024-12-05 |
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star checked"></span>
                            <span class="fa fa-star-half-full checked"></span>
                            <br>
                            Sophie Laurent | CERT-FR
                        </address>
                        <hr>
                        <a href="https://www.cert.ssi.gouv.fr/" class="btn btn-primary btn-block" target="_blank" rel="noreferrer">Plus d'informations</a>
                    </div>
                </article>
            </main>
        </div>
    </main>

    <script src="script.js"></script>
</body>
</html>
'@

# UTF8 sans BOM
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($target, $html, $utf8NoBom)

Write-Output ([System.IO.FileInfo]$target).Length
