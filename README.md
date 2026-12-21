# Monpsy Africa — Plateforme de santé mentale

> La santé mentale, plus proche de vous. Un site de démonstration pour la mise en relation entre patients et psychologues en Afrique.

## 📋 Table des matières

- [Vue d'ensemble](#vue-densemble)
- [Fonctionnalités](#fonctionnalités)
- [Structure du projet](#structure-du-projet)
- [Base de données](#base-de-données)
- [Design System](#design-system)
- [Installation](#installation)
- [Utilisation](#utilisation)
- [Développement](#développement)
- [Déploiement](#déploiement)
- [Contribuer](#contribuer)

## 🎯 Vue d'ensemble

Monpsy Africa est une plateforme web qui connecte les personnes en Afrique avec des psychologues qualifiés. Le site propose :

- **Répertoire de psychologues** : Recherche par pays, langue, spécialité et budget
- **Groupes de parole** : Sessions en petit groupe encadrées par un psychologue
- **Formations** : Ateliers et cours en santé mentale
- **Articles** : Contenus éducatifs sur la santé mentale
- **Prise de rendez-vous** : Consultation en ligne, audio ou WhatsApp

## ✨ Fonctionnalités

### Pour les patients

- 🔍 Recherche de psychologues avec filtres avancés
- 📅 Prise de rendez-vous en ligne
- 👥 Inscription aux groupes de parole
- 📚 Accès aux formations
- 📖 Lecture d'articles sur la santé mentale
- 💬 Consultation en plusieurs langues

### Pour les psychologues

- 👤 Profil professionnel vérifié
- 📊 Gestion des disponibilités
- 💰 Tarification flexible
- 📝 Publication d'articles
- 🎓 Animation de formations
- 👥 Animation de groupes de parole

### Pour les administrateurs

- 👥 Gestion des utilisateurs
- ✅ Vérification des psychologues
- 📊 Statistiques et analytics
- 💳 Gestion des paiements
- 📝 Modération des contenus

## 📁 Structure du projet

```
monpsy-site/
├── index.html              # Page principale (SPA)
├── css/
│   ├── styles.css          # Ancien design (backup)
│   └── styles-new.css      # Nouveau design system v2.0
├── js/
│   ├── app.js              # Application principale (routing, UI)
│   └── data.js             # Données de démonstration
├── assets/                 # Images et ressources
├── database/
│   ├── schema.sql          # Schéma complet de la BDD
│   ├── seed.sql            # Données de démonstration
│   ├── init_db.py          # Script d'initialisation
│   ├── monpsy.db           # Base SQLite (générée)
│   └── README.md           # Documentation BDD
└── README.md               # Ce fichier
```

## 🗄️ Base de données

### Technologies

- **SQLite** : Base de données embarquée (pour la démo)
- **SQL** : Schéma relationnel complet
- **Python** : Script d'initialisation

### Tables principales

| Table | Description |
|-------|-------------|
| `users` | Comptes utilisateurs (patients, psychologues, admins) |
| `psychologists` | Profils professionnels |
| `support_groups` | Groupes de parole |
| `courses` | Formations |
| `articles` | Articles de blog |
| `appointments` | Rendez-vous |
| `payments` | Paiements Mobile Money |
| `reviews` | Avis et notes |

### Initialisation

```bash
cd database
python init_db.py
```

Voir [database/README.md](database/README.md) pour plus de détails.

## 🎨 Design System

### Palette de couleurs

```css
--color-primary: #0d4f5c;        /* Deep Teal */
--color-primary-light: #1a6b7a;
--color-primary-dark: #083a44;
--color-accent: #d4a574;         /* Warm Sand */
--color-background: #faf8f5;     /* Cream */
--color-surface: #ffffff;
--color-text: #1a2e35;
```

### Typographie

- **Titres** : Cormorant Garamond (serif élégant)
- **Corps** : Inter (sans-serif moderne)

### Composants

- **Boutons** : `.btn`, `.btn-primary`, `.btn-secondary`, `.btn-accent`
- **Cartes** : `.card`, `.card-image`, `.card-content`
- **Formulaires** : `.form-input`, `.form-select`, `.form-textarea`
- **Navigation** : `.navbar`, `.navbar-menu`, `.navbar-link`

### Responsive

- **Desktop** : ≥1200px
- **Tablet** : 768px - 1199px
- **Mobile** : <768px

## 🚀 Installation

### Prérequis

- Navigateur web moderne (Chrome, Firefox, Safari, Edge)
- Python 3.8+ (pour la base de données)
- Aucune dépendance npm requise (site statique)

### Étapes

1. **Cloner le projet**
   ```bash
   git clone <repository-url>
   cd monpsy-site
   ```

2. **Initialiser la base de données**
   ```bash
   cd database
   python init_db.py
   ```

3. **Lancer le site**
   ```bash
   # Option 1 : Ouvrir directement index.html
   # Option 2 : Serveur local
   python -m http.server 8000
   # ou
   npx serve .
   ```

4. **Accéder au site**
   - Ouvrir `http://localhost:8000` dans le navigateur

## 💻 Utilisation

### Navigation

Le site utilise un système de routing par hash (`#page`) :

- `#accueil` - Page d'accueil
- `#psychologues` - Répertoire des psychologues
- `#profil/0` - Profil d'un psychologue
- `#groupes` - Groupes de parole
- `#formations` - Formations
- `#articles` - Articles
- `#article/0` - Article détaillé
- `#apropos` - À propos
- `#rendez-vous` - Prise de rendez-vous

### Fonctionnalités interactives

- **Recherche** : Filtrage en temps réel des psychologues
- **Filtres** : Par pays, langue, spécialité, budget
- **Réservation** : Modal de prise de rendez-vous
- **Groupes** : Inscription aux groupes de parole
- **Articles** : Lecture et navigation

## 🛠️ Développement

### Structure du code

#### `index.html`

Page principale avec :
- Meta tags SEO
- Liens vers CSS et JS
- Conteneurs pour header, main, footer
- Zone pour les modals

#### `css/styles-new.css`

Design system complet avec :
- Variables CSS (couleurs, espacements, typographie)
- Composants réutilisables
- Responsive design
- Animations et transitions
- **Couche de compatibilité** pour les anciennes classes

#### `js/app.js`

Application SPA avec :
- Routing par hash
- Rendu dynamique des pages
- Gestion des états (filtres, sélection, modals)
- Accessibilité (focus trap, ARIA)
- Gestion des images (fallback)

#### `js/data.js`

Données de démonstration :
- `topics` : Thématiques (anxiété, dépression, etc.)
- `people` : Psychologues fictifs
- `groups` : Groupes de parole
- `courses` : Formations
- `articles` : Articles de blog
- `payments` : Moyens de paiement
- `faq` : Questions fréquentes

### Ajouter du contenu

#### Ajouter un psychologue

Dans `js/data.js`, ajouter à `people` :

```javascript
{
  n: 'Nouveau Psychologue',
  r: 'Psychologue clinicien',
  p: 'Pays',
  v: 'Ville',
  l: ['Français'],
  m: ['Visio'],
  t: ['anxiete'],
  tg: ['Anxiété'],
  price: 12000,
  years: 5,
  photo: 'nom-photo',
  qualification: 'Master en psychologie',
  bio: 'Description du psychologue.'
}
```

#### Ajouter un article

Dans `js/data.js`, ajouter à `articles` :

```javascript
{
  category: 'Catégorie',
  title: 'Titre de l\'article',
  author: 'Auteur',
  date: 'Date',
  time: 5,
  desc: 'Description courte',
  photo: 'nom-photo',
  body: ['Paragraphe 1', 'Paragraphe 2', 'Paragraphe 3']
}
```

### Bonnes pratiques

- ✅ Utiliser les variables CSS pour les couleurs
- ✅ Respecter la hiérarchie typographique
- ✅ Tester sur mobile et desktop
- ✅ Maintenir l'accessibilité (ARIA, focus)
- ✅ Optimiser les images (WebP, lazy loading)
- ✅ Éviter les inline styles

## 🚢 Déploiement

### Site statique

Le site peut être déployé sur n'importe quel hébergement statique :

- **Netlify** : `netlify deploy`
- **Vercel** : `vercel deploy`
- **GitHub Pages** : Push sur `gh-pages` branch
- **AWS S3** : Upload des fichiers

### Avec backend

Pour une version complète avec backend :

1. **API REST** : Node.js/Express ou Python/FastAPI
2. **Base de données** : PostgreSQL ou MySQL
3. **Authentification** : JWT ou sessions
4. **Paiements** : Intégration Mobile Money
5. **Emails** : Service transactionnel (SendGrid, etc.)

## 🤝 Contribuer

### Signaler un bug

1. Vérifier que le bug n'a pas déjà été signalé
2. Créer une issue avec :
   - Description claire
   - Étapes pour reproduire
   - Comportement attendu vs observé
   - Captures d'écran si pertinent

### Proposer une amélioration

1. Fork le projet
2. Créer une branche (`git checkout -b feature/ma-fonctionnalite`)
3. Commit vos changements
4. Push vers votre fork
5. Créer une Pull Request

### Style de code

- **CSS** : Utiliser les variables CSS, BEM naming
- **JavaScript** : ES6+, pas de jQuery, comments en français
- **HTML** : Sémantique, accessibilité
- **Commits** : Messages clairs en français

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 Contact

- **Email** : contact@monpsy.africa
- **Site web** : https://monpsy.africa
- **Support** : support@monpsy.africa

## 🙏 Remerciements

- Design inspiré des meilleures pratiques UX/UI
- Icônes : [Lucide](https://lucide.dev)
- Polices : [Google Fonts](https://fonts.google.com)

---

**Note** : Ce site est une démonstration. Toutes les données sont fictives et aucun service médical réel n'est proposé.
