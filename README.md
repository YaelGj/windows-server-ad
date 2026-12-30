# Windows Server, Active Directory, PowerShell — dépôt modèle

Votre dépôt de travail pour les TP du module : tout ce qu'il faut y est.

## Démarrer

1. Cliquez sur **Use this template**, puis **Create a new repository** : vous obtenez votre propre dépôt, public.
2. Donnez tout de suite son lien au formateur avec le [formulaire de rendu](https://docs.google.com/forms/d/e/1FAIpQLSfwUEf-WUC0jZeu_ZUeIJf6G3VKmNRUmF8S1NQZdPnoPDcTdA/viewform).

## Ce que contient le dépôt

- `TP1/` à `TP10/` : un dossier par TP, avec l'énoncé (`enonce.md`), les données de départ, le fichier à remplir (`rendu.md`) et les bonus (`bonus.md`).
- `guide-tp.html` : la page qui vous guide à partir du TP2. Elle montre les étapes, écrit vos réponses dans `rendu.md` et affiche le résultat de la vérification.
- `support-cours.pdf` : le support de cours. Les « Slide N » des indices renvoient à ses slides.
- `aide-memoire.pdf` : les gestes de Hyper-V, de Git et de GitHub (réseau NAT, VM, point de contrôle, clone, commit, push), le DNS, le DHCP, les droits AGDLP, les quotas et filtres FSRM, les GPO, PowerShell et le JSON.
- Les scripts `.ps1` à compléter sont dans le dossier de leur TP.
- `verifier.ps1` : il vérifie votre TP et dit, point par point, « OK » ou « À REVOIR ».

## Rendre un TP

1. Sur GA-DC01, ouvrez `C:\depot\guide-tp.html` avec Edge et choisissez le dossier `C:\depot`. Remplissez-y `rendu.md` : une ou deux phrases par réponse, sans coller de longues sorties de commande. Vous pouvez aussi modifier le fichier avec le Bloc-notes.
2. Ouvrez PowerShell en administrateur, tapez `cd C:\depot`, puis `.\verifier.ps1 4` (avec le numéro de votre TP).
3. Corrigez les points « À REVOIR » et relancez, autant de fois que vous voulez.
4. Faites un seul commit, nommé comme le TP (« TP4 »), puis un push. Le résultat est dans `TP4/controle.txt`.

Lancez la vérification à la fin du TP, avant les bonus et avant le TP suivant : les TP suivants changent le serveur. Si un point reste « À REVOIR » et que vous êtes bloqué, rendez le TP quand même et demandez de l'aide.

Aucun mot de passe dans le dépôt. Chacun rend son propre travail ; le binôme sert à s'entraider. Les TP et le QCM de fin sont notés. Les durées des TP sont des repères.

---

Auteur : Yaël Grosjean — yael.grosjean@protonmail.com
