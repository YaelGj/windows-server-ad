[CmdletBinding(SupportsShouldProcess)]
param()
# Crée les comptes de la liste des RH ; -WhatIf simule sans rien créer ni écrire.
$racine = (Get-ADDomain).DistinguishedName
$domaine = (Get-ADDomain).DNSRoot
$liste = Import-Csv "$PSScriptRoot\arrivees.csv" -Delimiter ';' -Encoding UTF8
$rapport = @()
foreach ($l in $liste) {
    $login = TODO(TP9.2-a)
    $texte = 'Saison-' + (Get-Random -Minimum 10000000 -Maximum 99999999) + '!'
    $mdp = ConvertTo-SecureString $texte -AsPlainText -Force
    $groupe = "GG_$($l.equipe)"
    $existant = Get-ADUser -Filter "SamAccountName -eq '$login'"
    if (-not $existant) {
        # OU d'une équipe : OU=<équipe>,OU=Saisonniers,OU=GrandArome,DC=grandarome,DC=internal
        $params = @{
            TODO(TP9.3-a)
        }
        New-ADUser @params
        TODO(TP9.3-c)
        $action = 'créé'
    }
    else {
        "déjà présent : $login"
        $action = 'déjà présent'
    }
    $rapport += [PSCustomObject]@{ Login = $login; Equipe = $l.equipe; Action = $action }
}
# TODO(TP9.5-f) : écrivez la ligne d'export sous ce commentaire
# Rapport JSON pour les RH : le même rapport, sans mot de passe ; -WhatIf n'écrit rien
# TODO(TP9.6-a) : écrivez sous ce commentaire la ligne qui écrit le JSON
