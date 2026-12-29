# Vérifie votre TP et écrit le résultat dans TPn\controle.txt. Il lit votre serveur sans rien y changer.
# Au TP7, il lance aussi votre script fiche-equipe.ps1.
# Usage, sur GA-DC01, dans PowerShell en administrateur : cd C:\depot, puis .\verifier.ps1 4
#Requires -RunAsAdministrator
param([Parameter(Mandatory = $true)][ValidateRange(1, 10)][int]$TP)

if ($TP -gt 1 -and $env:COMPUTERNAME -ne 'GA-DC01') { Write-Host 'Lancez ce script sur GA-DC01.' -ForegroundColor Red; exit 1 }
$ErrorActionPreference = 'Stop'
$dossier = Join-Path $PSScriptRoot "TP$TP"
$equipes = 'Cueillette', 'Tri', 'Sechage'
$ga = 'OU=GrandArome,DC=grandarome,DC=internal'
$script:lignes = @()
$script:nbOk = 0

function Point([string]$Etape, [string]$Texte, [scriptblock]$Test) {
    $erreur = ''
    try { $r = & $Test } catch { $r = $false; $erreur = " (erreur lue : $($_.Exception.Message -replace '\s+', ' '))" }
    if ($r -is [bool] -and $r) {
        $script:nbOk++
        $script:lignes += "OK ; $Etape ; $Texte"
        Write-Host "OK        $Etape  $Texte" -ForegroundColor Green
    }
    else {
        $script:lignes += "À REVOIR ; $Etape ; $Texte$erreur"
        Write-Host "À REVOIR  $Etape  $Texte$erreur" -ForegroundColor Yellow
    }
}

# Résumé d'une liste : deux listes égales ont la même empreinte, sans montrer ici le contenu attendu.
function Empreinte($valeurs) {
    [string[]]$t = @($valeurs | ForEach-Object { "$_".Trim().ToLowerInvariant() })
    [Array]::Sort($t, [StringComparer]::Ordinal)
    $octets = [Security.Cryptography.SHA256]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes($t -join "`n"))
    (($octets | ForEach-Object { $_.ToString('x2') }) -join '').Substring(0, 16)
}

function LireCsv($nom) { @(Import-Csv (Join-Path $dossier $nom) -Delimiter ';' -Encoding UTF8) }

function EstTrue($liste) { @($liste).Count -gt 0 -and @($liste) -notcontains $false }

# Vrai si aucune ligne de code ne contient encore un trou à remplir (les commentaires ne comptent pas).
function SansTrou($nom) { @(Get-Content (Join-Path $dossier $nom) -Encoding UTF8 | Where-Object { $_ -notmatch '^\s*#' -and $_ -match 'TODO\(' }).Count -eq 0 }

function Sid($nom) { ([Security.Principal.NTAccount]$nom).Translate([Security.Principal.SecurityIdentifier]).Value }

function LienActif($gpo, $ou) { @((Get-GPInheritance -Target $ou).GpoLinks | Where-Object { $_.DisplayName -eq $gpo -and $_.Enabled }).Count -eq 1 }

function ComptesDe($ou) { @(Get-ADUser -Filter * -SearchBase "$ou,$ga" -Properties pwdLastSet, lastLogon, MemberOf) }

switch ($TP) {
    1 {
        Point 'TP1.3' 'Le serveur porte le bon nom' { $env:COMPUTERNAME -eq 'GA-DC01' }
        Point 'TP1.3' "L'adresse du serveur est fixe et juste" { $a = Get-NetIPAddress -IPAddress '10.10.10.10'; $a.PrefixLength -eq 24 -and "$($a.PrefixOrigin)" -eq 'Manual' }
        Point 'TP1.3' 'La passerelle est la bonne' { @(Get-NetRoute -DestinationPrefix '0.0.0.0/0').NextHop -contains '10.10.10.1' }
        Point 'TP1.5' 'Le domaine porte le bon nom' { (Get-ADDomain).DNSRoot -eq 'grandarome.internal' }
        Point 'TP1.5' 'Le nom NetBIOS est le bon' { (Get-ADDomain).NetBIOSName -eq 'GRANDAROME' }
        Point 'TP1.5' 'Le DNS donne le contrôleur du domaine' { @((Resolve-DnsName '_ldap._tcp.dc._msdcs.grandarome.internal' -Type SRV).NameTarget) -contains 'GA-DC01.grandarome.internal' }
    }
    2 {
        Point 'TP2.1' "Le serveur trouve les noms d'Internet" { @((Get-DnsServerForwarder).IPAddress).Count -ge 1 -and @(Resolve-DnsName 'microsoft.com' -Type A -Server 127.0.0.1).Count -ge 1 }
        Point 'TP2.3' "L'adresse du serveur donne son nom" { @((Resolve-DnsName '10.10.10.10' -Type PTR -Server 127.0.0.1).NameHost) -contains 'GA-DC01.grandarome.internal' }
        Point 'TP2.4' 'Le serveur DHCP est autorisé dans Active Directory' { @(Get-DhcpServerInDC | ForEach-Object { "$($_.IPAddress)" }) -contains '10.10.10.10' }
        Point 'TP2.5' "L'étendue est active, avec la bonne plage" { $e = Get-DhcpServerv4Scope -ScopeId 10.10.10.0; "$($e.StartRange) $($e.EndRange) $($e.SubnetMask) $($e.State)" -eq '10.10.10.100 10.10.10.199 255.255.255.0 Active' }
        Point 'TP2.5' "La plage d'exclusion est la bonne" { @(Get-DhcpServerv4ExclusionRange -ScopeId 10.10.10.0 | ForEach-Object { "$($_.StartRange) $($_.EndRange)" }) -contains '10.10.10.100 10.10.10.104' }
        Point 'TP2.5' 'Les trois options sont réglées' {
            $o = @{}; Get-DhcpServerv4OptionValue -ScopeId 10.10.10.0 | ForEach-Object { $o[[int]$_.OptionId] = @($_.Value) }
            $o[3] -contains '10.10.10.1' -and $o[6] -contains '10.10.10.10' -and $o[15] -contains 'grandarome.internal'
        }
        Point 'TP2.6' "Le poste a pris l'adresse réservée" { "$((Get-DhcpServerv4Lease -IPAddress 10.10.10.120).AddressState)" -eq 'ActiveReservation' }
        Point 'TP2.7' 'Le poste est dans le domaine' { (Get-ADComputer 'GA-PC01').Enabled }
    }
    3 {
        Point 'TP3.1' 'Les six OU sont à leur place' {
            $ou = @(Get-ADOrganizationalUnit -Filter * -SearchBase $ga).DistinguishedName
            EstTrue (@('OU=Saisonniers', 'OU=Groupes', 'OU=Postes') + ($equipes | ForEach-Object { "OU=$_,OU=Saisonniers" }) | ForEach-Object { $ou -contains "$_,$ga" })
        }
        Point 'TP3.1' 'Le poste est dans son OU' { (Get-ADComputer 'GA-PC01').DistinguishedName -eq "CN=GA-PC01,OU=Postes,$ga" }
        Point 'TP3.2' "Les trois comptes sont dans l'OU de leur équipe, avec le bon login" { (Empreinte ($equipes | ForEach-Object { $e = $_; ComptesDe "OU=$e,OU=Saisonniers" | ForEach-Object { "$($_.SamAccountName)|$e" } })) -eq '9862e71591038aea' }
        Point 'TP3.2' "L'UPN de chaque compte est le bon" { EstTrue (ComptesDe 'OU=Saisonniers' | ForEach-Object { $_.UserPrincipalName -eq "$($_.SamAccountName)@grandarome.internal" }) }
        Point 'TP3.3' 'Les trois groupes sont globaux, de sécurité, dans leur OU' {
            EstTrue ($equipes | ForEach-Object { $g = Get-ADGroup "GG_$_"; "$($g.GroupScope) $($g.GroupCategory)" -eq 'Global Security' -and $g.DistinguishedName -eq "CN=GG_$_,OU=Groupes,$ga" })
        }
        Point 'TP3.3' 'Chaque saisonnier est dans le groupe de son équipe' { EstTrue ($equipes | ForEach-Object { $e = $_; ComptesDe "OU=$e,OU=Saisonniers" | ForEach-Object { @($_.MemberOf) -contains "CN=GG_$e,OU=Groupes,$ga" } }) }
        Point 'TP3.5' "« Admins du domaine » ne contient plus que l'administrateur" { $d = (Get-ADDomain).DomainSID.Value; @(Get-ADGroupMember "$d-512" | ForEach-Object { $_.SID.Value }) -join ' ' -eq "$d-500" }
        Point 'TP3.5' 'Chaque compte de Léo doit changer son mot de passe' { EstTrue (ComptesDe 'OU=SaisonPrecedente' | ForEach-Object { $_.pwdLastSet -eq 0 }) }
        Point 'TP3.6' 'Un saisonnier a ouvert une session' { @(ComptesDe 'OU=Saisonniers' | Where-Object { $_.lastLogon -gt 0 }).Count -ge 1 }
    }
    4 {
        $partage = 'C:\Partages\Recolte'
        Point 'TP4.1' 'Le partage est ouvert aux utilisateurs authentifiés, pas à tout le monde' {
            $a = @(Get-SmbShareAccess -Name 'Recolte' | ForEach-Object { [PSCustomObject]@{ Sid = Sid $_.AccountName; Droit = "$($_.AccessRight)" } })
            (Get-SmbShare -Name 'Recolte').Path -eq $partage -and @($a | Where-Object { $_.Sid -eq 'S-1-5-11' -and $_.Droit -in 'Change', 'Full' }).Count -eq 1 -and @($a.Sid) -notcontains 'S-1-1-0'
        }
        Point 'TP4.2' 'Les groupes DL_ ont la bonne étendue' {
            EstTrue ('DL_Cueillette_RW', 'DL_Tri_RW', 'DL_Sechage_RW', 'DL_Consignes_R' | ForEach-Object { $g = Get-ADGroup $_; "$($g.GroupScope) $($g.GroupCategory)" -eq 'DomainLocal Security' })
        }
        Point 'TP4.2' 'Chaque groupe DL_ contient les bons groupes, et aucun compte' {
            (Empreinte ('DL_Cueillette_RW', 'DL_Tri_RW', 'DL_Sechage_RW', 'DL_Consignes_R' | ForEach-Object { $g = $_; Get-ADGroupMember $g | ForEach-Object { "$g|$($_.Name)" } })) -eq '20f84aec5149d72d'
        }
        Point 'TP4.3' "L'héritage est désactivé sur les quatre dossiers" { EstTrue ('Cueillette', 'Tri', 'Sechage', 'Consignes' | ForEach-Object { (Get-Acl "$partage\$_").AreAccessRulesProtected }) }
        Point 'TP4.3' 'Chaque dossier garde les seules entrées demandées' {
            EstTrue ('Cueillette', 'Tri', 'Sechage', 'Consignes' | ForEach-Object {
                $permis = @('S-1-5-32-544', 'S-1-5-18', 'S-1-3-0') + @(Get-ADGroup -Filter "Name -like 'DL_$($_)_*'" | ForEach-Object { $_.SID.Value })
                $vus = @((Get-Acl "$partage\$_").Access | ForEach-Object { Sid $_.IdentityReference.Value })
                @($vus | Where-Object { $permis -notcontains $_ }).Count -eq 0 -and $permis.Count -eq 4 -and $vus -contains $permis[3]
            })
        }
        Point 'TP4.3' 'Chaque groupe DL_ a le bon droit sur son dossier' {
            $modif = [Security.AccessControl.FileSystemRights]::Modify; $lire = [Security.AccessControl.FileSystemRights]::ReadAndExecute; $ecrire = [Security.AccessControl.FileSystemRights]::Write
            EstTrue ('Cueillette_RW', 'Tri_RW', 'Sechage_RW', 'Consignes_R' | ForEach-Object {
                $nom = $_; $d = 0
                (Get-Acl "$partage\$($nom.Split('_')[0])").Access | Where-Object { "$($_.AccessControlType)" -eq 'Allow' -and $_.IdentityReference.Value -like "*\DL_$nom" } | ForEach-Object { $d = $d -bor [int]$_.FileSystemRights }
                if ($nom -eq 'Consignes_R') { ($d -band $lire) -eq $lire -and ($d -band $ecrire) -eq 0 } else { ($d -band $modif) -eq $modif }
            })
        }
        Point 'TP4.4' 'Le service FSRM est installé' { (Get-WindowsFeature -Name FS-Resource-Manager).Installed }
        Point 'TP4.5' 'Le quota est strict et a la bonne taille' { $q = Get-FsrmQuota -Path "$partage\Cueillette"; $q.Size -eq 1MB -and -not $q.SoftLimit }
        Point 'TP4.5' 'Le filtre actif refuse les deux types de vidéos' {
            $f = Get-FsrmFileScreen -Path $partage
            $m = @($f.IncludeGroup | ForEach-Object { (Get-FsrmFileGroup -Name $_).IncludePattern })
            [bool]$f.Active -and $m -contains '*.mp4' -and $m -contains '*.mkv'
        }
    }
    5 {
        Point 'TP5.1' 'La stratégie de mot de passe du domaine est la bonne' { $p = Get-ADDefaultDomainPasswordPolicy; $p.MinPasswordLength -eq 12 -and $p.ComplexityEnabled -and $p.PasswordHistoryCount -eq 10 }
        Point 'TP5.2' 'Le verrouillage des comptes est le bon' { $p = Get-ADDefaultDomainPasswordPolicy; $p.LockoutThreshold -eq 5 -and $p.LockoutDuration.TotalMinutes -eq 15 -and $p.LockoutObservationWindow.TotalMinutes -eq 15 }
        Point 'TP5.3' "La GPO des saisonniers est liée à la bonne OU" { LienActif 'GA-Saisonniers-Restrictions' "OU=Saisonniers,$ga" }
        Point 'TP5.3' 'Elle ferme le Panneau de configuration' { (Get-GPRegistryValue -Name 'GA-Saisonniers-Restrictions' -Key 'HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer' -ValueName 'NoControlPanel').Value -eq 1 }
        Point 'TP5.4' 'La GPO des postes est liée à la bonne OU' { LienActif 'GA-Postes-Message' "OU=Postes,$ga" }
        Point 'TP5.4' 'Elle contient le titre et le texte du message' {
            $id = (Get-GPO -Name 'GA-Postes-Message').Id.ToString('B')
            $t = Get-Content "\\grandarome.internal\SYSVOL\grandarome.internal\Policies\$id\Machine\Microsoft\Windows NT\SecEdit\GptTmpl.inf" -Raw
            $t -match 'LegalNoticeCaption=\d+,.*GrandArome - usage interne' -and $t -match 'LegalNoticeText=\d+,.*GrandArome'
        }
    }
    6 {
        Point 'TP6.6' 'Le CSV a les bons titres, séparés par des points-virgules' { (Get-Content (Join-Path $dossier 'comptes-actifs.csv') -TotalCount 1).Replace('"', '') -eq 'Name;SamAccountName;Enabled;Description' }
        Point 'TP6.4' 'Le CSV contient les bons comptes' { (Empreinte (LireCsv 'comptes-actifs.csv').SamAccountName) -eq '2987a1e3388a6bfc' }
        Point 'TP6.5' 'Les lignes sont triées par nom et la description est remplie' { $l = LireCsv 'comptes-actifs.csv'; $l.Count -gt 0 -and ($l.Name -join '|') -eq (($l.Name | Sort-Object) -join '|') -and @($l | Where-Object { -not $_.Description }).Count -eq 0 }
    }
    7 {
        $f = Join-Path $dossier 'fiche-equipe.ps1'
        Point 'TP7.4' 'Le script ne contient plus de TODO à remplacer' { SansTrou 'fiche-equipe.ps1' }
        Point 'TP7.5' 'Le script a un paramètre -Equipe' { (Get-Command $f).Parameters.ContainsKey('Equipe') }
        Point 'TP7.5' 'Sans paramètre, il affiche la fiche de Cueillette' { (& $f *>&1 | Out-String) -match 'Cueillette[\s\S]*Bonnet' }
        Point 'TP7.5' 'Avec -Equipe, il affiche la fiche des deux autres équipes' { (& $f -Equipe Tri *>&1 | Out-String) -match 'Tri[\s\S]*Lefort' -and (& $f -Equipe Sechage *>&1 | Out-String) -match 'Sechage[\s\S]*Vidal' }
    }
    8 {
        Point 'TP8.7' 'Le script ne contient plus de TODO à remplacer' { SansTrou 'rapport-comptes.ps1' }
        Point 'TP8.6' 'Le rapport contient tous les comptes attendus' { (Empreinte (LireCsv 'rapport-comptes.csv').Login) -eq '07ba1484b0554c3d' }
        Point 'TP8.4' 'Chaque compte du rapport a le bon statut' { (Empreinte (LireCsv 'rapport-comptes.csv' | ForEach-Object { "$($_.Login)|$($_.Statut)" })) -eq '1ab66d33e548e1e7' }
        Point 'TP8.7' "Aucun compte n'a été désactivé par le script" { @(ComptesDe 'OU=SaisonPrecedente' | Where-Object { $_.Enabled }).Count -eq 5 }
    }
    9 {
        Point 'TP9.6' 'Le script ne contient plus de TODO à remplacer' { SansTrou 'arrivee.ps1' }
        Point 'TP9.3' "Tous les comptes sont dans l'OU de leur équipe, avec le bon login" { (Empreinte ($equipes | ForEach-Object { $e = $_; ComptesDe "OU=$e,OU=Saisonniers" | ForEach-Object { "$($_.SamAccountName)|$e" } })) -eq '5854c09f85eecc13' }
        Point 'TP9.3' 'Chaque compte est actif et dans le groupe de son équipe' { EstTrue ($equipes | ForEach-Object { $e = $_; ComptesDe "OU=$e,OU=Saisonniers" | ForEach-Object { $_.Enabled -and @($_.MemberOf) -contains "CN=GG_$e,OU=Groupes,$ga" } }) }
        Point 'TP9.3' 'Les nouveaux comptes doivent changer leur mot de passe' { @(ComptesDe 'OU=Saisonniers' | Where-Object { $_.pwdLastSet -eq 0 }).Count -ge 10 }
        Point 'TP9.5' 'premier-lancement.csv donne les comptes créés et déjà présents' { (Empreinte (LireCsv 'premier-lancement.csv' | ForEach-Object { "$($_.Login)|$($_.Equipe)|$($_.Action)" })) -eq 'c5effc5f1fc0fb02' }
        Point 'TP9.6' 'Le rapport JSON se relit et vient du dernier lancement' {
            $j = Get-Content (Join-Path $dossier 'rapport-arrivee.json') -Raw -Encoding UTF8 | ConvertFrom-Json
            (Empreinte ($j | ForEach-Object { "$($_.Login)|$($_.Equipe)|$($_.Action)" })) -eq '5e1667a1b5c808a9'
        }
        Point 'TP9.6' 'Aucun mot de passe dans les rapports' { @(Get-Content (Join-Path $dossier 'rapport-arrivee.json'), (Join-Path $dossier 'premier-lancement.csv') -Encoding UTF8 | Where-Object { $_ -match 'Saison-\d|SecureString' }).Count -eq 0 }
    }
    10 {
        Point 'TP10.7' 'Le script ne contient plus de TODO à remplacer' { SansTrou 'fin-saison.ps1' }
        Point 'TP10.2' 'Le rapport final contient les bons comptes, avec leur statut' { (Empreinte (LireCsv 'rapport-final.csv' | ForEach-Object { "$($_.Login)|$($_.Statut)" })) -eq '8fc90f0b3c01b57f' }
        Point 'TP10.7' 'Chaque fermeture du rapport a réussi' { EstTrue (LireCsv 'rapport-final.csv' | ForEach-Object { $_.Resultat -eq 'fait' }) }
        Point 'TP10.5' "Les comptes fermés sont dans l'OU Anciens" { (Empreinte (ComptesDe 'OU=Anciens').SamAccountName) -eq '039d1623f433734c' }
        Point 'TP10.3' 'Ils sont tous désactivés' { EstTrue (ComptesDe 'OU=Anciens' | ForEach-Object { -not $_.Enabled }) }
        Point 'TP10.4' "Ils ne sont plus dans un groupe d'équipe" { EstTrue (ComptesDe 'OU=Anciens' | ForEach-Object { @($_.MemberOf | Where-Object { $_ -like 'CN=GG_*' }).Count -eq 0 }) }
        Point 'TP10.6' "Seule l'équipe du tri reste active" { (Empreinte (ComptesDe 'OU=Saisonniers' | Where-Object { $_.Enabled }).SamAccountName) -eq '27c1c1ed251a06a7' }
    }
}
Point 'rendu.md' 'Toutes les réponses sont écrites' { @(Get-Content (Join-Path $dossier 'rendu.md') -Encoding UTF8 | Where-Object { $_ -match 'TODO\(TP\d+\.(?!B)' }).Count -eq 0 }

$total = "Total : $($script:nbOk) OK sur $($script:lignes.Count)"
@("TP$TP, vérifié le $(Get-Date -Format 'dd/MM/yyyy')") + $script:lignes + $total | Set-Content (Join-Path $dossier 'controle.txt') -Encoding UTF8
Write-Host "$total. Résultat écrit dans TP$TP\controle.txt."
