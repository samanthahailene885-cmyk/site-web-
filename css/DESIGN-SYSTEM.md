# 🎨 Design System v3.0 — "Éditorial Bien-être"

## Direction Artistique

Une refonte complète inspirée des meilleures marques wellness haut de gamme (Aesop, Glossier, Calm, Headspace). L'objectif : créer une interface élégante, chaleureuse et professionnelle qui inspire confiance.

## Palette de Couleurs

### Principale (alignée sur le logo)
- **Deep Blue** `#1767a8` — Bleu profond issu du logo, apaisant et professionnel
- **Slate Blue** `#33566f` — Bleu ardoise sombre, accent discret
- **Cloud** `#f7f9fb` — Fond blanc bleuté, frais et épuré
- **Steel** `#6f9cb5` — Bleu acier doux, naturel et calmant

### Neutres
- **Charcoal** `#1f2329` — Texte principal (proche du gris du logo)
- **Slate** `#47525e` — Texte secondaire
- **Cool Gray** `#7d8894` — Texte atténué

### États
- **Success** `#3d7a52` — Vert succès
- **Warning** `#b8860b` — Or attention
- **Error** `#c0392b` — Rouge erreur
- **Info** `#1a6ea8` — Bleu information

## Typographie

### Display — Fraunces
- **Usage** : Titres, headings, éléments éditoriaux
- **Caractéristiques** : Serif élégant avec optical sizing, italique expressif
- **Poids** : 400, 500, 600, 700

### Body — Manrope
- **Usage** : Texte courant, UI, boutons
- **Caractéristiques** : Sans-serif moderne, excellente lisibilité
- **Poids** : 400, 500, 600, 700, 800

### Mono — JetBrains Mono
- **Usage** : Labels techniques, codes, détails
- **Caractéristiques** : Monospace pour éléments précis

## Échelle Typographique

```
--text-xs:   0.75rem   (12px)
--text-sm:   0.875rem  (14px)
--text-base: 1rem      (16px)
--text-lg:   1.125rem  (18px)
--text-xl:   1.25rem   (20px)
--text-2xl:  1.5rem    (24px)
--text-3xl:  1.875rem  (30px)
--text-4xl:  2.25rem   (36px)
--text-5xl:  3rem      (48px)
--text-6xl:  3.75rem   (60px)
--text-7xl:  4.5rem    (72px)
```

## Espacements

Système basé sur une échelle de 4px (0.25rem) :

```
--space-1:  0.25rem   (4px)
--space-2:  0.5rem    (8px)
--space-3:  0.75rem   (12px)
--space-4:  1rem      (16px)
--space-5:  1.25rem   (20px)
--space-6:  1.5rem    (24px)
--space-8:  2rem      (32px)
--space-10: 2.5rem    (40px)
--space-12: 3rem      (48px)
--space-16: 4rem      (64px)
--space-20: 5rem      (80px)
--space-24: 6rem      (96px)
--space-32: 8rem      (128px)
```

## Border Radius

```
--radius-sm:   0.375rem  (6px)
--radius-md:   0.5rem    (8px)
--radius-lg:   0.75rem   (12px)
--radius-xl:   1rem      (16px)
--radius-2xl:  1.5rem    (24px)
--radius-3xl:  2rem      (32px)
--radius-full: 9999px    (pill)
```

## Ombres Sophistiquées

Système multi-couches pour profondeur réaliste :

```css
--shadow-xs:  0 1px 2px rgba(26, 60, 52, 0.04);
--shadow-sm:  0 1px 3px rgba(26, 60, 52, 0.06), 0 1px 2px rgba(26, 60, 52, 0.04);
--shadow-md:  0 4px 6px rgba(26, 60, 52, 0.07), 0 2px 4px rgba(26, 60, 52, 0.04);
--shadow-lg:  0 10px 15px rgba(26, 60, 52, 0.08), 0 4px 6px rgba(26, 60, 52, 0.04);
--shadow-xl:  0 20px 25px rgba(26, 60, 52, 0.1), 0 8px 10px rgba(26, 60, 52, 0.04);
--shadow-2xl: 0 25px 50px rgba(26, 60, 52, 0.12), 0 12px 24px rgba(26, 60, 52, 0.06);
```

## Transitions

Courbes de Bézier pour animations fluides :

```css
--transition-fast:   150ms cubic-bezier(0.4, 0, 0.2, 1);
--transition-base:   250ms cubic-bezier(0.4, 0, 0.2, 1);
--transition-slow:   400ms cubic-bezier(0.4, 0, 0.2, 1);
--transition-slower: 600ms cubic-bezier(0.4, 0, 0.2, 1);
```

## Composants Clés

### Boutons
- **Style** : Pilule (border-radius: full), ombre portée, hover avec élévation
- **Variantes** : Primary (bleu), Accent (ardoise), Secondary (outline), Ghost
- **Tailles** : sm, base, lg
- **États** : hover, active, disabled, loading

### Cartes
- **Style** : Coins arrondis (2xl), ombre au hover, image avec zoom
- **Variantes** : Standard, Featured (bordure accent), Minimal
- **Structure** : Image, badge, contenu, footer

### Navigation
- **Style** : Fixe, blur backdrop, liens pilule
- **États** : hover, active avec indicateur
- **Mobile** : Menu hamburger, navigation plein écran

### Hero
- **Style** : Gradient subtil, éléments flottants animés
- **Contenu** : Badge, titre éditorial, sous-titre, CTA, stats
- **Visuel** : Image avec overlay, cartes flottantes

### Formulaires
- **Style** : Inputs arrondis, focus avec ring, labels clairs
- **États** : focus, error, disabled
- **Variantes** : text, select, textarea

### Footer
- **Style** : Fond sombre (primary-dark), grille 4 colonnes
- **Contenu** : Logo, description, réseaux sociaux, liens, légal

## Animations

### Keyframes
- `fadeIn` — Apparition en fondu
- `slideUp` — Glissement vers le haut
- `slideDown` — Glissement vers le bas
- `scaleIn` — Zoom d'apparition
- `float` — Flottement doux (cartes hero)
- `pulse` — Pulsation (badges, indicateurs)

### Utilisation
```css
.fade-in { animation: fadeIn var(--transition-base) ease-out; }
.slide-up { animation: slideUp var(--transition-base) ease-out; }
.scale-in { animation: scaleIn var(--transition-base) ease-out; }
```

## Responsive Design

### Breakpoints
- **Mobile** : < 768px
- **Tablet** : 768px - 1024px
- **Desktop** : > 1024px
- **Large** : > 1280px

### Adaptations
- Hero : passage en colonne unique sur mobile
- Grilles : passage en 1 colonne sur mobile
- Navigation : menu hamburger sur mobile
- Typographie : réduction des tailles sur mobile

## Accessibilité

- **Focus visible** : Outline visible sur tous les éléments interactifs
- **Contraste** : Ratios WCAG AA minimum
- **ARIA** : Labels, rôles, états appropriés
- **Keyboard** : Navigation complète au clavier
- **Reduced motion** : Respect de `prefers-reduced-motion`

## Fichiers

- `css/styles-v3.css` — Design system complet
- `index.html` — Polices et CSS mis à jour
- `js/app.js` — Logo mis à jour

## Migration depuis v2.0

### Changements majeurs
1. **Palette** : Teal → Deep Forest + Terracotta
2. **Typographie** : Cormorant Garamond → Fraunces, Inter → Manrope
3. **Espacements** : Système plus granulaire (4px base)
4. **Ombres** : Multi-couches plus réalistes
5. **Rayons** : Plus arrondis (2xl, 3xl)
6. **Animations** : Courbes de Bézier optimisées

### Compatibilité
- Couche de compatibilité pour anciennes classes
- Classes existantes toujours supportées
- Aucune modification du HTML/JS nécessaire

---

**Design par** : Senior UI/UX Designer & Art Director  
**Date** : Décembre 2026  
**Version** : 3.0 "Éditorial Bien-être"
