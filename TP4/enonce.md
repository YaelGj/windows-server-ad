# TP4 — Un dossier par équipe

Durée : 115 min. Rendu : TP4/rendu.md.

## Le cas

Karim Caisse, chef d'entrepôt, a retrouvé les fiches de pesée de la cueillette dans le dossier du tri, et des vidéos remplissent le disque. Chaque équipe doit écrire dans son seul dossier ; tous les saisonniers lisent le dossier Consignes, sans pouvoir le modifier. Le dossier de la cueillette reçoit un quota de 1 Mo pour l'essai, et les fichiers vidéo sont refusés partout.

## Données de départ

- TP4/rendu.md

## Étapes

### TP4.1 Créer et partager l'arborescence des dossiers (20 min)

- Sur GA-DC01, créez C:\Partages\Recolte avec les sous-dossiers Cueillette, Tri, Sechage et Consignes.
- Partagez C:\Partages\Recolte sous le nom `Recolte`. Le partage laisse passer, NTFS filtre : donnez Modifier à Utilisateurs authentifiés, et retirez « Tout le monde » s'il figure dans les autorisations du partage.
- Écrivez dans rendu.md les autorisations que vous avez données au partage.
- Indice : Slides 50 et 57.
- Vous devez voir : `\\GA-DC01\Recolte` s'ouvre depuis GA-PC01 avec le compte Administrateur du domaine

### TP4.2 Remplir le tableau AGDLP et créer les groupes (35 min)

- Dans rendu.md, une ligne par dossier (quatre lignes) : le ou les groupes globaux, le groupe domaine local, l'autorisation NTFS.
- Nommez le groupe domaine local DL_<Dossier>_RW si l'accès est en modification et DL_<Dossier>_R s'il est en lecture.
- Créez les groupes du tableau dans l'OU Groupes, étendue domaine local, et ajoutez-y les groupes globaux.
- Indice : Slides 54, 56 et 41.
- Vous devez voir : chaque groupe domaine local apparaît dans une seule ligne de dossier ; dans l'onglet Membres de chaque groupe DL_, les groupes GG_ du tableau, et aucun compte

### TP4.3 Poser les autorisations NTFS (20 min)

- Sur chaque sous-dossier, désactivez l'héritage en convertissant les autorisations héritées en autorisations explicites.
- Retirez ensuite toute entrée héritée, sauf Administrateurs, SYSTEM et « Créateur propriétaire » : Utilisateurs, et « Utilisateurs authentifiés » s'il apparaît.
- Ajoutez les groupes domaine local du tableau.
- Écrivez dans rendu.md la liste de l'onglet Sécurité de chaque sous-dossier.
- Indice : Slides 52 et 53.
- Vous devez voir : dans l'onglet Sécurité de Cueillette, Administrateurs, SYSTEM, « Créateur propriétaire » et vos groupes DL_ seulement

### TP4.4 Installer en PowerShell le service des quotas et filtres (10 min)

- Cherchez le nom exact du Gestionnaire de ressources du serveur de fichiers (FSRM) avec `Get-WindowsFeature -Name *Resource*`, puis installez-le en PowerShell avec ses outils de gestion.
- Collez dans rendu.md la sortie de `Get-WindowsFeature` pour ce service.
- Indice : Slides 60 et 12 ; aide-mémoire, ligne « Installer FSRM ».
- Vous devez voir : le service FS-Resource-Manager marqué comme installé

### TP4.5 Poser le quota et le filtre de fichiers (15 min)

- Posez un quota strict de 1 Mo sur C:\Partages\Recolte\Cueillette.
- Créez le groupe de fichiers `Films-Recolte` (*.mp4 et *.mkv), puis un filtre de fichiers actif sur C:\Partages\Recolte avec ce groupe.
- Écrivez dans rendu.md les commandes que vous avez tapées.
- Indice : Slides 61, 62 et 64 ; aide-mémoire, lignes « Poser un quota » et « Créer un filtre de fichiers ».
- Vous devez voir : le quota et le filtre dans la console FSRM (Gestionnaire de serveur, Outils)

### TP4.6 Tester depuis le poste (15 min)

- Sur GA-PC01, ouvrez une session avec un saisonnier de la cueillette ; essayez d'écrire dans Cueillette, dans Tri et dans Consignes.
- Dans Cueillette, essayez de copier un fichier de plus de 1 Mo (par exemple `shell32.dll`, dans `C:\Windows\System32`), puis d'enregistrer un fichier nommé `essai.mkv`.
- Prédisez le résultat de chaque essai avant de le faire. Dans le tableau, un mot suffit (permise, refusée, lecture seule) : le texte du message de Windows n'est pas demandé.
- Indice : Slide 58 : fermez puis rouvrez la session si un droit manque.
- Vous devez voir : écriture permise dans Cueillette, accès refusé dans Tri, lecture seule dans Consignes, et un refus pour le fichier trop gros et pour `essai.mkv`

## À remettre

Le tableau AGDLP. Les autorisations du partage. Pour chaque sous-dossier, la liste de l'onglet Sécurité (en texte). La sortie de `Get-WindowsFeature` pour FSRM. Les commandes du quota et du filtre. Les résultats des cinq essais de l'étape 6, avec vos prédictions.
