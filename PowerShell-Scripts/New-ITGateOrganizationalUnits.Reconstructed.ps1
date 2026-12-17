#requires -Version 5.1
# Reconstructed from the final report; changes AD. New isolated lab only.
[CmdletBinding(SupportsShouldProcess)] param([Parameter(Mandatory)][string]$DomainDN,[switch]$Apply)
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; Import-Module ActiveDirectory -ErrorAction Stop
if(-not $Apply){throw 'Preview only. Re-run with -Apply after validating DomainDN.'}
$root='ITGate-Company'; $rootDN="OU=$root,$DomainDN"; $departments='Sales','IT','HR','Finance','Managers'; $children='Users','Groups','Computers'
function Ensure-OU([string]$Name,[string]$Path){$dn="OU=$Name,$Path";if(-not(Get-ADOrganizationalUnit -Filter "DistinguishedName -eq '$dn'" -ErrorAction SilentlyContinue)){if($PSCmdlet.ShouldProcess($dn,'Create OU')){New-ADOrganizationalUnit -Name $Name -Path $Path -ProtectedFromAccidentalDeletion $true}}}
Ensure-OU $root $DomainDN
foreach($d in $departments){Ensure-OU $d $rootDN;foreach($c in $children){Ensure-OU $c "OU=$d,$rootDN"}}
