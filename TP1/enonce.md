# TP1 — Le premier contrôleur de domaine

Durée : 90 min. Rendu : TP1/rendu.md.

## Le cas

GrandArome n'a pas encore de domaine. Vous installez le serveur GA-DC01 et vous créez la forêt grandarome.internal.

## Données de départ

- TP1/rendu.md
- aide-memoire.pdf

## Étapes

### TP1.1 Installer VirtualBox et créer le réseau du lab (10 min)

- Si ce n'est pas déjà fait, installez VirtualBox ; créez le réseau NAT `lab-grandarome` en 10.10.10.0/24, DHCP désactivé.
- Indice : Aide-mémoire, ligne « Créer un réseau NAT sans DHCP ».
- Vous devez voir : le réseau dans le Gestionnaire de réseau de VirtualBox, onglet Réseaux NAT

### TP1.2 Créer la VM du serveur et installer Windows Server (30 min)

- Créez la VM GA-DC01 avec 4 Go de RAM (2 Go si votre PC a 8 Go), 2 processeurs, un disque dynamique de 50 Go et la carte réseau sur `lab-grandarome`.
- Montez l'ISO de Windows Server 2025 et installez l'édition « Standard Evaluation (expérience de bureau) ».
- Le mot de passe de l'administrateur local devient celui du domaine : notez-le à part, jamais dans le dépôt.
- Une fois Windows installé, dans le menu Périphériques de la fenêtre de la VM, choisissez « Insérer l'image CD des Additions invité », lancez l'installation depuis le lecteur CD, puis redémarrez. Ensuite, menu Périphériques, Presse-papiers partagé, Bidirectionnel : vous pourrez coller dans rendu.md les sorties copiées dans la VM.
- Indice : Aide-mémoire, lignes « Créer une VM » et « Installer les Additions invité ».
- Vous devez voir : le Gestionnaire de serveur ouvert au premier démarrage, et un texte copié sur votre PC qui se colle dans la VM

### TP1.3 Donner une adresse fixe et un nom au serveur (10 min)

- Adresse 10.10.10.10/24, passerelle 10.10.10.1, DNS 127.0.0.1 : dans le Gestionnaire de serveur, Serveur local, cliquez sur l'adresse de la carte Ethernet.
- Donnez le nom GA-DC01 : dans Serveur local, cliquez sur le nom de l'ordinateur, puis redémarrez.
- Indice : Slide 17.
- Vous devez voir : `ipconfig /all` affiche ces valeurs et le nom d'hôte GA-DC01

### TP1.4 Installer le rôle AD DS (10 min)

- Ajoutez le rôle « Services AD DS » avec ses outils de gestion.
- Prédisez : citez une console qui apparaît dans le menu Outils du Gestionnaire de serveur.
- Indice : Slides 11 et 12.
- Vous devez voir : un drapeau jaune dans le Gestionnaire de serveur, qui propose la promotion ; « Utilisateurs et ordinateurs Active Directory » dans le menu Outils

### TP1.5 Promouvoir le serveur en contrôleur de domaine (15 min)

- Nouvelle forêt `grandarome.internal`, nom NetBIOS `GRANDAROME`, mot de passe DSRM noté à part, jamais dans le dépôt.
- Un avertissement sur la délégation DNS apparaît pendant la promotion : c'est normal dans ce lab, continuez.
- Attendez le redémarrage et ouvrez une session `GRANDAROME\Administrateur`.
- Indice : Slides 16 et 17.
- Vous devez voir : `nslookup -type=SRV _ldap._tcp.dc._msdcs.grandarome.internal` répond avec GA-DC01.grandarome.internal

### TP1.6 Prendre un instantané « DC promu » (5 min)

- VM arrêtée ou en marche, prenez un instantané de GA-DC01 nommé « DC promu ». Il vous permettra de revenir à un domaine propre si un TP le casse.
- Indice : Aide-mémoire, ligne « Prendre un instantané ».
- Vous devez voir : « DC promu » dans la liste des instantanés de la VM

### TP1.7 Noter le rendu dans GitHub (10 min)

- Sur votre PC, ouvrez votre dépôt dans le navigateur, éditez TP1/rendu.md avec l'éditeur de GitHub (icône crayon), puis « Commit changes ». Git sera installé dans la VM au TP2.
- Indice : Aide-mémoire, ligne « Modifier un fichier sur GitHub ».
- Vous devez voir : votre rendu.md à jour sur la page de votre dépôt

## À remettre

La RAM et le disque de la VM, et pourquoi. La sortie de `ipconfig /all` (carte du lab). La sortie du `nslookup` de l'étape 5. Le nom de la forêt et le nom NetBIOS. Votre prédiction de l'étape 4 et ce que vous avez vu. Aucun mot de passe : écrivez « mot de passe noté à part ».
