# TP7 — Le premier script

Durée : 90 min. Fichiers à rendre : TP7/fiche-equipe.ps1, TP7/rendu.md, TP7/controle.txt.

## Le cas

Karim Caisse veut savoir, chaque jour de récolte, qui est dans son équipe. Vous écrivez un script qui affiche la fiche d'une équipe.

## Étapes

### TP7.1 Écrire l'algorithme en français (15 min)

- Ouvrez TP7/fiche-equipe.ps1 dans l'ISE. En haut du script, écrivez en commentaires les phrases de l'algorithme de la fiche d'équipe.
- Indice : Slide 65.
- Vous devez voir : quatre à six commentaires, une action par phrase

### TP7.2 Créer le script et le lancer (15 min)

- Lancez le squelette. Des erreurs rouges qui citent `TODO` sont normales.
- Prédisez : ce script se lancerait-il dans Windows PowerShell 5.1 sur GA-PC01 ? Vérifiez avec `Get-ExecutionPolicy` sur ce poste.
- Indice : Slide 61.
- Vous devez voir : le script s'exécute sans erreur de stratégie d'exécution

### TP7.3 Ranger les valeurs dans des variables (20 min)

- Complétez les `TODO` du nom de l'équipe, du nom du groupe construit à partir de l'équipe et des membres du groupe.
- Indice : Slides 62 et 64.
- Vous devez voir : `$membres.Count` égal au nombre de saisonniers de l'équipe

### TP7.4 Afficher un résumé lisible (15 min)

- Affichez une phrase avec le nom de l'équipe et le nombre de membres, puis la liste des noms.
- Indice : Slide 63.
- Vous devez voir : `L'équipe Cueillette compte 1 saisonnier(s)` (le nombre dépend de vos comptes), puis les noms

### TP7.5 Passer l'équipe en paramètre (15 min)

- Ajoutez un paramètre `-Equipe`, avec Cueillette par défaut, puis lancez le script pour les trois équipes.
- `param` est la première instruction du script ; seuls des commentaires peuvent le précéder.
- Indice : Slide 65.
- Vous devez voir : trois fiches différentes

### TP7.6 Lire et corriger une erreur (10 min)

- Prédisez : avec `-Equipe Torrefaction`, la phrase de résumé s'affiche-t-elle quand même après l'erreur ?
- Lancez le script, puis expliquez dans rendu.md la cause de l'erreur.
- Indice : Slide 66.
- Vous devez voir : un message en rouge qui cite GG_Torrefaction

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 7`, puis faites votre commit `TP7` (README, « Rendre un TP »).
