# Base de données Monpsy Africa

## Vue d'ensemble

Ce dossier contient le schéma complet de la base de données pour la plateforme Monpsy Africa, un site de mise en relation entre patients et psychologues en Afrique.

## Fichiers

| Fichier | Description |
|---------|-------------|
| `schema.sql` | Schéma complet de la base de données (tables, index, vues, triggers) |
| `seed.sql` | Données de démonstration fictives |
| `init_db.py` | Script Python pour initialiser la base de données |
| `monpsy.db` | Base de données SQLite (générée par le script) |

## Structure de la base de données

### Tables principales

- **users** : Comptes utilisateurs (patients, psychologues, admins)
- **psychologists** : Profils professionnels des psychologues
- **countries / cities** : Référentiel géographique
- **languages** : Langues parlées
- **specialties** : Spécialités (anxiété, dépression, couple, etc.)
- **consultation_modes** : Modes de consultation (visio, audio, WhatsApp)
- **pricing** : Tarifs par type de séance
- **availabilities** : Disponibilités des psychologues
- **support_groups** : Groupes de parole
- **group_sessions** : Sessions individuelles des groupes
- **group_participants** : Inscriptions aux groupes
- **courses** : Formations
- **course_enrollments** : Inscriptions aux formations
- **articles** : Articles de blog
- **appointments** : Rendez-vous individuels
- **payments** : Paiements (Mobile Money, carte)
- **invoices** : Factures
- **reviews** : Avis et notes
- **faqs** : Questions fréquentes
- **contact_messages** : Messages de contact
- **newsletter_subscribers** : Abonnés newsletter
- **notifications** : Notifications utilisateurs
- **sessions** : Sessions d'authentification
- **password_resets** : Réinitialisation de mot de passe
- **audit_log** : Journal d'audit
- **settings** : Paramètres du site

### Relations clés

```
users (1) ──── (1) psychologists
psychologists (1) ──── (N) pricing
psychologists (1) ──── (N) availabilities
psychologists (1) ──── (N) support_groups
psychologists (1) ──── (N) courses
psychologists (1) ──── (N) articles
psychologists (1) ──── (N) appointments
support_groups (1) ──── (N) group_sessions
support_groups (1) ──── (N) group_participants
courses (1) ──── (N) course_enrollments
users (1) ──── (N) appointments
users (1) ──── (N) payments
payments (1) ──── (1) invoices
```

## Installation

### Prérequis

- Python 3.8+
- SQLite3 (inclus dans Python)

### Initialisation

```bash
cd database
python init_db.py
```

Cela va :
1. Créer le fichier `monpsy.db`
2. Appliquer le schéma (`schema.sql`)
3. Insérer les données de démonstration (`seed.sql`)

### Réinitialisation

Pour repartir de zéro :

```bash
python init_db.py --reset
```

## Utilisation

### Avec Python

```python
import sqlite3

conn = sqlite3.connect('monpsy.db')
cursor = conn.cursor()

# Exemple : lister les psychologues
cursor.execute("""
    SELECT p.display_name, p.title, u.city, u.country
    FROM psychologists p
    JOIN users u ON p.user_id = u.id
    WHERE p.is_verified = 1
""")

for row in cursor.fetchall():
    print(row)

conn.close()
```

### Avec SQLite3 CLI

```bash
sqlite3 monpsy.db

# Lister les tables
.tables

# Voir le schéma d'une table
.schema psychologists

# Requête simple
SELECT * FROM psychologists LIMIT 5;
```

### Avec un ORM (SQLAlchemy)

```python
from sqlalchemy import create_engine, text

engine = create_engine('sqlite:///monpsy.db')

with engine.connect() as conn:
    result = conn.execute(text("SELECT * FROM psychologists"))
    for row in result:
        print(row)
```

## Données de démonstration

Le fichier `seed.sql` contient :

- **6 psychologues** fictifs répartis dans 6 pays africains
- **7 spécialités** (anxiété, dépression, couple, etc.)
- **6 groupes de parole** avec sessions programmées
- **4 formations** en ligne
- **6 articles** de blog
- **5 FAQ**
- **1 utilisateur patient** de test

### Comptes de test

| Rôle | Email | Mot de passe |
|------|-------|--------------|
| Psychologue | amina.kone@monpsy.africa | demo123 |
| Psychologue | cheikh.ndiaye@monpsy.africa | demo123 |
| Patient | patient.demo@monpsy.africa | demo123 |

> ⚠️ Les mots de passe sont des placeholders. En production, utiliser bcrypt ou argon2.

## Sécurité

### Points importants

1. **Mots de passe** : Toujours hasher avec bcrypt/argon2, jamais en clair
2. **Clés étrangères** : Activées avec `PRAGMA foreign_keys = ON`
3. **Index** : Créés sur les colonnes fréquemment recherchées
4. **Audit** : Table `audit_log` pour tracer les actions sensibles
5. **Soft delete** : Utiliser `deleted_at` plutôt que DELETE pour les users

### Recommandations production

- Utiliser PostgreSQL ou MySQL au lieu de SQLite
- Activer le chiffrement des données sensibles
- Implémenter la pagination sur les grandes tables
- Ajouter des contraintes CHECK pour la validation
- Utiliser des transactions pour les opérations critiques

## Maintenance

### Sauvegarde

```bash
# Sauvegarde complète
sqlite3 monpsy.db ".backup backup_$(date +%Y%m%d).db"

# Export SQL
sqlite3 monpsy.db ".dump" > backup_$(date +%Y%m%d).sql
```

### Optimisation

```sql
-- Analyser les performances
ANALYZE;

-- Réindexer
REINDEX;

-- Vérifier l'intégrité
PRAGMA integrity_check;
```

## Évolutions futures

### Tables à ajouter

- `messages` : Messagerie interne patient-psychologue
- `file_attachments` : Pièces jointes (rapports, certificats)
- `video_calls` : Historique des appels vidéo
- `waitlist` : Liste d'attente pour les psychologues complets
- `promotions` : Codes promo et réductions
- `referrals` : Système de parrainage

### Améliorations

- Partitionnement par date pour `appointments` et `payments`
- Archivage des anciennes données
- Réplication pour la haute disponibilité
- Cache Redis pour les données fréquentes

## Support

Pour toute question sur la base de données :
- Email : contact@monpsy.africa
- Documentation : README.md principal
