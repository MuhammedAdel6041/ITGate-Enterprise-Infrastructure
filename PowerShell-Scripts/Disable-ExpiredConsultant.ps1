#requires -Version 5.1
# Original-derived from source export; parameterized for safety. Changes AD only after expiry.
[CmdletBinding(SupportsShouldProcess)] param([string]$Identity='ext.finance')
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; Import-Module ActiveDirectory -ErrorAction Stop
$user=Get-ADUser -Identity $Identity -Properties AccountExpirationDate,Enabled
if($user.Enabled -and $user.AccountExpirationDate -and (Get-Date) -ge $user.AccountExpirationDate){if($PSCmdlet.ShouldProcess($Identity,'Disable expired consultant account')){Disable-ADAccount -Identity $Identity;Write-Output "Consultant account '$Identity' disabled."}}else{Write-Output "No action required for '$Identity'."}
