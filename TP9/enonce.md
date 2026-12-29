# TP9 — L'arrivée des saisonniers

Durée : 90 min. Fichiers à rendre : TP9/arrivee.ps1, TP9/premier-lancement.csv, TP9/rapport-arrivee.json, TP9/rendu.md, TP9/controle.txt.

## Le cas

Les RH envoient la liste complète des saisonniers de la récolte. Chacun doit avoir son compte, dans l'OU de son équipe, dans le groupe de son équipe, avec un mot de passe initial qui lui est propre et le changement obligatoire. Les RH attendent aussi un rapport en JSON.

## Étapes

### TP9.1 Écrire l'algorithme de l'arrivée (10 min)

- Dans rendu.md, écrivez une phrase par action, pour une ligne de la liste.
- Indice : Slide 65.
- Vous devez voir : la vérification de l'existence avant la création

### TP9.2 Construire le login et le mot de passe (10 min)

- Complétez le `TODO` du login : prénom.nom en minuscules, accents gardés, 20 caractères au plus (`jean-baptiste.lemoine` en a 21). Le mot de passe est déjà écrit.
- Le script entier ne démarre qu'après l'étape 3. Pour essayer votre calcul dans la console, chargez d'abord une ligne : `$l = (Import-Csv C:\depot\TP9\arrivees.csv -Delimiter ';' -Encoding UTF8)[0]`.
- Indice : Slide 79 ; aide-mémoire, ligne « Accents dans un script ».
- Vous devez voir : le login de la première ligne, en minuscules, avec un point

### TP9.3 Créer les comptes et les ranger dans leur groupe (20 min)

- Complétez les paramètres de `New-ADUser` : nom (« Prénom Nom »), login, UPN, OU de l'équipe, mot de passe, changement obligatoire, compte activé.
- Complétez l'ajout au groupe : en simulation, affichez « ajouterait <login> à <groupe> » au lieu d'appeler Add-ADGroupMember.
- Indice : Slides 78 et 82.
- Vous devez voir : en lançant le script avec -WhatIf, aucune erreur rouge et un message « ajouterait … » par ligne

### TP9.4 Ne pas recréer un compte existant (5 min)

- Lisez le test d'existence, déjà écrit dans le squelette. Trois saisonniers du TP3 sont déjà dans l'annuaire.
- Indice : Slide 82.
- Vous devez voir : le compte qui existe déjà n'est pas recréé, il est affiché « déjà présent »

### TP9.5 Simuler avec -WhatIf puis lancer pour de vrai (25 min)

- Complétez la ligne d'export vers `comptes-crees.csv`, à côté du script, avec le séparateur `;` et sans ligne `#TYPE`.
- Prédisez : ce fichier existe-t-il après un passage en -WhatIf ? Lancez le script avec -WhatIf et vérifiez.
- Lancez-le pour de vrai, puis gardez une copie du rapport : `Copy-Item comptes-crees.csv premier-lancement.csv`.
- Relancez-le une fois : aucun compte ne doit être créé en double.
- Indice : Slides 80 et 74.
- Vous devez voir : les comptes rangés dans les OU Cueillette, Tri et Sechage, puis « déjà présent » pour chaque compte au second lancement, sans erreur rouge. Dans premier-lancement.csv, une ligne par saisonnier, avec vos trois comptes du TP3 en « déjà présent »

### TP9.6 Écrire le rapport en JSON et le relire (20 min)

- À la fin du script, écrivez le rapport dans `rapport-arrivee.json`, à côté du script, sans aucun mot de passe. Relancez le script.
- Relisez le fichier dans une variable et affichez le nombre d'éléments et le `Login` du premier.
- Indice : Slide 84 ; aide-mémoire, lignes « Écrire un rapport en JSON » et « Relire un fichier JSON ».
- Vous devez voir : un fichier rapport-arrivee.json lisible dans le Bloc-notes, accents corrects, et la relecture qui rend les mêmes 13 lignes « déjà présent »

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 9`, puis faites votre commit `TP9` (README, « Rendre un TP »).
