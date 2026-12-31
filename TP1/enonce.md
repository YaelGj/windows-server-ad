# TP1 — Le premier contrôleur de domaine

Durée : 90 min. Fichiers à rendre : TP1/rendu.md, TP1/controle.txt.

## Le cas

GrandArome n'a pas encore de domaine. Vous installez le serveur GA-DC01 et vous créez la forêt grandarome.internal.

## Étapes

### TP1.1 Activer Hyper-V et créer le réseau du lab

- Envoyez maintenant le lien de votre dépôt avec le formulaire de rendu, dont l'adresse est dans le README.
- Si ce n'est pas déjà fait, activez Hyper-V et redémarrez votre PC. Créez ensuite le réseau NAT `lab-grandarome` en 10.10.10.0/24.
- Indice : Aide-mémoire, lignes « Activer Hyper-V » et « Créer le réseau du lab ».
- Vous devez voir : `lab-grandarome` et 10.10.10.0/24 dans la sortie de `Get-NetNat`

### TP1.2 Créer la VM du serveur et installer Windows Server

- Créez la VM GA-DC01, de génération 2, avec 4 Go de RAM (2 Go si votre PC a 8 Go), 2 processeurs, un disque dynamique de 50 Go et la carte réseau sur `lab-grandarome`.
- Téléchargez l'ISO de Windows Server 2025 en français (https://www.microsoft.com/en-us/evalcenter/download-windows-server-2025) et installez l'édition « Standard Evaluation (expérience utilisateur) ».
- Notez à part le mot de passe de l'administrateur local : il devient celui du domaine.
- Ouvrez la VM en session étendue, pour copier un texte entre votre PC et la VM.
- Indice : Aide-mémoire, lignes « Créer une VM » et « Copier un texte vers la VM ».
- Vous devez voir : le Gestionnaire de serveur ouvert au premier démarrage, et un texte copié sur votre PC qui se colle dans la VM

### TP1.3 Donner une adresse fixe et un nom au serveur

- Dans le Gestionnaire de serveur, Serveur local, donnez au serveur l'adresse 10.10.10.10/24, la passerelle 10.10.10.1 et le DNS 127.0.0.1.
- Au même endroit, donnez-lui le nom GA-DC01, puis redémarrez.
- Indice : Slide 11.
- Vous devez voir : `ipconfig /all` affiche ces valeurs et le nom d'hôte GA-DC01

### TP1.4 Installer le rôle AD DS

- Prédisez : quelle nouvelle console va apparaître dans le menu Outils du Gestionnaire de serveur ?
- Ajoutez le rôle « Services AD DS » avec ses outils de gestion.
- Indice : Slide 8.
- Vous devez voir : un drapeau jaune dans le Gestionnaire de serveur, qui propose la promotion ; « Utilisateurs et ordinateurs Active Directory » dans le menu Outils

### TP1.5 Promouvoir le serveur en contrôleur de domaine

- Créez une nouvelle forêt `grandarome.internal`, nom NetBIOS `GRANDAROME`. Notez à part le mot de passe DSRM.
- L'avertissement sur la délégation DNS est normal dans ce lab, continuez.
- Après le redémarrage, ouvrez une session `GRANDAROME\Administrateur` et lancez la commande `nslookup` ci-dessous. « UnKnown » à la ligne du serveur est normal : le serveur s'interroge lui-même.
- Indice : Slides 10 et 11.
- Vous devez voir : `nslookup -type=SRV _ldap._tcp.dc._msdcs.grandarome.internal` répond avec GA-DC01.grandarome.internal

### TP1.6 Prendre un point de contrôle « DC promu »

- Prenez un point de contrôle de GA-DC01 nommé « DC promu », pour revenir à un domaine propre si un TP le casse.
- Indice : Aide-mémoire, ligne « Prendre un point de contrôle ».
- Vous devez voir : « DC promu » dans la liste des points de contrôle de la VM

### TP1.7 Noter le rendu dans GitHub

- Sur votre PC, ouvrez votre dépôt dans le navigateur, remplissez TP1/rendu.md avec l'icône crayon, puis « Commit changes » avec le message `TP1`.
- La vérification du TP1 se fait au TP2, quand Git est installé sur GA-DC01.
- Indice : Aide-mémoire, ligne « Modifier un fichier sur GitHub ».
- Vous devez voir : votre rendu.md rempli sur la page de votre dépôt
