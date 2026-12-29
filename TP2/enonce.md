# TP2 — Le réseau du domaine

Durée : 115 min. Fichiers à rendre : TP2/rendu.md, TP2/controle.txt.

## Le cas

Le domaine existe, mais les noms ne se résolvent que dans un sens et chaque poste a besoin d'une adresse saisie à la main. GA-DC01 prend en charge les noms (DNS) et distribue les adresses (DHCP) ; le poste GA-PC01 les reçoit puis rejoint le domaine.

## Étapes

### TP2.1 Ajouter un redirecteur (10 min)

- Sur GA-DC01, ajoutez 10.10.10.1 comme redirecteur du serveur DNS : sans lui, le serveur ne trouve aucun nom d'Internet.
- Testez avec `nslookup microsoft.com`. Sans réponse, prenez à la place le serveur DNS de votre PC hôte (`ipconfig /all`, ligne « Serveurs DNS ») avec `Set-DnsServerForwarder -IPAddress <adresse>`.
- Indice : Slide 16 ; aide-mémoire, ligne « Ajouter un redirecteur ».
- Vous devez voir : 10.10.10.1 (ou le DNS de votre PC hôte) dans la sortie de `Get-DnsServerForwarder`, et une adresse pour microsoft.com

### TP2.2 Lancer l'installation du poste, installer Git et cloner son dépôt (20 min)

- Créez la VM GA-PC01 (4 Go de RAM, disque de 64 Go, carte sur `lab-grandarome`) et lancez l'installation de Windows 11 Entreprise en français (https://www.microsoft.com/en-us/evalcenter/download-windows-11-enterprise). Si elle attend le réseau ou un compte, laissez-la : vous la finirez à l'étape 6.
- Sur un PC de 8 Go, fermez les autres applications.
- Sur GA-DC01, installez Git pour Windows (git-scm.com), donnez-lui votre nom et votre adresse, puis clonez votre dépôt dans `C:\depot`. Ouvrez `C:\depot\guide-tp.html` avec Edge et choisissez le dossier `C:\depot` : cette page vous guide et remplit vos rendu.md.
- Dans PowerShell en administrateur, tapez `cd C:\depot`, puis `.\verifier.ps1 1`. Corrigez ce qui est « À REVOIR », relancez, puis faites commit et push avec le message `TP1`.
- Indice : Aide-mémoire, lignes « Installer Windows 11 dans une VM », « Configurer Git », « Cloner », « Commit », « Push » et « Récupérer les changements ».
- Vous devez voir : l'installation de Windows 11 qui tourne, et le fichier TP1/controle.txt sur la page GitHub de votre dépôt

### TP2.3 Créer la zone inversée et le PTR du serveur (15 min)

- Créez en PowerShell la zone inversée du réseau 10.10.10.0/24, intégrée à Active Directory.
- Ajoutez le PTR de GA-DC01 : son enregistrement A existe déjà.
- Indice : Slides 15 et 16 ; aide-mémoire, lignes « Créer une zone inversée » et « Ajouter un PTR ».
- Vous devez voir : `nslookup 10.10.10.10` répond avec le nom GA-DC01

### TP2.4 Installer et autoriser le DHCP en PowerShell (15 min)

- Installez le rôle DHCP avec ses outils de gestion, puis autorisez GA-DC01 dans Active Directory.
- Indice : Slide 20 ; aide-mémoire, ligne « Installer et autoriser le DHCP ».
- Vous devez voir : le serveur dans la liste des serveurs DHCP autorisés de la console DHCP (clic droit sur DHCP, Gérer les serveurs autorisés)

### TP2.5 Créer l'étendue, l'exclusion et les options (20 min)

- Créez l'étendue du tableau de rendu.md, puis sa plage d'exclusion, puis ses trois options (une seule commande suffit pour les trois).
- Indice : Slides 18 et 20 ; aide-mémoire, lignes « Créer une étendue », « Exclure des adresses » et « Régler les options ».
- Vous devez voir : l'étendue active dans la console DHCP, avec sa plage d'exclusion et ses trois options

### TP2.6 Installer le poste client et lui réserver son adresse (25 min)

- Terminez l'installation de GA-PC01 avec un compte local, en laissant la carte réseau en configuration automatique.
- Prédisez : le poste peut-il recevoir une adresse de la plage d'exclusion ? Vérifiez avec `ipconfig /all`.
- Notez l'adresse physique (MAC) de la carte. Sur GA-DC01, réservez au poste l'adresse donnée dans rendu.md. Sur GA-PC01, lancez `ipconfig /release`, puis `ipconfig /renew`.
- Indice : Slides 20 et 21 ; aide-mémoire, lignes « Réserver une adresse » et « Windows 11 bloqué au réseau ».
- Vous devez voir : dans `ipconfig /all`, l'adresse réservée, 10.10.10.10 comme serveur DHCP et comme serveur DNS

### TP2.7 Joindre le poste au domaine (10 min)

- Renommez le poste GA-PC01 et redémarrez, puis joignez-le à grandarome.internal avec le compte Administrateur du domaine.
- Indice : Slide 21 ; aide-mémoire, ligne « Renommer un poste ».
- Vous devez voir : l'objet GA-PC01 dans le conteneur Computers de la console « Utilisateurs et ordinateurs Active Directory »

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 2`, puis faites votre commit `TP2` (README, « Rendre un TP »).
