# TP5 — La stratégie de sécurité

Durée : 90 min. Fichiers à rendre : TP5/rendu.md, TP5/controle.txt.

## Le cas

Odile Grain exige des preuves. Les mots de passe font au moins 12 caractères. Un compte se verrouille après 5 échecs, pour 15 min. Les saisonniers n'ont pas accès au Panneau de configuration. Chaque poste affiche un message à l'ouverture de session. Vous prouvez chaque réglage sur le poste.

## Étapes

### TP5.1 Fixer la stratégie de mot de passe du domaine

- Dans la Default Domain Policy, réglez la longueur minimale à 12, gardez la complexité activée et l'historique à 24, puis lancez `gpupdate /force` sur GA-DC01.
- Écrivez dans rendu.md pourquoi ces réglages ne vont pas dans une GPO liée à l'OU Saisonniers.
- Indice : Slide 42.
- Vous devez voir : sur GA-DC01, un nouveau compte avec un mot de passe de 8 caractères est refusé

### TP5.2 Fixer le verrouillage des comptes

- Dans la même GPO, réglez le seuil à 5, la durée à 15 min et la remise à zéro à 15 min, puis relancez `gpupdate /force`.
- Indice : Slide 42.
- Vous devez voir : les trois valeurs dans le rapport de la GPO (onglet Paramètres)

### TP5.3 Créer la GPO utilisateur des saisonniers

- Créez la GPO `GA-Saisonniers-Restrictions`, liée à l'OU Saisonniers.
- Dans Configuration utilisateur, Stratégies, Modèles d'administration, Panneau de configuration, activez « Interdire l'accès au Panneau de configuration et à l'application Paramètres du PC ».
- Indice : Slides 38 et 43.
- Vous devez voir : le lien sous l'OU Saisonniers dans la console

### TP5.4 Créer la GPO ordinateur des postes

- Créez la GPO `GA-Postes-Message`, liée à l'OU Postes.
- Dans Configuration ordinateur, Stratégies, Paramètres Windows, Paramètres de sécurité, Stratégies locales, Options de sécurité, réglez le titre et le texte du message « Ouverture de session interactive » (texte dans rendu.md).
- Indice : Slides 38 et 39.
- Vous devez voir : le lien sous l'OU Postes

### TP5.5 Vérifier sur le poste avec gpresult

- Prédisez : dans quelle partie de gpresult, ordinateur ou utilisateur, apparaîtra chacune de vos deux GPO ?
- Redémarrez GA-PC01 et ouvrez une session de saisonnier.
- Lancez `gpresult /r /scope user`, puis, dans une invite en administrateur, `gpresult /r /scope computer`.
- Indice : Slide 44 ; aide-mémoire, ligne « Ouvrir une session de saisonnier ».
- Vous devez voir : le message avant l'ouverture de session, `GA-Postes-Message` dans la partie ordinateur, `GA-Saisonniers-Restrictions` dans la partie utilisateur et le Panneau de configuration refusé

### TP5.6 Tester le verrouillage

- Prédisez ce que Windows affiche au sixième essai après cinq mauvais mots de passe, même si le sixième est le bon.
- Faites l'essai sur GA-PC01 avec un saisonnier, puis déverrouillez le compte dans la console.
- Indice : Slide 42.
- Vous devez voir : un message de compte verrouillé ; la case « Déverrouiller le compte » sur GA-DC01

## Vérifier et rendre

Dans `C:\depot`, lancez `.\verifier.ps1 5`, puis faites votre commit `TP5` (README, « Rendre un TP »).
