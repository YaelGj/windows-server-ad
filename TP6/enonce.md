# TP6 — Lire l'annuaire en PowerShell

Durée : 115 min. Rendu : TP6/comptes-actifs.csv, TP6/rendu.md.

## Le cas

Thomas veut savoir si PowerShell peut remplacer les clics du TP3, puis la liste exacte des comptes de la saison précédente encore actifs, dans un fichier qu'il peut ouvrir. Vous explorez le module ActiveDirectory avant de la produire.

## Données de départ

- TP6/rendu.md

## Étapes

### TP6.1 Lire la version de PowerShell (10 min)

- Ouvrez Windows PowerShell en administrateur et lancez `Update-Help -UICulture en-US -ErrorAction SilentlyContinue` (des erreurs rouges pour certains modules sont normales).
- Affichez la version : la variable `$PSVersionTable` la contient, dans sa propriété `PSVersion`.
- Indice : Slides 86 et 87 ; aide-mémoire, ligne « Version de PowerShell ».
- Vous devez voir : `5.1` dans les colonnes Major et Minor de `$PSVersionTable.PSVersion`

### TP6.2 Trouver une commande AD et lire son aide (20 min)

- Comptez les commandes du module ActiveDirectory. Repérez celle qui désactive un compte et celle qui liste les membres d'un groupe ; utilisez la seconde sur GG_Cueillette.
- Lisez l'aide et les exemples de `Get-ADUser`. Trouvez le paramètre qui permet d'obtenir des propriétés supplémentaires.
- Indice : Slides 89 et 90.
- Vous devez voir : deux noms de commandes de la forme verbe-nom, le saisonnier de la cueillette dans GG_Cueillette, et le paramètre noté dans rendu.md avec l'exemple d'aide qui l'utilise

### TP6.3 Explorer un compte avec Get-Member (20 min)

- Affichez l'un de vos trois saisonniers, puis le même avec toutes ses propriétés (`-Properties *` : l'étoile veut dire « toutes »).
- Prédisez : `MemberOf` apparaît-elle sans `-Properties` ?
- Passez ce compte à `Get-Member`. Notez le type de l'objet et le type des propriétés `Enabled`, `Name` et `DistinguishedName`.
- Indice : Slides 91, 92 et 93.
- Vous devez voir : dans la seconde sortie, les propriétés `LastLogonDate` et `MemberOf` ; un type qui commence par `Microsoft.ActiveDirectory.Management`, et `bool` pour Enabled

### TP6.4 Filtrer les comptes actifs de la saison précédente (25 min)

- Récupérez le nom distinctif de l'OU SaisonPrecedente, sous GrandArome ; listez ses comptes actifs, une fois avec `-Filter`, une fois avec `Where-Object`.
- Indice : Slides 95 et 97.
- Vous devez voir : le même nombre de comptes dans les deux cas

### TP6.5 Choisir et trier les colonnes (20 min)

- Gardez Name, SamAccountName, Enabled et Description, triés par Name. Description n'est pas affichée par défaut : demandez-la avec `-Properties`.
- Indice : Slides 97, 94 et 96.
- Vous devez voir : une colonne Description remplie

### TP6.6 Exporter la liste en CSV (20 min)

- Exportez la liste de l'étape 5 dans TP6/comptes-actifs.csv ; ouvrez-le dans le Bloc-notes.
- Indice : Slide 98.
- Vous devez voir : une première ligne de titres séparés par des points-virgules, sans `#TYPE`

## À remettre

TP6/comptes-actifs.csv ; dans TP6/rendu.md, chaque commande et la ligne utile de sa sortie, vos prédictions des étapes 3 et 4, le nombre de comptes obtenu.
