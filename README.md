# Compilateur Deca — Projet GL (ENSIMAG)

> Compilateur complet pour le langage **Deca** (sous‑ensemble de Java), développé en Java dans le cadre du cours de Génie Logiciel à l'ENSIMAG (Grenoble INP).

---
 
## À propos

Le **Projet GL** consiste à concevoir et implémenter, de bout en bout, un compilateur pour un langage objet inspiré de Java.
Le compilateur traduit des programmes `.deca` en assembleur cible pour la **machine virtuelle IMA**, en traversant toutes les phases classiques d'un compilateur.

Ce projet met en œuvre des notions de :
- théorie des langages et grammaires formelles (ANTLR4)
- typage statique et analyse sémantique
- génération de code et gestion de mémoire bas niveau

---

## Pipeline de compilation

```
Source .deca
    │
    ▼
┌─────────────────────────────────┐
│  Analyse lexicale & syntaxique  │  ← ANTLR4 (DecaLexer / DecaParser)
│  → Construction de l'AST        │
└──────────────┬──────────────────┘
               │
               ▼
┌─────────────────────────────────┐
│  Vérification contextuelle      │  ← 3 passes (classes → signatures → corps)
│  → Typage, portée, héritage     │
└──────────────┬──────────────────┘
               │
               ▼
┌─────────────────────────────────┐
│  Génération de code             │  ← IMA pseudo-code (registres, vtable)
│  → Fichier .ass                 │
└──────────────┬──────────────────┘
               │
               ▼
         Machine virtuelle IMA
```

---

## Fonctionnalités

### Analyse syntaxique
- Grammaire complète du langage Deca via ANTLR4
- Support des directives `#include`
- Arbre syntaxique abstrait (AST) décoré
- Messages d'erreur localisés (fichier + ligne)

### Vérification contextuelle
- Résolution des types, portée lexicale et héritage de classes
- Vérification des signatures de méthodes (surcharge interdite, redéfinition contrôlée)
- Conversion implicite `int → float`

### Génération de code
- Table de dispatch virtuelle (vtable) par classe
- Gestion des registres et de la pile d'activation
- Vérifications à l'exécution : déréférencement `null`, débordement arithmétique, division par zéro, cast incorrect
- Drapeau `-n` pour désactiver les vérifications (mode optimisé)
- Compilation parallèle multi-fichiers (`-P`)
- Support des méthodes `asm(...)` pour l'assembleur inline

### Bibliothèque standard
- `Math.decah` : `sin`, `cos`, `asin`, `atan`, `sqrt`, `pow`, `abs`, `mod` — implémentés en Deca pur

---

## Structure du dépôt

```
src/
├── main/
│   ├── antlr4/          # Grammaires ANTLR4 (DecaLexer.g4, DecaParser.g4)
│   ├── java/
│   │   ├── deca/
│   │   │   ├── tree/        # Nœuds de l'AST
│   │   │   ├── context/     # Système de types et environnements
│   │   │   ├── codegen/     # Gestion mémoire / registres
│   │   │   └── syntax/      # Lexer/Parser ANTLR (classes de base)
│   │   └── ima/pseudocode/  # Jeu d'instructions IMA
│   ├── bin/decac            # Script de lancement du compilateur
│   └── resources/include/   # En-têtes standard (Math.decah, …)
└── test/
    ├── deca/                # Programmes Deca de test (valid / invalid)
    └── script/              # Scripts de test automatisés
```

---

## Prise en main

### Prérequis

| Outil | Version |
|-------|---------|
| Java  | ≥ 11    |
| Maven | ≥ 3.6   |
| IMA   | fourni avec le projet (machine virtuelle) |

### Build

```bash
mvn package -DskipTests
```

### Compiler un programme Deca

```bash
# Compilation → génère programme.ass
decac programme.deca

# Exécution sur la machine virtuelle IMA
ima programme.ass
```

### Options du compilateur

| Option | Effet |
|--------|-------|
| `-p`   | Affiche l'AST décompilé (parse uniquement) |
| `-v`   | Vérification contextuelle uniquement |
| `-n`   | Désactive les vérifications à l'exécution |
| `-r N` | Limite à N registres (2 ≤ N ≤ 16) |
| `-d`   | Mode debug (cumulable : `-dd`, `-ddd`) |
| `-P`   | Compilation parallèle multi-fichiers |
| `-b`   | Affiche la bannière du compilateur |

### Lancer les tests

```bash
# Tests unitaires JUnit
mvn test -Dexec.skip=true

# Suite complète (lex, syntaxe, contexte, génération de code)
mvn test
```

---

## Exemple

```deca
class Cercle {
    float rayon = 1.0f;

    float aire() {
        return 3.14159f * rayon * rayon;
    }
}

{
    Cercle c = new Cercle();
    println(c.aire());
}
```

```bash
$ decac cercle.deca && ima cercle.ass
3.14159
```

---

## Stack technique

- **Java 11** — implémentation du compilateur
- **ANTLR4** — génération du lexer et du parser
- **Maven** — build, gestion des dépendances, exécution des tests
- **IMA** — machine virtuelle cible (architecture RISC simplifiée)

---

## Contexte académique

Projet réalisé à l'**ENSIMAG** (École Nationale Supérieure d'Informatique et de Mathématiques Appliquées de Grenoble) dans le cadre du cours de **Génie Logiciel** (2ème année cycle ingénieur).

