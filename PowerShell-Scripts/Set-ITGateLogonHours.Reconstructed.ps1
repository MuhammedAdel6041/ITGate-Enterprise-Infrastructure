#requires -Version 5.1
# Reconstructed Sunday–Thursday 09:00–17:00 Cairo logon-hours mask. Changes AD; review DST behavior.
[CmdletBinding(SupportsShouldProcess)] param([Parameter(Mandatory)][string]$CompanyRootDN,[switch]$Apply)
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; Import-Module ActiveDirectory -ErrorAction Stop
if(-not $Apply){throw 'Preview only. Re-run with -Apply after validating scope.'}
$users=@(Get-ADUser -Filter * -SearchBase $CompanyRootDN -Properties logonHours);$it=@(Get-ADGroupMember 'SG-IT-Admins' -Recursive | Select-Object -Expand DistinguishedName);$targets=@($users|Where-Object{$_.DistinguishedName -notin $it});$offset=[int]([TimeZoneInfo]::FindSystemTimeZoneById('Egypt Standard Time')).GetUtcOffset([datetime]::UtcNow).TotalHours;$mask=New-Object byte[] 21
foreach($day in 0..4){foreach($hour in 9..16){$utc=($day*24+$hour-$offset+168)%168;$byte=[math]::Floor($utc/8);$bit=$utc%8;$mask[$byte]=$mask[$byte]-bor(1-shl $bit)}}
foreach($u in $targets){if($PSCmdlet.ShouldProcess($u.SamAccountName,'Set logonHours')){Set-ADUser $u -Replace @{logonHours=$mask}}}
