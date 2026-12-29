# Rapport des comptes à fermer : lit la liste des RH, classe chaque compte, n'en modifie aucun.
$dateDuCas = [datetime]'2026-10-15'   # date fixée pour rejouer le script sur un cas connu
$ouSaison = (Get-ADOrganizationalUnit -Filter "Name -eq 'SaisonPrecedente'").DistinguishedName
$liste = TODO(TP8.2-c)
"$($liste.Count) lignes dans la liste des RH"
$rapport = @()
foreach ($ligne in TODO(TP8.3-a)) {
    try {
        $compte = TODO(TP8.3-b)
        $fin = [datetime]$ligne.fin_contrat
        TODO(TP8.4-a)
    }
    catch {
        TODO(TP8.5-a)
    }
    $rapport += [PSCustomObject]@{ Login = $ligne.login; Statut = $statut }
}
TODO(TP8.6-a)
TODO(TP8.7-a)
