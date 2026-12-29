# TP10 — La fin de la saison

Durée : 130 min. Fichiers à rendre : TP10/fin-saison.ps1, TP10/rapport-final.csv, TP10/rendu.md, TP10/controle.txt.

## Le cas

La récolte est finie pour les équipes Cueillette et Sechage ; le tri continue. Il faut fermer les comptes dont le contrat est fini, ceux de la saison précédente encore ouverts, et le compte de Gérard. Odile Grain veut un rapport qui prouve chaque fermeture.

## Étapes

### TP10.1 Écrire l'algorithme du départ (15 min)

- Dans rendu.md, écrivez une phrase par action pour un compte à fermer : le désactiver, le retirer de son groupe d'équipe, le déplacer dans l'OU Anciens. Justifiez la place de la première et de la dernière.
- Indice : Slide 83.
- Vous devez voir : trois actions, et la raison de leur ordre

### TP10.2 Repartir du rapport du TP8 (15 min)

- Remplissez `$aFermer` avec les saisonniers de TP9/arrivees.csv dont le contrat est fini, puis avec les comptes encore actifs de l'OU SaisonPrecedente qui sont « à désactiver » ou « inconnu des RH ».
- Chaque élément porte `Login` (construit comme au TP9), `Statut` (`contrat fini`, `à désactiver` ou `inconnu des RH`) et `Equipe` (vide pour un compte de SaisonPrecedente).
- La date du cas est maintenant le 01/08/2027 : certains statuts du TP8 changent.
- Indice : Votre script du TP8.
- Vous devez voir : les comptes de la cueillette et du séchage, les comptes restants de Léo et celui de Gérard ; aucun compte du tri de la saison en cours

### TP10.3 Désactiver en mode -WhatIf (20 min)

- Désactivez chaque compte de la liste, puis lancez le script avec `-WhatIf`.
- Indice : Slides 80 et 83.
- Vous devez voir : un message WhatIf par compte, et aucun compte désactivé dans la console

### TP10.4 Retirer les comptes de leurs groupes (20 min)

- Retirez chaque compte de son groupe d'équipe, seulement si `Equipe` est remplie. Ajoutez `-Confirm:$false` pour éviter une question par compte, puis relancez avec `-WhatIf`.
- Indice : Slide 83.
- Vous devez voir : un message WhatIf de retrait par compte qui a un groupe d'équipe

### TP10.5 Déplacer les comptes dans l'OU Anciens (20 min)

- Créez l'OU Anciens sous GrandArome dans la console, ajoutez le déplacement au script, puis relancez avec `-WhatIf`.
- Indice : Slide 83.
- Vous devez voir : un message WhatIf de déplacement par compte

### TP10.6 Lancer pour de vrai et vérifier (20 min)

- Prédisez : combien de comptes resteront actifs dans l'OU Saisonniers ?
- Complétez l'export de l'étape 7, relisez la sortie -WhatIf, puis lancez le script pour de vrai. Vérifiez votre prédiction avec une commande du TP6.
- Indice : Slide 80.
- Vous devez voir : seuls les saisonniers du tri restent actifs ; les comptes fermés sont dans Anciens, désactivés

### TP10.7 Écrire le rapport final (20 min)

- Le rapport va dans TP10/rapport-final.csv. Le script l'écrit pendant le lancement de l'étape 6 : ne le relancez pas, il trouverait une liste différente.
- Dans rendu.md, comparez le temps passé à la main au TP3 pour trois comptes et le temps du script pour toute la liste.
- Indice : Slide 74.
- Vous devez voir : une ligne par compte fermé, dont celle de Gérard, avec le résultat `fait`

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 10`, puis faites votre commit `TP10` (README, « Rendre un TP »).
