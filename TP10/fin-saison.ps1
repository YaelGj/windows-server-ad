[CmdletBinding(SupportsShouldProcess)]
param()
# Ferme les comptes de fin de saison : désactive, retire du groupe d'équipe, déplace dans l'OU Anciens ; -WhatIf simule.
$dateDuCas = [datetime]'2027-08-01'   # date fixée après la fin de la cueillette
$racine = (Get-ADDomain).DistinguishedName
$ouSaison = "OU=SaisonPrecedente,OU=GrandArome,$racine"
$ouAnciens = "OU=Anciens,OU=GrandArome,$racine"
$arrivees = Import-Csv "$PSScriptRoot\..\TP9\arrivees.csv" -Delimiter ';' -Encoding UTF8
$rhPrecedente = Import-Csv "$PSScriptRoot\..\TP8\saison-precedente.csv" -Delimiter ';' -Encoding UTF8
$aFermer = TODO(TP10.2-a)
$rapport = @()
foreach ($a in $aFermer) {
    try {
        $compte = Get-ADUser -Identity $a.Login -ErrorAction Stop
        TODO(TP10.3-a)
        TODO(TP10.4-a)
        TODO(TP10.5-a)
        $resultat = 'fait'
    }
    catch {
        $resultat = "échec : $($_.Exception.Message)"
    }
    $rapport += [PSCustomObject]@{ Login = $a.Login; Statut = $a.Statut; Action = 'fermeture'; Resultat = $resultat }
}
TODO(TP10.7-a)
