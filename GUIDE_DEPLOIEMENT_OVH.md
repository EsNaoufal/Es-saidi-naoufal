# Guide de déploiement du site sur OVH

## Étape 1 : Créer un compte OVH

1. Allez sur [ovh.com](https://www.ovh.com)
2. Créez un compte ou connectez-vous
3. Choisissez une offre d'hébergement web

## Étape 2 : Choisir l'hébergement OVH

### Options recommandées :
- **OVH Web Hosting** (pour débutants)
- **OVH Cloud Web** (plus performant)
- **OVH VPS** (si vous voulez plus de contrôle)

### Caractéristiques nécessaires :
- Support PHP/HTML/CSS/JavaScript
- Accès FTP/SFTP
- Base de données MySQL (optionnel)
- Domaine personnalisé

## Étape 3 : Préparer les fichiers pour OVH

### 1. Organiser les fichiers
```
portfolio-ovh/
├── index.html
├── projets.html
├── documentation.html
├── veille.html
├── contact.html
├── styles.css
├── script.js
├── docs/
│   ├── docker.html
│   ├── powershell.html
│   ├── dhcp.html
│   ├── dns.html
│   └── ... (toutes les pages de documentation)
└── images/
    └── (vos images)
```

### 2. Modifier les chemins relatifs
Dans vos fichiers HTML, assurez-vous que les chemins sont corrects :
- `styles.css` (pas de `../`)
- `docs/` (pas de `../docs/`)
- `images/` (pas de `../images/`)

### 3. Créer une version pour OVH
```powershell
# Créer un dossier pour OVH
New-Item -ItemType Directory -Path "portfolio-ovh"

# Copier les fichiers principaux
Copy-Item "*.html" "portfolio-ovh\"
Copy-Item "*.css" "portfolio-ovh\"
Copy-Item "*.js" "portfolio-ovh\"

# Copier les dossiers
Copy-Item "docs" "portfolio-ovh\" -Recurse
Copy-Item "images" "portfolio-ovh\" -Recurse
```

## Étape 4 : Configurer le domaine sur OVH

1. **Acheter un domaine** (si nécessaire)
2. **Configurer le DNS** :
   - Allez dans votre manager OVH
   - Section "Domaines"
   - Cliquez sur votre domaine
   - Configurez les enregistrements DNS

## Étape 5 : Uploader les fichiers

### Méthode 1 : FTP/SFTP (Recommandé)
1. Utilisez un client FTP comme FileZilla
2. Informations de connexion OVH :
   - Hôte : ftp.votredomaine.com
   - Utilisateur : votre identifiant OVH
   - Mot de passe : votre mot de passe OVH
3. Uploadez le contenu du dossier `portfolio-ovh`

### Méthode 2 : Manager OVH
1. Connectez-vous au manager OVH
2. Allez dans "Hébergement Web"
3. Cliquez sur "Gestion des fichiers"
4. Uploadez vos fichiers

## Étape 6 : Configurer le site

### 1. Page d'accueil
- Assurez-vous que `index.html` est bien la racine
- Testez l'accès à `http://votredomaine.com`

### 2. Pages de documentation
- Vérifiez que les liens vers `docs/` fonctionnent
- Testez quelques pages de documentation

### 3. Formulaire de contact
- Configurez un script PHP pour traiter le formulaire
- Ou utilisez un service externe comme Formspree

## Étape 7 : Optimisations supplémentaires

### 1. HTTPS (SSL)
- Activez le certificat SSL gratuit Let's Encrypt
- Redirigez HTTP vers HTTPS

### 2. Performance
- Compressez les images
- Activez la mise en cache
- Utilisez un CDN si nécessaire

### 3. SEO
- Ajoutez un fichier `robots.txt`
- Créez un `sitemap.xml`
- Configurez Google Analytics

## Étape 8 : Tests

1. **Testez toutes les pages**
2. **Vérifiez les liens**
3. **Testez sur mobile**
4. **Validez le HTML/CSS**
5. **Testez les performances**

## Scripts utiles

### Script de préparation pour OVH
```powershell
# prepare-ovh.ps1
$ovhFolder = "portfolio-ovh"
New-Item -ItemType Directory -Path $ovhFolder -Force

# Copier les fichiers avec les bons chemins
Get-ChildItem "*.html" | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    # Remplacer ../ par vide pour les chemins
    $content = $content -replace '\.\./', ''
    $content | Out-File "$ovhFolder\$($_.Name)" -Encoding UTF8
}

Copy-Item "styles.css" "$ovhFolder\"
Copy-Item "script.js" "$ovhFolder\"
Copy-Item "docs" "$ovhFolder\" -Recurse
Copy-Item "images" "$ovhFolder\" -Recurse

Write-Host "Site prêt pour OVH dans le dossier $ovhFolder"
```

## Coûts estimés OVH

- **Domaine** : ~10€/an
- **Hébergement Web** : 3-15€/mois
- **VPS** : 5-25€/mois

## Support OVH

- **Documentation** : docs.ovh.com
- **Support client** : 24/7 par téléphone/ticket
- **Communauté** : community.ovh.com

## Alternatives à OVH

Si OVH ne vous convient pas :
- **Infomaniak** (suisse)
- **PlanetHoster** (france)
- **Hostinger** (international)
- **GitHub Pages** (gratuit pour sites statiques)

## Conclusion

Votre site portfolio est maintenant prêt pour être déployé sur OVH ! Suivez ces étapes attentivement et n'hésitez pas à contacter le support OVH si vous rencontrez des problèmes.

---

**Note importante** : Avant de déployer en production, testez toujours dans un environnement de staging pour vous assurer que tout fonctionne correctement.
