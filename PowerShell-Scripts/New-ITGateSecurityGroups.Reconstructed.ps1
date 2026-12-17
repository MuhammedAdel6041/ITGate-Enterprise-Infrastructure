#requires -Version 5.1
# Reconstructed from final group inventory; changes AD. New isolated lab only.
[CmdletBinding(SupportsShouldProcess)] param([Parameter(Mandatory)][string]$CompanyRootDN,[switch]$Apply)
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; Import-Module ActiveDirectory -ErrorAction Stop
if(-not $Apply){throw 'Preview only. Re-run with -Apply after validating CompanyRootDN.'}
$map=@{Sales='SG-Sales-Users','SG-Sales-Manager';IT='SG-IT-Admins','SG-IT-Manager';HR='SG-HR-Users','SG-HR-Manager';Finance='SG-Finance-Users','SG-Finance-Consultant','SG-Finance-Manager';Managers='SG-Managers','SG-Managers-Manager'}
foreach($d in $map.Keys){foreach($name in $map[$d]){if(-not(Get-ADGroup -Filter "SamAccountName -eq '$name'" -ErrorAction SilentlyContinue)){if($PSCmdlet.ShouldProcess($name,'Create Global Security group')){New-ADGroup -Name $name -SamAccountName $name -GroupScope Global -GroupCategory Security -Path "OU=Groups,OU=$d,$CompanyRootDN"}}}}
foreach($name in 'SG-Public-Access','SG-Restricted-Users'){if(-not(Get-ADGroup -Filter "SamAccountName -eq '$name'" -ErrorAction SilentlyContinue)){New-ADGroup -Name $name -SamAccountName $name -GroupScope Global -GroupCategory Security -Path $CompanyRootDN}}
