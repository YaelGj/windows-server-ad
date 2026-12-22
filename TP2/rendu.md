# TP2 — Le réseau du domaine

Remplacez chaque TODO par votre réponse. Gardez les titres et les en-têtes de tableau tels quels : la correction s'appuie dessus. Aucun mot de passe dans ce dépôt : écrivez « mot de passe noté à part ».

## Données

Valeurs du lab à utiliser pour le DHCP de GA-DC01 :

| réglage | valeur |
|---|---|
| nom de l'étendue | Lab-GrandArome |
| plage distribuée | 10.10.10.100 à 10.10.10.199 |
| masque | 255.255.255.0 |
| plage d'exclusion | 10.10.10.100 à 10.10.10.104 |
| option 003, routeur | 10.10.10.1 |
| option 006, serveur DNS | 10.10.10.10 |
| option 015, nom de domaine DNS | grandarome.internal |
| adresse réservée à GA-PC01 | 10.10.10.120 |
| redirecteur DNS | 10.10.10.1 |


## TP2.1 Ajouter un redirecteur

Sortie de `Get-DnsServerForwarder`, puis de `nslookup microsoft.com` :

```
TODO(TP2.1-a)
```


## TP2.2 Lancer l'installation du poste, installer Git et cloner son dépôt

Rien à écrire ici : votre commit d'essai est la preuve.


## TP2.3 Créer la zone inversée et le PTR du serveur

Nom de la zone inversée :

TODO(TP2.3-a)

Sortie de `nslookup 10.10.10.10` :

```
TODO(TP2.3-b)
```


## TP2.4 Installer et autoriser le DHCP en PowerShell

Vos deux commandes :

```
TODO(TP2.4-a)
```


## TP2.5 Créer l'étendue, l'exclusion et les options

Commande de l'étendue :

```
TODO(TP2.5-a)
```

Commande de la plage d'exclusion :

```
TODO(TP2.5-b)
```

Commande des trois options :

```
TODO(TP2.5-c)
```


## TP2.6 Installer le poste client et lui réserver son adresse

Votre prédiction : GA-PC01 reçoit-il une adresse de la plage d'exclusion ? Écrivez aussi ce que vous avez vu.

TODO(TP2.6-a)

Sortie utile de `ipconfig /all` sur GA-PC01, avant la réservation :

```
TODO(TP2.6-b)
```

Commande de la réservation (l'adresse physique est celle de votre VM) :

```
TODO(TP2.6-c)
```

Sortie utile de `ipconfig /all` sur GA-PC01, après `ipconfig /release` et `ipconfig /renew` :

```
TODO(TP2.6-d)
```


## TP2.7 Joindre le poste au domaine

Nom complet du poste :

TODO(TP2.7-a)


## Bonus

Vos réponses aux bonus, si vous les faites (aucun point). Une réponse par bonus, précédée de son numéro.

TODO(TP2.B1)
