# TP8 — Le rapport des comptes à fermer

Durée : 115 min. Fichiers à rendre : TP8/rapport-comptes.ps1, TP8/rapport-comptes.csv, TP8/rendu.md, TP8/controle.txt.

## Le cas

Les RH donnent la liste des saisonniers de la saison précédente, avec leur date de fin de contrat. Thomas veut savoir quels comptes sont encore actifs alors que le contrat est fini, avant d'en fermer un seul.

## Étapes

### TP8.1 Écrire l'algorithme du rapport (15 min)

- Dans rendu.md, écrivez ce que fait le script pour chaque ligne de la liste, puis pour les comptes absents de la liste.
- Les cinq statuts sont « à désactiver », « déjà fermé », « en contrat », « introuvable » (étape 5) et « inconnu des RH » (étape 6).
- Indice : Slide 65.
- Vous devez voir : une phrase par décision, avec les cinq statuts

### TP8.2 Lire la liste des RH (15 min)

- Complétez le `TODO` de l'import : le CSV est à côté du script (`$PSScriptRoot`).
- Lancez le script, puis comparez le nombre de lignes affiché avec le fichier ouvert dans le Bloc-notes. Des erreurs rouges qui citent `TODO` sont normales.
- Indice : Slide 72.
- Vous devez voir : le même nombre de lignes des deux côtés

### TP8.3 Parcourir la liste avec foreach (20 min)

- Pour chaque ligne, lisez le compte AD qui porte le login et affichez son état Enabled.
- Indice : Slide 73.
- Vous devez voir : une ligne par saisonnier de la liste

### TP8.4 Classer chaque compte avec if, elseif, else (30 min)

- Contrat fini et compte actif : « à désactiver ». Contrat fini et compte désactivé : « déjà fermé ». Sinon : « en contrat ».
- Un contrat est fini si `fin_contrat` est strictement avant le 15/10/2026 (variable `$dateDuCas` du squelette).
- Indice : Slides 69 et 70.
- Vous devez voir : chaque ligne du rapport avec l'un des trois statuts

### TP8.5 Gérer le compte introuvable avec try/catch (15 min)

- Un login de la liste n'existe pas dans AD. Classez-le « introuvable » au lieu d'afficher du rouge.
- Gardez `-ErrorAction Stop` à la lecture du compte : sans lui, `catch` n'attrape pas l'erreur.
- Indice : Slide 75.
- Vous devez voir : aucune erreur rouge, et une ligne « introuvable »

### TP8.6 Trouver les comptes inconnus des RH (10 min)

- Ajoutez au rapport, avec le statut « inconnu des RH », les comptes de l'OU SaisonPrecedente dont le login n'est pas dans la liste.
- Indice : Slides 55 et 70 (`-contains`).
- Vous devez voir : au moins une ligne « inconnu des RH »

### TP8.7 Exporter le rapport (10 min)

- Exportez le rapport dans TP8/rapport-comptes.csv, à côté du script.
- Lisez-le, puis écrivez dans rendu.md le compte que vous traitez en premier et pourquoi.
- Indice : Slide 58.
- Vous devez voir : un CSV avec une ligne par compte et une colonne Statut

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 8`, puis faites votre commit `TP8` (README, « Rendre un TP »).
