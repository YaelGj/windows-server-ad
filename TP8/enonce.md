# TP8 — Le rapport des comptes à fermer

Durée : 115 min. Rendu : TP8/rapport-comptes.ps1, TP8/rapport-comptes.csv, TP8/rendu.md.

## Le cas

Les RH donnent la liste des saisonniers de la saison précédente, avec leur date de fin de contrat. Thomas veut savoir quels comptes sont encore actifs alors que le contrat est fini, avant d'en fermer un seul.

## Données de départ

- TP8/saison-precedente.csv
- TP8/rapport-comptes.ps1
- TP8/rendu.md

## Étapes

### TP8.1 Écrire l'algorithme du rapport (15 min)

- Dans rendu.md, écrivez en français ce que fait le script pour chaque ligne de la liste, puis pour les comptes absents de la liste.
- Indice : Slide 103.
- Vous devez voir : une phrase par décision, avec les trois statuts « à désactiver », « déjà fermé », « en contrat »

### TP8.2 Lire la liste des RH (15 min)

- Importez le CSV dans une variable et affichez le nombre de lignes.
- Prédisez ce nombre de lignes de données (sans la ligne de titres) en ouvrant le fichier dans le Bloc-notes.
- Indice : Slide 123.
- Vous devez voir : le nombre prédit, et la propriété `fin_contrat` dans Get-Member

### TP8.3 Parcourir la liste avec foreach (20 min)

- Pour chaque ligne, lisez le compte AD qui porte le login ; affichez le login et l'état Enabled.
- Indice : Slide 118.
- Vous devez voir : une ligne par saisonnier de la liste

### TP8.4 Classer chaque compte avec if, elseif, else (30 min)

- Contrat fini et compte actif : « à désactiver ». Contrat fini et compte désactivé : « déjà fermé ». Sinon : « en contrat ».
- Un contrat est fini si `fin_contrat` est strictement avant la date du cas.
- Rangez chaque résultat dans une ligne de rapport.
- Indice : Slides 113, 114, 115 et 117.
- Vous devez voir : chaque ligne du rapport avec l'un des trois statuts

### TP8.5 Gérer le compte introuvable avec try/catch (15 min)

- La liste contient un login qui n'existe pas dans AD ; classez-le « introuvable » au lieu d'afficher du rouge.
- Lisez le compte avec `-ErrorAction Stop` : sans lui, `catch` n'attrape pas l'erreur.
- Indice : Slide 122.
- Vous devez voir : aucune erreur rouge, et une ligne « introuvable »

### TP8.6 Trouver les comptes inconnus des RH (10 min)

- Listez les comptes de l'OU de la saison précédente dont le login n'est pas dans la liste des RH ; ajoutez-les au rapport avec le statut « inconnu des RH ».
- Indice : Slides 95 et 114 (`-contains`).
- Vous devez voir : au moins une ligne « inconnu des RH »

### TP8.7 Exporter le rapport (10 min)

- Exportez le rapport dans TP8/rapport-comptes.csv.
- Écrivez dans rendu.md le nombre de comptes par statut.
- Indice : Slide 98.
- Vous devez voir : un CSV avec une ligne par compte et une colonne Statut

## À remettre

TP8/rapport-comptes.ps1 ; TP8/rapport-comptes.csv ; dans TP8/rendu.md, l'algorithme, le nombre de comptes par statut, votre prédiction de l'étape 2.
