#!/usr/bin/env python3
"""
Script d'initialisation de la base de données Monpsy Africa.
Utilise SQLite3 (inclus dans Python).
"""

import sqlite3
import os
import sys
from pathlib import Path

DB_PATH = Path(__file__).parent / "monpsy.db"
SCHEMA_PATH = Path(__file__).parent / "schema.sql"
SEED_PATH = Path(__file__).parent / "seed.sql"


def init_database():
    """Initialise la base de données avec le schéma et les données de démo."""
    
    if not SCHEMA_PATH.exists():
        print(f"❌ Erreur : {SCHEMA_PATH} introuvable")
        sys.exit(1)
    
    if not SEED_PATH.exists():
        print(f"❌ Erreur : {SEED_PATH} introuvable")
        sys.exit(1)
    
    # Supprimer la base existante si elle existe (option --reset)
    if "--reset" in sys.argv and DB_PATH.exists():
        print("🗑️  Suppression de la base existante...")
        DB_PATH.unlink()
    
    print(f"📦 Création de la base de données : {DB_PATH}")
    
    conn = sqlite3.connect(DB_PATH)
    conn.execute("PRAGMA foreign_keys = ON")
    
    # Lire et exécuter le schéma
    print("📋 Application du schéma...")
    with open(SCHEMA_PATH, 'r', encoding='utf-8') as f:
        schema_sql = f.read()
    conn.executescript(schema_sql)
    
    # Lire et exécuter les données de seed
    print("🌱 Insertion des données de démonstration...")
    with open(SEED_PATH, 'r', encoding='utf-8') as f:
        seed_sql = f.read()
    conn.executescript(seed_sql)
    
    conn.commit()
    
    # Afficher les statistiques
    cursor = conn.cursor()
    tables = [
        'users', 'psychologists', 'countries', 'cities', 'languages',
        'specialties', 'consultation_modes', 'pricing', 'availabilities',
        'support_groups', 'group_sessions', 'courses', 'articles',
        'faqs', 'settings'
    ]
    
    print("\n✅ Base de données initialisée avec succès !\n")
    print("📊 Statistiques :")
    print("-" * 40)
    for table in tables:
        try:
            cursor.execute(f"SELECT COUNT(*) FROM {table}")
            count = cursor.fetchone()[0]
            print(f"  {table:30s} : {count:4d} enregistrements")
        except sqlite3.Error as e:
            print(f"  {table:30s} : erreur - {e}")
    
    print("-" * 40)
    print(f"\n📁 Fichier de base de données : {DB_PATH}")
    print("\n💡 Pour réinitialiser : python init_db.py --reset")
    print("💡 Pour ouvrir avec SQLite : sqlite3 monpsy.db")
    
    conn.close()


def show_help():
    print("""
Usage : python init_db.py [options]

Options :
  --reset    Supprime la base existante et la recrée
  --help     Affiche cette aide

Exemples :
  python init_db.py           # Crée la base si elle n'existe pas
  python init_db.py --reset   # Réinitialise complètement la base
""")


if __name__ == "__main__":
    if "--help" in sys.argv or "-h" in sys.argv:
        show_help()
    else:
        init_database()
