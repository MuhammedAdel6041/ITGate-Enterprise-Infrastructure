#requires -Version 5.1
# Read-only: counts company-specific AD objects and GPOs.
# Prerequisites: ActiveDirectory and GroupPolicy modules; AD read access.
[CmdletBinding()]
param([string]$CompanyRoot = 'OU=ITGate-Company,DC=itgate,DC=local')
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory -ErrorAction Stop
Import-Module GroupPolicy -ErrorAction Stop
$users = @(Get-ADUser -Filter * -SearchBase $CompanyRoot -Properties Enabled)
$ous = @(Get-ADOrganizationalUnit -Filter * -SearchBase $CompanyRoot)
$groups = @(Get-ADGroup -Filter * -SearchBase $CompanyRoot -Properties GroupCategory | Where-Object { $_.GroupCategory -eq 'Security' -and $_.Name -like 'SG-*' })
$gpos = @(Get-GPO -All)
[pscustomobject]@{
  Domain=(Get-ADDomain).DNSRoot; CompanyUsers=$users.Count
  EnabledUsers=@($users | Where-Object Enabled).Count
  DisabledUsers=@($users | Where-Object { -not $_.Enabled }).Count
  CompanyOUs=$ous.Count; CustomSecurityGroups=$groups.Count; DomainGPOs=$gpos.Count
  CustomGPOs=@($gpos | Where-Object DisplayName -like 'ITGate-*').Count
  DefaultGPOs=@($gpos | Where-Object DisplayName -in 'Default Domain Policy','Default Domain Controllers Policy').Count
}
