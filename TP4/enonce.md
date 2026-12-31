# TP4 — Un dossier par équipe

Durée : 115 min. Fichiers à rendre : TP4/rendu.md, TP4/controle.txt.

## Le cas

Karim Caisse, chef d'entrepôt, a retrouvé les fiches de pesée de la cueillette dans le dossier du tri, et des vidéos remplissent le disque. Chaque équipe doit écrire dans son seul dossier ; tous les saisonniers lisent le dossier Consignes, sans pouvoir le modifier. Le dossier de la cueillette reçoit un quota de 1 Mo pour l'essai, et les fichiers vidéo sont refusés partout.

## Étapes

### TP4.1 Créer et partager l'arborescence des dossiers

- Sur GA-DC01, créez C:\Partages\Recolte avec les sous-dossiers Cueillette, Tri, Sechage et Consignes. Dans Consignes, créez un fichier `consignes.txt` avec une ligne.
- Partagez C:\Partages\Recolte sous le nom `Recolte` : Modifier pour Utilisateurs authentifiés, rien pour « Tout le monde ». Le filtrage se fera en NTFS.
- Indice : Slide 30.
- Vous devez voir : `\\GA-DC01\Recolte` s'ouvre depuis GA-PC01 avec le compte Administrateur du domaine

### TP4.2 Remplir le tableau AGDLP et créer les groupes

- Dans rendu.md, remplissez les lignes Cueillette et Consignes. Un groupe domaine local se nomme `DL_<Dossier>_RW` s'il donne la modification, `DL_<Dossier>_R` s'il donne la lecture.
- Créez dans l'OU Groupes les groupes domaine local des quatre dossiers (Tri et Sechage suivent le modèle de Cueillette), puis ajoutez-y les groupes globaux.
- Indice : Slides 28 et 25.
- Vous devez voir : chaque groupe domaine local apparaît dans une seule ligne de dossier ; dans l'onglet Membres de chaque groupe DL_, les groupes GG_ du tableau, et aucun compte

### TP4.3 Poser les autorisations NTFS

- Sur chaque sous-dossier, désactivez l'héritage en convertissant les autorisations héritées.
- Gardez Administrateurs, Système et « Créateur propriétaire », retirez les autres entrées, puis ajoutez le groupe domaine local du dossier avec son autorisation.
- Indice : Slide 30.
- Vous devez voir : dans l'onglet Sécurité de Cueillette, Administrateurs, Système, « Créateur propriétaire » et vos groupes DL_ seulement

### TP4.4 Installer en PowerShell le service des quotas et filtres

- Trouvez le nom du Gestionnaire de ressources du serveur de fichiers (FSRM) avec `Get-WindowsFeature -Name *Resource*`, puis installez-le en PowerShell avec ses outils de gestion.
- Indice : Slides 31 et 8 ; aide-mémoire, ligne « Installer FSRM ».
- Vous devez voir : le service FS-Resource-Manager marqué comme installé

### TP4.5 Poser le quota et le filtre de fichiers

- Posez un quota strict de 1 Mo sur C:\Partages\Recolte\Cueillette.
- Créez le groupe de fichiers `Films-Recolte` (*.mp4 et *.mkv), puis un filtre actif sur C:\Partages\Recolte avec ce groupe.
- Indice : Slides 31 et 33 ; aide-mémoire, lignes « Poser un quota » et « Créer un filtre de fichiers ».
- Vous devez voir : le quota et le filtre dans la console FSRM (Gestionnaire de serveur, Outils)

### TP4.6 Tester depuis le poste

- Prédisez le résultat des trois essais de rendu.md.
- Sur GA-PC01, ouvrez une session avec le saisonnier de la cueillette. Écrivez un fichier dans Cueillette, dans Tri et dans Consignes.
- Dans Cueillette, copiez un fichier de plus de 1 Mo (par exemple `C:\Windows\System32\shell32.dll`), puis enregistrez un fichier `essai.mkv`.
- Expliquez dans rendu.md un des refus.
- Indice : Slide 28 : fermez puis rouvrez la session si un droit manque ; aide-mémoire, ligne « Ouvrir une session de saisonnier ».
- Vous devez voir : écriture permise dans Cueillette, accès refusé dans Tri, lecture seule dans Consignes, et un refus pour le fichier trop gros et pour `essai.mkv`

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 4`, puis faites votre commit `TP4` (README, « Rendre un TP »).
