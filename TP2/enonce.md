# TP2 — Le réseau du domaine

Durée : 115 min. Rendu : TP2/rendu.md.

## Le cas

Le domaine existe, mais les noms ne se résolvent que dans un sens et chaque poste a besoin d'une adresse saisie à la main. GA-DC01 prend en charge les noms (DNS) et distribue les adresses (DHCP) ; le poste GA-PC01 les reçoit puis rejoint le domaine.

## Données de départ

- TP2/rendu.md

## Étapes

### TP2.1 Ajouter un redirecteur (10 min)

- Sur GA-DC01, ajoutez la passerelle du réseau NAT, 10.10.10.1, comme redirecteur du serveur DNS : sans lui, GA-DC01 ne trouve aucun nom d'Internet et ne peut pas télécharger Git à l'étape 2.
- Lisez la liste des redirecteurs, puis testez avec `nslookup microsoft.com`. Collez les deux sorties dans rendu.md.
- Si le test ne répond pas, repli : remplacez ce redirecteur par le serveur DNS que `ipconfig /all` affiche sur votre PC hôte (ligne « Serveurs DNS »).
- Indice : Slide 24 ; aide-mémoire, ligne « Ajouter un redirecteur ».
- Vous devez voir : 10.10.10.1 (ou le DNS de votre PC hôte) dans la sortie de `Get-DnsServerForwarder`, et une adresse pour microsoft.com

### TP2.2 Lancer l'installation du poste, installer Git et cloner son dépôt (20 min)

- Commencez par créer la VM GA-PC01 (4 Go, disque de 64 Go, carte sur `lab-grandarome`) et lancez l'installation de Windows 11 Entreprise : elle tourne seule pendant les étapes suivantes. Ne saisissez aucune adresse sur ce poste. Si l'installation attend le réseau ou un compte, laissez-la en attente : vous la finirez à l'étape 6.
- Sur un PC de 8 Go, fermez les autres applications pendant l'installation de GA-PC01. Une fois Windows 11 installé, VM arrêtée, vous pouvez réduire sa RAM si le PC ralentit.
- Sur GA-DC01, installez Git pour Windows (git-scm.com).
- Donnez votre nom et votre adresse à Git (`git config --global user.name "…"` et `git config --global user.email "…"`, sans quoi le commit échoue).
- Clonez votre dépôt dans `C:\depot` ; faites un commit et un push d'essai.
- Indice : Aide-mémoire, lignes « Installer Windows 11 dans une VM », « Configurer Git », « Cloner », « Commit » et « Push ».
- Vous devez voir : l'installation de Windows 11 qui tourne dans la VM, et votre commit d'essai sur la page GitHub de votre dépôt

### TP2.3 Créer la zone inversée et le PTR du serveur (15 min)

- Sur GA-DC01, créez en PowerShell la zone inversée du réseau 10.10.10.0/24, intégrée à Active Directory (`-ReplicationScope Forest`, comme sur la slide).
- Ajoutez le PTR de GA-DC01 : l'enregistrement A du serveur existe déjà, il manque son PTR. Le nom du PTR est le dernier nombre de l'adresse : suivez la ligne « Ajouter un PTR » de l'aide-mémoire.
- Écrivez dans rendu.md le nom de la zone et la sortie de `nslookup 10.10.10.10`.
- Indice : Slides 21, 23 et 25 ; aide-mémoire, lignes « Créer une zone inversée » et « Ajouter un PTR ».
- Vous devez voir : `nslookup 10.10.10.10` répond avec le nom GA-DC01

### TP2.4 Installer et autoriser le DHCP en PowerShell (15 min)

- Installez le rôle DHCP avec ses outils de gestion, puis autorisez le serveur dans Active Directory (nom GA-DC01.grandarome.internal, adresse 10.10.10.10).
- Écrivez dans rendu.md vos deux commandes.
- Indice : Slides 29 et 30 ; aide-mémoire, ligne « Installer et autoriser le DHCP ».
- Vous devez voir : le serveur dans la liste des serveurs DHCP autorisés de la console DHCP (clic droit sur DHCP, Gérer les serveurs autorisés)

### TP2.5 Créer l'étendue, l'exclusion et les options (20 min)

- Créez l'étendue donnée dans le tableau de rendu.md, puis la plage d'exclusion, puis les options routeur, serveur DNS et nom de domaine.
- Écrivez dans rendu.md trois commandes, une dans chacun des trois blocs : celle de l'étendue, celle de la plage d'exclusion et celle des trois options (une seule commande règle les trois options).
- Indice : Slides 27, 28 et 30 ; aide-mémoire, lignes « Créer une étendue », « Exclure des adresses » et « Régler les options ».
- Vous devez voir : l'étendue active dans la console DHCP, avec sa plage d'exclusion et ses trois options

### TP2.6 Installer le poste client et lui réserver son adresse (25 min)

- Terminez l'installation de GA-PC01 : créez un compte local, laissez la carte réseau en configuration automatique, puis installez les Additions invité (aide-mémoire) pour pouvoir coller vos sorties.
- Prédisez : le poste reçoit-il une adresse de la plage d'exclusion (10.10.10.100 à 10.10.10.104) ? Puis lancez `ipconfig /all` sur GA-PC01 et collez les lignes utiles : l'adresse (attendue : une adresse de 10.10.10.105 à 10.10.10.199, le plus souvent 10.10.10.105), le serveur DHCP et les serveurs DNS.
- Notez l'adresse physique (MAC) de la carte, puis, sur GA-DC01, réservez au poste l'adresse donnée dans rendu.md. Sur GA-PC01, `ipconfig /release` puis `ipconfig /renew`, et collez de nouveau les lignes utiles.
- Indice : Slides 31 et 32 ; aide-mémoire, lignes « Réserver une adresse » et « Windows 11 bloqué au réseau ».
- Vous devez voir : dans `ipconfig /all`, l'adresse réservée, 10.10.10.10 comme serveur DHCP et comme serveur DNS

### TP2.7 Joindre le poste au domaine (10 min)

- Renommez le poste GA-PC01 (aide-mémoire, ligne « Renommer un poste ») et redémarrez ; puis joignez-le à grandarome.internal avec le compte Administrateur du domaine.
- Écrivez dans rendu.md le nom complet du poste, lu dans Paramètres, Système, Informations système.
- Indice : Slide 33 ; aide-mémoire, ligne « Renommer un poste ».
- Vous devez voir : l'objet GA-PC01 dans le conteneur Computers de la console « Utilisateurs et ordinateurs Active Directory »

## À remettre

La sortie de `Get-DnsServerForwarder` et celle de `nslookup microsoft.com`. Le nom de la zone inversée et la sortie de `nslookup 10.10.10.10`. Les commandes d'installation et d'autorisation du DHCP, de l'étendue, de l'exclusion, des options et de la réservation. Votre prédiction de l'étape 6 et les deux sorties de `ipconfig /all` de GA-PC01. Le nom complet du poste.
