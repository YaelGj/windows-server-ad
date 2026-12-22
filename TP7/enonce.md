# TP7 — Le premier script

Durée : 90 min. Rendu : TP7/fiche-equipe.ps1, TP7/rendu.md.

## Le cas

Karim Caisse veut savoir, chaque jour de récolte, qui est dans son équipe. Vous écrivez un script qui affiche la fiche d'une équipe.

## Données de départ

- TP7/fiche-equipe.ps1
- TP7/rendu.md

## Étapes

### TP7.1 Écrire l'algorithme en français (15 min)

- Dans rendu.md, écrivez les phrases de l'algorithme de la fiche d'équipe.
- Indice : Slide 103.
- Vous devez voir : quatre à six phrases, une action par phrase

### TP7.2 Créer le script et le lancer (15 min)

- Ouvrez le squelette dans l'ISE, recopiez vos phrases en commentaires, lancez-le.
- Prédisez : ce même script se lancerait-il dans Windows PowerShell 5.1 sur GA-PC01 (Windows 11) ?
- Indice : Slides 101 et 102.
- Vous devez voir : le script s'exécute sans erreur de stratégie d'exécution

### TP7.3 Ranger les valeurs dans des variables (20 min)

- Complétez les `TODO` : le nom de l'équipe, le nom du groupe construit à partir de l'équipe, les membres du groupe.
- Indice : Slides 105 et 108.
- Vous devez voir : `$membres.Count` égal au nombre de saisonniers de l'équipe

### TP7.4 Afficher un résumé lisible (15 min)

- Affichez une phrase avec le nom de l'équipe et le nombre de membres, puis la liste des noms.
- Indice : Slide 107.
- Vous devez voir : `L'équipe Cueillette compte 1 saisonnier(s)` (le nombre dépend de vos comptes), puis les noms

### TP7.5 Passer l'équipe en paramètre (15 min)

- Ajoutez un paramètre `-Equipe`, avec Cueillette par défaut ; lancez le script pour les trois équipes.
- `param` est la première instruction du script ; des commentaires peuvent le précéder.
- Indice : Slide 109.
- Vous devez voir : trois fiches différentes

### TP7.6 Lire et corriger une erreur (10 min)

- Lancez le script avec `-Equipe Torrefaction`.
- Prédisez : la phrase de résumé s'affiche-t-elle quand même après l'erreur ?
- Recopiez dans rendu.md la ligne qui dit la cause de l'erreur.
- Indice : Slide 110.
- Vous devez voir : un message en rouge qui cite GG_Torrefaction

## À remettre

TP7/fiche-equipe.ps1 ; dans TP7/rendu.md, l'algorithme, la sortie des trois appels de l'étape 5, la ligne d'erreur de l'étape 6, vos deux prédictions.
