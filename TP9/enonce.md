# TP9 — L'arrivée des saisonniers

Durée : 90 min. Rendu : TP9/arrivee.ps1, TP9/premier-lancement.csv, TP9/rapport-arrivee.json, TP9/rendu.md.

## Le cas

Les RH envoient la liste complète des saisonniers de la récolte. Chacun doit avoir son compte, dans l'OU de son équipe, dans le groupe de son équipe, avec un mot de passe initial qui lui est propre et le changement obligatoire. Les RH attendent aussi un rapport en JSON.

## Données de départ

- TP9/arrivees.csv
- TP9/arrivee.ps1
- TP9/rendu.md

## Étapes

### TP9.1 Écrire l'algorithme de l'arrivée (10 min)

- Dans rendu.md, une phrase par action, pour une ligne de la liste.
- Indice : Slide 103.
- Vous devez voir : la vérification de l'existence avant la création

### TP9.2 Construire le login et le mot de passe (10 min)

- Le mot de passe initial est déjà écrit dans le squelette (tiré au hasard à chaque compte, 16 caractères, converti en chaîne sécurisée) : lisez-le, sans le changer.
- Complétez le `TODO` du login (convention du TP3 : prénom.nom en minuscules, accents gardés). Un login fait 20 caractères au plus : `jean-baptiste.lemoine` en a 21, il doit être coupé.
- Écrivez dans rendu.md le login attendu pour la première ligne.
- Indice : Slide 135 ; aide-mémoire, ligne « Accents dans un script ».
- Vous devez voir : pour la première ligne, le login attendu dans rendu.md

### TP9.3 Créer les comptes et les ranger dans leur groupe (20 min)

- Complétez le tableau de paramètres de `New-ADUser` : nom, login, UPN, OU de l'équipe, mot de passe, changement obligatoire, compte activé.
- Le nom du groupe est déjà construit à partir de la colonne équipe. Complétez la ligne d'ajout : en simulation, affichez « ajouterait <login> à <groupe> » au lieu d'appeler Add-ADGroupMember.
- Indice : Slides 127, 130, 131 et 133.
- Vous devez voir : aucune erreur sur la première ligne en -WhatIf (le CSV des comptes n'est pas écrit en simulation) et un message « ajouterait … » par ligne

### TP9.4 Ne pas recréer un compte existant (5 min)

- Le test d'existence est déjà écrit dans le squelette (vu au TP8) : lisez-le. Trois saisonniers du TP3 sont déjà dans l'annuaire.
- Écrivez dans rendu.md, en une phrase, ce que fait le script d'un compte qui existe déjà.
- Indice : Slide 134.
- Vous devez voir : une phrase qui dit que le compte n'est pas recréé

### TP9.5 Simuler avec -WhatIf puis lancer pour de vrai (25 min)

- Le squelette commence déjà par `[CmdletBinding(SupportsShouldProcess)]` ; lancez le script avec -WhatIf, lisez la sortie, puis lancez-le pour de vrai.
- Complétez la ligne d'export : le rapport va dans `comptes-crees.csv`, à côté du script (`$PSScriptRoot`), séparateur `;`, sans ligne `#TYPE`, avec les colonnes Login, Equipe et Action du rapport, sans aucun mot de passe.
- Prédisez : le fichier comptes-crees.csv existe-t-il après le passage en -WhatIf ?
- Après le lancement pour de vrai, copiez le fichier dans le dossier TP9 : `Copy-Item comptes-crees.csv premier-lancement.csv`.
- Relancez le script et prédisez ce qui s'affiche : ce lancement écrase comptes-crees.csv, mais pas premier-lancement.csv.
- Indice : Slides 132 et 121.
- Vous devez voir : les comptes rangés dans les OU Cueillette, Tri et Sechage, puis « déjà présent » pour chaque compte au second lancement, sans erreur rouge. Dans premier-lancement.csv, une ligne par saisonnier, avec vos trois comptes du TP3 en « déjà présent »

### TP9.6 Écrire le rapport en JSON et le relire (20 min)

- Ajoutez à la fin du script l'écriture du rapport dans `rapport-arrivee.json`, à côté du script, sans aucun mot de passe : une ligne par saisonnier, avec le login, l'équipe et l'action. Le fichier vient du dernier lancement : relancez le script, il contient 13 lignes « déjà présent ».
- Lancez le script, puis relisez le fichier dans une variable. Dans rendu.md, écrivez la commande de lecture et ce que donnent le nombre d'éléments et la propriété `Login` du premier.
- Indice : Slides 137 et 138 ; aide-mémoire, lignes « Écrire un rapport en JSON » et « Relire un fichier JSON ».
- Vous devez voir : un fichier rapport-arrivee.json lisible dans le Bloc-notes, accents corrects, et la relecture qui rend les mêmes 13 lignes « déjà présent »

## À remettre

TP9/arrivee.ps1 ; TP9/premier-lancement.csv ; TP9/rapport-arrivee.json ; dans TP9/rendu.md, l'algorithme, les premières lignes de la sortie -WhatIf, le nombre de comptes créés et sautés, la relecture du JSON, vos prédictions.
