# TP5 — La stratégie de sécurité

Durée : 90 min. Rendu : TP5/rendu.md.

## Le cas

Odile Grain exige des preuves. Les mots de passe font au moins 12 caractères. Un compte se verrouille après 5 échecs, pour 15 min. Les saisonniers n'ont pas accès au Panneau de configuration. Chaque poste affiche un message à l'ouverture de session. Vous prouvez chaque réglage sur le poste.

## Données de départ

- TP5/rendu.md

## Étapes

### TP5.1 Fixer la stratégie de mot de passe du domaine (20 min)

- Dans la Default Domain Policy (la GPO liée au domaine), longueur minimale 12, complexité activée, historique 10 ; puis `gpupdate /force` sur GA-DC01.
- Remplissez dans rendu.md les lignes du tableau pour ces trois réglages. Écrivez les valeurs comme dans la console (par exemple 12 caractères) ; le lien est le nom de l'objet lié (domaine ou OU).
- Indice : Slides 74 et 75.
- Vous devez voir : sur GA-DC01, un nouveau compte avec un mot de passe de 8 caractères est refusé

### TP5.2 Fixer le verrouillage des comptes (10 min)

- Dans la même GPO, seuil 5, durée 15 min, remise à zéro 15 min.
- Remplissez les lignes du tableau pour ces trois réglages.
- Indice : Slide 76.
- Vous devez voir : les trois valeurs dans le rapport de la GPO (onglet Paramètres)

### TP5.3 Créer la GPO utilisateur des saisonniers (15 min)

- GPO `GA-Saisonniers-Restrictions`, liée à l'OU Saisonniers : « Interdire l'accès au Panneau de configuration et à l'application Paramètres du PC », activé. Le paramètre est dans Configuration utilisateur, Stratégies, Modèles d'administration, Panneau de configuration.
- Remplissez la ligne du tableau.
- Indice : Slides 68 et 77.
- Vous devez voir : le lien sous l'OU Saisonniers dans la console

### TP5.4 Créer la GPO ordinateur des postes (15 min)

- Créez la GPO `GA-Postes-Message` et liez-la à l'OU Postes.
- Dans Configuration ordinateur, Stratégies, Paramètres Windows, Paramètres de sécurité, Stratégies locales, Options de sécurité, réglez les deux paramètres « Ouverture de session interactive » du titre et du texte du message (texte dans rendu.md).
- Remplissez les deux lignes du tableau.
- Indice : Slides 68 et 69.
- Vous devez voir : le lien sous l'OU Postes

### TP5.5 Vérifier sur le poste avec gpresult (15 min)

- Redémarrez GA-PC01 et ouvrez une session de saisonnier.
- Dans une invite de commandes normale, lancez `gpresult /r /scope user` ; dans une invite en administrateur (identifiants de l'Administrateur du domaine), `gpresult /r /scope computer`.
- Prédisez : dans quelle partie apparaîtra chacune de vos deux GPO ?
- Indice : Slides 78 et 79.
- Vous devez voir : le message avant l'ouverture de session, `GA-Postes-Message` dans la partie ordinateur, `GA-Saisonniers-Restrictions` dans la partie utilisateur et le Panneau de configuration refusé

### TP5.6 Tester le verrouillage (15 min)

- Sur GA-PC01, tapez 5 fois un mauvais mot de passe pour un saisonnier.
- Prédisez le message du sixième essai. Déverrouillez ensuite le compte dans la console.
- Indice : Slide 76.
- Vous devez voir : un message de compte verrouillé ; la case « Déverrouiller le compte » sur GA-DC01

## À remettre

Le tableau des réglages (GPO, lien, paramètre, valeur). La sortie des deux commandes `gpresult` (les deux listes de GPO appliquées). Le message vu à l'étape 6. Vos deux prédictions et ce que vous avez vu.
