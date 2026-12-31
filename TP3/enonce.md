# TP3 — Les comptes des saisonniers

Durée : 90 min. Fichiers à rendre : TP3/rendu.md, TP3/controle.txt.

## Le cas

Trois premiers saisonniers arrivent. Vous préparez l'arborescence d'OU, leurs comptes et leurs groupes, et vous retrouvez les dégâts de Léo.

## Étapes

### TP3.1 Créer les OU et y ranger le poste

- Créez l'OU GrandArome, et dessous Saisonniers (avec Cueillette, Tri, Sechage), Groupes et Postes.
- Déplacez GA-PC01 de Computers dans Postes.
- Écrivez dans rendu.md à quoi sert chacune des trois OU sous GrandArome.
- Indice : Slide 24 ; aide-mémoire, lignes « Créer une OU » et « Déplacer un objet ».
- Vous devez voir : l'arborescence dans la console et GA-PC01 dans Postes

### TP3.2 Créer les comptes des saisonniers

- Créez les trois saisonniers de rendu.md dans l'OU de leur équipe, avec un mot de passe initial différent pour chacun et le changement obligatoire.
- Indice : Slides 23 et 26 ; aide-mémoire, ligne « Créer un compte ».
- Vous devez voir : les trois comptes dans l'OU de leur équipe

### TP3.3 Créer les groupes et y ranger les comptes

- Créez dans l'OU Groupes les groupes globaux de sécurité GG_Cueillette, GG_Tri et GG_Sechage, puis mettez chaque saisonnier dans celui de son équipe.
- Indice : Slides 25 et 26 ; aide-mémoire, lignes « Créer un groupe » et « Ajouter ou retirer un membre ».
- Vous devez voir : dans l'onglet « Membre de » de chaque saisonnier, son groupe d'équipe et « Utilisateurs du domaine »

### TP3.4 Recréer les comptes de Léo avec le script fourni

- Sur GA-DC01, dans PowerShell en administrateur, tapez `cd C:\depot\TP3`, puis `.\saison-precedente.ps1`.
- Indice : Aide-mémoire, ligne « Verbe-Nom ».
- Vous devez voir : l'OU SaisonPrecedente sous GrandArome, avec sept comptes

### TP3.5 Retrouver les erreurs de Léo

- Relisez les premières lignes du script et ouvrez « Admins du domaine ». Écrivez dans rendu.md ce qui est dangereux.
- Retirez du groupe tous les comptes sauf Administrateur.
- Sur chaque compte de Léo, cochez le changement de mot de passe obligatoire. Ne désactivez aucun compte : c'est le travail du TP10.
- Indice : Slide 25 ; aide-mémoire, ligne « Ajouter ou retirer un membre ».
- Vous devez voir : « Admins du domaine » ne contient plus que Administrateur

### TP3.6 Ouvrir une session de saisonnier sur le poste

- Prédisez : le groupe d'équipe d'un saisonnier apparaît-il dans la liste de `whoami /groups` ?
- Sur GA-PC01, menu Affichage, décochez « Session étendue » : un saisonnier n'a pas le droit de l'utiliser. Ouvrez une session avec l'un des trois saisonniers, changez le mot de passe demandé, puis tapez la commande.
- Indice : Slides 25 et 30 ; aide-mémoire, lignes « Ouvrir une session de saisonnier » et « whoami /groups ».
- Vous devez voir : `grandarome\<login>` et votre groupe GG_ dans la liste

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 3`, puis faites votre commit `TP3` (README, « Rendre un TP »).
