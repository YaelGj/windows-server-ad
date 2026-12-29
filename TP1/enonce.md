# TP1 — Le premier contrôleur de domaine

Durée : 90 min. Fichiers à rendre : TP1/rendu.md, TP1/controle.txt.

## Le cas

GrandArome n'a pas encore de domaine. Vous installez le serveur GA-DC01 et vous créez la forêt grandarome.internal.

## Étapes

### TP1.1 Installer VirtualBox et créer le réseau du lab (10 min)

- Installez VirtualBox, puis créez le réseau NAT `lab-grandarome` en 10.10.10.0/24, DHCP désactivé.
- Indice : Aide-mémoire, ligne « Créer un réseau NAT sans DHCP ».
- Vous devez voir : le réseau dans le Gestionnaire de réseau de VirtualBox, onglet Réseaux NAT

### TP1.2 Créer la VM du serveur et installer Windows Server (30 min)

- Créez la VM GA-DC01 avec 4 Go de RAM (2 Go si votre PC a 8 Go), 2 processeurs, un disque dynamique de 50 Go et la carte réseau sur `lab-grandarome`.
- Téléchargez l'ISO de Windows Server 2025 en français (https://www.microsoft.com/en-us/evalcenter/download-windows-server-2025) et installez l'édition « Standard Evaluation (expérience de bureau) ».
- Notez à part le mot de passe de l'administrateur local : il devient celui du domaine.
- Installez les Additions invité et activez le presse-papiers partagé, pour copier un texte entre votre PC et la VM.
- Indice : Aide-mémoire, lignes « Créer une VM » et « Installer les Additions invité ».
- Vous devez voir : le Gestionnaire de serveur ouvert au premier démarrage, et un texte copié sur votre PC qui se colle dans la VM

### TP1.3 Donner une adresse fixe et un nom au serveur (10 min)

- Dans le Gestionnaire de serveur, Serveur local, donnez au serveur l'adresse 10.10.10.10/24, la passerelle 10.10.10.1 et le DNS 127.0.0.1.
- Au même endroit, donnez-lui le nom GA-DC01, puis redémarrez.
- Indice : Slide 12.
- Vous devez voir : `ipconfig /all` affiche ces valeurs et le nom d'hôte GA-DC01

### TP1.4 Installer le rôle AD DS (10 min)

- Prédisez : quelle nouvelle console va apparaître dans le menu Outils du Gestionnaire de serveur ?
- Ajoutez le rôle « Services AD DS » avec ses outils de gestion.
- Indice : Slides 8 et 9.
- Vous devez voir : un drapeau jaune dans le Gestionnaire de serveur, qui propose la promotion ; « Utilisateurs et ordinateurs Active Directory » dans le menu Outils

### TP1.5 Promouvoir le serveur en contrôleur de domaine (15 min)

- Créez une nouvelle forêt `grandarome.internal`, nom NetBIOS `GRANDAROME`. Notez à part le mot de passe DSRM.
- L'avertissement sur la délégation DNS est normal dans ce lab, continuez.
- Après le redémarrage, ouvrez une session `GRANDAROME\Administrateur` et lancez la commande `nslookup` ci-dessous. « UnKnown » à la ligne du serveur est normal avant le TP2.
- Indice : Slides 11 et 12.
- Vous devez voir : `nslookup -type=SRV _ldap._tcp.dc._msdcs.grandarome.internal` répond avec GA-DC01.grandarome.internal

### TP1.6 Prendre un instantané « DC promu » (5 min)

- Prenez un instantané de GA-DC01 nommé « DC promu », pour revenir à un domaine propre si un TP le casse.
- Indice : Aide-mémoire, ligne « Prendre un instantané ».
- Vous devez voir : « DC promu » dans la liste des instantanés de la VM

### TP1.7 Noter le rendu dans GitHub (10 min)

- Sur votre PC, ouvrez votre dépôt dans le navigateur, remplissez TP1/rendu.md avec l'icône crayon, puis « Commit changes » avec le message `TP1`.
- La vérification du TP1 se fait au TP2, quand Git est installé sur GA-DC01.
- Indice : Aide-mémoire, ligne « Modifier un fichier sur GitHub ».
- Vous devez voir : votre rendu.md rempli sur la page de votre dépôt
