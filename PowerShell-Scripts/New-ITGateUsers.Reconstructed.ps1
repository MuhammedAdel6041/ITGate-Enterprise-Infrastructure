#requires -Version 5.1
# Reconstructed safe provisioning template; changes AD. It contains no private personnel data or passwords.
[CmdletBinding(SupportsShouldProcess)] param([Parameter(Mandatory)][string]$CompanyRootDN,[switch]$Apply)
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; Import-Module ActiveDirectory -ErrorAction Stop
if(-not $Apply){throw 'Preview only. Re-run with -Apply after validating data and scope.'}
$users=@([pscustomobject]@{Sam='sales01';Name='Sales Employee 01';Department='Sales';Enabled=$true;Group='SG-Sales-Users'},[pscustomobject]@{Sam='it01';Name='IT Employee 01';Department='IT';Enabled=$false;Group='SG-IT-Admins'})
foreach($u in $users){if(-not(Get-ADUser -Filter "SamAccountName -eq '$($u.Sam)'" -ErrorAction SilentlyContinue)){$pw=Read-Host "Unique temporary password for $($u.Sam)" -AsSecureString;if($PSCmdlet.ShouldProcess($u.Sam,'Create user')){New-ADUser -Name $u.Name -SamAccountName $u.Sam -Path "OU=Users,OU=$($u.Department),$CompanyRootDN" -Department $u.Department -Company ITGate -AccountPassword $pw -Enabled $u.Enabled -ChangePasswordAtLogon $true;Add-ADGroupMember -Identity $u.Group -Members $u.Sam}}}
