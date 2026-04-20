# Portfolio Professionnel

Un portfolio professionnel complet inspiré du portfolio de Loïc Le Doher, créé avec HTML, CSS et JavaScript, containerisé avec Docker.

## 🚀 Fonctionnalités

- **Design professionnel** inspiré des portfolios BTS SIO
- **Navigation multi-pages** : Home, Entreprise, Réalisations, Veille Technologique, Bilan
- **Jeu de Memory interactif** pour présenter les soft skills
- **Page Bilan** avec découverte progressive des compétences
- **Sections complètes** : Présentation, Certifications, Parcours scolaire
- **Responsive design** adapté à tous les écrans
- **Containerisé avec Docker** pour un déploiement facile

## 📋 Structure du projet

```
portfolio-professionnel/
├── index.html          # Page d'accueil (Présentation, Certifications, Parcours)
├── bilan.html          # Page Bilan avec jeu de Memory
├── entreprise.html     # Page Entreprise
├── realisations.html   # Page Réalisations Professionnelles
├── veille.html         # Page Veille Technologique
├── styles.css          # Styles CSS principaux
├── memory-game.css     # Styles pour le jeu de Memory
├── script.js           # JavaScript principal
├── memory-game.js      # JavaScript du jeu de Memory
├── Dockerfile          # Configuration Docker
├── docker-compose.yml  # Orchestration Docker
├── nginx.conf          # Configuration Nginx
├── .dockerignore       # Fichiers ignorés par Docker
└── README.md           # Documentation
```

## 🛠️ Installation et utilisation

### Méthode 1: Avec Docker Compose (Recommandée)

1. Clonez ou téléchargez le projet
2. Naviguez vers le dossier du projet
3. Lancez le conteneur :

```bash
docker-compose up -d
```

4. Ouvrez votre navigateur et allez sur `http://localhost:8080`

### Méthode 2: Avec Docker uniquement

1. Construisez l'image Docker :

```bash
docker build -t portfolio-professionnel .
```

2. Lancez le conteneur :

```bash
docker run -d -p 8080:80 --name portfolio portfolio-professionnel
```

3. Ouvrez votre navigateur et allez sur `http://localhost:8080`

### Méthode 3: Développement local

Ouvrez simplement le fichier `index.html` dans votre navigateur ou utilisez un serveur local comme Live Server.

## 🔧 Personnalisation

### Informations personnelles

Modifiez les sections suivantes dans `index.html` :

- **Nom et titre** : Remplacez "VOTRE NOM" et "Développeur Full Stack"
- **À propos** : Personnalisez la section présentation
- **Parcours** : Ajoutez vos expériences professionnelles
- **Projets** : Ajoutez vos projets avec liens
- **Contact** : Mettez vos vraies informations de contact

### Couleurs et styles

Modifiez les variables CSS dans `styles.css` :

```css
:root {
  --primary-color: #3498db;
  --secondary-color: #2c3e50;
  --accent-color: #e74c3c;
}
```

### Ajout d'images

1. Créez un dossier `images/` dans le projet
2. Ajoutez vos images (photo de profil, captures d'écran de projets)
3. Mettez à jour les chemins dans `index.html`
4. Modifiez le `Dockerfile` pour copier le dossier images

## 🐳 Commandes Docker utiles

```bash
# Voir les conteneurs en cours d'exécution
docker ps

# Arrêter le conteneur
docker-compose down

# Reconstruire et relancer
docker-compose up --build -d

# Voir les logs
docker-compose logs -f

# Accéder au conteneur
docker exec -it portfolio-professionnel sh
```

## 📱 Responsive Design

Le portfolio est entièrement responsive et s'adapte à :
- Desktop (1200px+)
- Tablette (768px - 1199px)
- Mobile (< 768px)

## 🔒 Sécurité

Le conteneur inclut :
- Headers de sécurité HTTP
- Configuration Nginx optimisée
- Compression gzip
- Cache des fichiers statiques

## 🚀 Déploiement en production

Pour déployer en production :

1. Modifiez le `docker-compose.yml` pour utiliser un reverse proxy (Traefik, Nginx Proxy Manager)
2. Configurez un nom de domaine
3. Ajoutez SSL/TLS avec Let's Encrypt
4. Utilisez des variables d'environnement pour la configuration

## 📞 Support

Pour toute question ou problème, n'hésitez pas à ouvrir une issue ou me contacter.

## 📄 Licence

Ce projet est sous licence MIT. Vous êtes libre de l'utiliser et de le modifier selon vos besoins.
