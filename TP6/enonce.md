# TP6 — Lire l'annuaire en PowerShell

Durée : 115 min. Fichiers à rendre : TP6/comptes-actifs.csv, TP6/rendu.md, TP6/controle.txt.

## Le cas

Thomas veut savoir si PowerShell peut remplacer les clics du TP3, puis la liste exacte des comptes de la saison précédente encore actifs, dans un fichier qu'il peut ouvrir. Vous explorez le module ActiveDirectory avant de la produire.

## Étapes

### TP6.1 Lire la version de PowerShell (10 min)

- Sur GA-DC01, ouvrez Windows PowerShell en administrateur et lancez `Update-Help -UICulture en-US -ErrorAction SilentlyContinue` (des erreurs rouges pour certains modules sont normales).
- Affichez la version, dans la propriété `PSVersion` de la variable `$PSVersionTable`.
- Indice : Slides 51 et 53 ; aide-mémoire, ligne « Version de PowerShell ».
- Vous devez voir : `5.1` dans les colonnes Major et Minor de `$PSVersionTable.PSVersion`

### TP6.2 Trouver une commande AD et lire son aide (20 min)

- Dans le module ActiveDirectory, trouvez la commande qui désactive un compte, sans la lancer. Écrivez dans rendu.md comment vous l'avez trouvée.
- Trouvez celle qui liste les membres d'un groupe et essayez-la sur GG_Cueillette.
- Dans l'aide de `Get-ADUser`, trouvez le paramètre qui ajoute des propriétés.
- Indice : Slides 52 et 53.
- Vous devez voir : le saisonnier de la cueillette dans GG_Cueillette

### TP6.3 Explorer un compte avec Get-Member (20 min)

- Prédisez : `MemberOf` apparaît-elle quand vous affichez un compte sans `-Properties` ?
- Affichez l'un de vos trois saisonniers, puis le même avec `-Properties *`.
- Passez ce compte à `Get-Member` et cherchez le type de `Enabled`.
- Indice : Slide 54.
- Vous devez voir : `MemberOf` et `LastLogonDate` dans la seconde sortie seulement, et `bool` pour Enabled

### TP6.4 Filtrer les comptes actifs de la saison précédente (25 min)

- Récupérez le nom distinctif de l'OU SaisonPrecedente.
- Listez ses comptes actifs, une fois avec `-Filter`, une fois avec `Where-Object`. Écrivez dans rendu.md laquelle vous choisissez pour un annuaire de 10 000 comptes.
- Indice : Slides 55 et 57.
- Vous devez voir : le même nombre de comptes dans les deux cas

### TP6.5 Choisir et trier les colonnes (20 min)

- Gardez Name, SamAccountName, Enabled et Description, triés par Name. Description se demande avec `-Properties`.
- Indice : Slides 57 et 55.
- Vous devez voir : une colonne Description remplie

### TP6.6 Exporter la liste en CSV (20 min)

- Exportez la liste de l'étape 5 dans TP6/comptes-actifs.csv et ouvrez-le dans le Bloc-notes.
- Collez dans rendu.md votre commande complète.
- Indice : Slide 58.
- Vous devez voir : une première ligne de titres séparés par des points-virgules, sans `#TYPE`

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 6`, puis faites votre commit `TP6` (README, « Rendre un TP »).
