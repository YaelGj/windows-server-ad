# Recrée les comptes de la saison précédente, tels que Léo les avait créés (cas fictif).
# Les défauts sont voulus : même mot de passe pour tous, tous dans « Admins du domaine ».
# Aucun mot de passe n'est écrit dans ce fichier : il est tiré au hasard à chaque lancement.
Import-Module ActiveDirectory
$racine = (Get-ADDomain).DistinguishedName
$ouRacine = "OU=GrandArome,$racine"
if (-not (Get-ADOrganizationalUnit -Filter "Name -eq 'SaisonPrecedente'")) {
    New-ADOrganizationalUnit -Name 'SaisonPrecedente' -Path $ouRacine
}
$ouSaison = "OU=SaisonPrecedente,$ouRacine"
$texte = 'Lo-' + (Get-Random -Minimum 10000000 -Maximum 99999999) + '!'
$mdp = ConvertTo-SecureString $texte -AsPlainText -Force
$comptes = @(
    @{ Prenom = 'Hugo'; Nom = 'Marchand'; Login = 'hugo.marchand'; Equipe = 'Cueillette'; Actif = $true },
    @{ Prenom = 'Sofia'; Nom = 'Renard'; Login = 'sofia.renard'; Equipe = 'Tri'; Actif = $true },
    @{ Prenom = 'Louis'; Nom = 'Garnier'; Login = 'louis.garnier'; Equipe = 'Sechage'; Actif = $false },
    @{ Prenom = 'Emma'; Nom = 'Perrin'; Login = 'emma.perrin'; Equipe = 'Cueillette'; Actif = $false },
    @{ Prenom = 'Nolan'; Nom = 'Faure'; Login = 'nolan.faure'; Equipe = 'Tri'; Actif = $true },
    @{ Prenom = 'Jade'; Nom = 'Mercier'; Login = 'jade.mercier'; Equipe = 'Sechage'; Actif = $true },
    @{ Prenom = 'Gérard'; Nom = 'Plante'; Login = 'gerard.plante'; Equipe = 'Tri'; Actif = $true }
)
foreach ($c in $comptes) {
    if (Get-ADUser -Filter "SamAccountName -eq '$($c.Login)'") { "déjà présent : $($c.Login)"; continue }
    New-ADUser -Name "$($c.Prenom) $($c.Nom)" -SamAccountName $c.Login -UserPrincipalName "$($c.Login)@$((Get-ADDomain).DNSRoot)" `
        -Path $ouSaison -Description "Saison 2026 - $($c.Equipe)" -AccountPassword $mdp -ChangePasswordAtLogon $false -Enabled $true
    Add-ADGroupMember -Identity 'Admins du domaine' -Members $c.Login
    if (-not $c.Actif) { Disable-ADAccount -Identity $c.Login }
    "créé : $($c.Login)"
}
