# TP3 — Les comptes des saisonniers

Durée : 90 min. Rendu : TP3/rendu.md.

## Le cas

Trois premiers saisonniers arrivent. Vous préparez l'arborescence d'OU, leurs comptes et leurs groupes, et vous retrouvez les dégâts de Léo.

## Données de départ

- TP3/rendu.md
- TP3/saison-precedente.ps1

## Étapes

### TP3.1 Créer les OU et y ranger le poste (15 min)

- Créez l'OU GrandArome, et dessous Saisonniers (avec Cueillette, Tri, Sechage), Groupes, Postes ; déplacez GA-PC01 de Computers dans Postes.
- Dans rendu.md, écrivez l'arborescence, puis une ligne « - Nom de l'OU : la raison » pour Saisonniers, Groupes et Postes.
- Indice : Slide 39 ; aide-mémoire, lignes « Créer une OU » et « Déplacer un objet ».
- Vous devez voir : l'arborescence dans la console et GA-PC01 dans Postes

### TP3.2 Créer les comptes des saisonniers (15 min)

- Créez les trois saisonniers de rendu.md dans l'OU de leur équipe, avec la convention de nom, un mot de passe initial différent pour chacun et le changement obligatoire.
- Remplissez le tableau de rendu.md.
- Indice : Slides 37, 44 et 46 ; aide-mémoire, ligne « Créer un compte ».
- Vous devez voir : les trois comptes dans l'OU de leur équipe

### TP3.3 Créer les groupes et y ranger les comptes (15 min)

- Créez les groupes globaux de sécurité GG_Cueillette, GG_Tri, GG_Sechage dans l'OU Groupes et mettez-y les saisonniers.
- Remplissez le tableau de rendu.md.
- Indice : Slides 40 et 41 ; aide-mémoire, lignes « Créer un groupe » et « Ajouter ou retirer un membre ».
- Vous devez voir : dans l'onglet « Membre de » de chaque saisonnier, son groupe d'équipe et « Utilisateurs du domaine »

### TP3.4 Recréer les comptes de Léo avec le script fourni (10 min)

- Sur GA-DC01, ouvrez PowerShell en administrateur, tapez `cd C:\depot\TP3` puis `.\saison-precedente.ps1` (le `.\` veut dire « dans le dossier courant »).
- Indice : Aide-mémoire, ligne « Verbe-Nom ».
- Vous devez voir : l'OU SaisonPrecedente sous GrandArome, avec sept comptes

### TP3.5 Retrouver les erreurs de Léo (20 min)

- Notez les membres de « Admins du domaine » après le script et avant tout retrait, avec leurs noms affichés dans la console. Retirez-en tous les comptes sauf Administrateur ; notez les membres restants. L'ordre des noms n'a pas d'importance.
- Sur chaque compte de Léo, cochez le changement de mot de passe obligatoire. Ne désactivez aucun compte vous-même : le script en désactive déjà deux ; la fermeture des comptes partis sera automatisée au TP10.
- Indice : Slide 43 ; aide-mémoire, ligne « Ajouter ou retirer un membre ».
- Vous devez voir : « Admins du domaine » ne contient plus que Administrateur

### TP3.6 Ouvrir une session de saisonnier sur le poste (15 min)

- Sur GA-PC01, ouvrez une session avec l'un des trois saisonniers et changez le mot de passe demandé.
- Tapez `whoami` (votre compte) puis `whoami /groups` (la liste de vos groupes).
- Prédisez : le groupe d'équipe apparaît-il dans la liste ?
- Indice : Slides 40 et 58 ; aide-mémoire, ligne « whoami /groups ».
- Vous devez voir : `grandarome\<login>` et votre groupe GG_ dans la liste

## À remettre

L'arborescence d'OU en texte, avec la raison de chaque OU. Le tableau des trois comptes (login, UPN, OU). Le groupe de chaque saisonnier. Les membres de « Admins du domaine » avant et après l'étape 5. La sortie de `whoami /groups` (lignes du domaine).
