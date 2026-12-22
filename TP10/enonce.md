# TP10 — La fin de la saison

Durée : 130 min. Rendu : TP10/fin-saison.ps1, TP10/rapport-final.csv, TP10/rendu.md.

## Le cas

La récolte est finie pour les équipes Cueillette et Sechage ; le tri continue. Il faut fermer les comptes dont le contrat est fini, ceux de la saison précédente encore ouverts, et le compte de Gérard. Odile Grain veut un rapport qui prouve chaque fermeture.

## Données de départ

- TP10/fin-saison.ps1
- TP10/rendu.md

## Étapes

### TP10.1 Écrire l'algorithme du départ (15 min)

- Dans rendu.md, une phrase par action pour un compte à fermer, dans l'ordre : désactiver, retirer des groupes d'équipe, déplacer dans l'OU Anciens.
- On désactive d'abord, pour couper l'accès tout de suite. Le déplacement vient en dernier, car il change le nom distinctif du compte.
- Indice : Slide 136.
- Vous devez voir : l'ordre justifié en une phrase

### TP10.2 Repartir du rapport du TP8 (15 min)

- Reprenez la logique du TP8 pour obtenir la liste des comptes « à désactiver » et « inconnu des RH », sur les deux listes des RH et les deux OU.
- La date du cas du TP10 (01/08/2027) remplace celle du TP8 : certains statuts changent.
- Indice : Votre script du TP8.
- Vous devez voir : les comptes de la cueillette et du séchage, les comptes restants de Léo et celui de Gérard ; aucun compte du tri de la saison en cours

### TP10.3 Désactiver en mode -WhatIf (20 min)

- Pour chaque compte de la liste, `Disable-ADAccount` ; le squelette a le même en-tête qu'au TP9 : lancez le script avec `-WhatIf`.
- Recopiez dans rendu.md les premières lignes de la sortie.
- Indice : Slides 132 et 136.
- Vous devez voir : un message WhatIf par compte, et aucun compte désactivé dans la console

### TP10.4 Retirer les comptes de leurs groupes (20 min)

- Retirez chaque compte de son groupe d'équipe avec `Remove-ADGroupMember … -Confirm:$false`, en -WhatIf.
- Indice : Slide 131.
- Vous devez voir : un message WhatIf de retrait par compte qui a un groupe d'équipe

### TP10.5 Déplacer les comptes dans l'OU Anciens (20 min)

- Créez l'OU Anciens sous GrandArome ; ajoutez le déplacement, en -WhatIf.
- Indice : Slide 136.
- Vous devez voir : un message WhatIf de déplacement par compte

### TP10.6 Lancer pour de vrai et vérifier (20 min)

- Relisez la sortie -WhatIf (le rapport CSV n'est pas écrit en simulation), puis lancez sans ; `-Confirm:$false` évite une question par compte au retrait des groupes.
- Prédisez : combien de comptes restent actifs dans l'OU Saisonniers ? Vérifiez avec une commande du TP6.
- Indice : Slide 132.
- Vous devez voir : seuls les saisonniers du tri restent actifs ; les comptes fermés sont dans Anciens, désactivés

### TP10.7 Écrire le rapport final (20 min)

- Exportez TP10/rapport-final.csv (login, statut de départ, action, résultat).
- Dans rendu.md, comparez le temps passé à la main au TP3 pour trois comptes et le temps du script pour toute la liste.
- Indice : Slide 121.
- Vous devez voir : une ligne par compte fermé, dont celle de Gérard

## À remettre

TP10/fin-saison.ps1 ; TP10/rapport-final.csv ; dans TP10/rendu.md, l'algorithme, la sortie -WhatIf (premières lignes), le nombre de comptes fermés, votre prédiction de l'étape 6, la comparaison de l'étape 7.
