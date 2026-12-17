#requires -Version 5.1
# Reconstructed group nesting. Does not automate Domain Admins membership.
[CmdletBinding(SupportsShouldProcess)] param([switch]$Apply)
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; Import-Module ActiveDirectory -ErrorAction Stop
if(-not $Apply){throw 'Preview only. Re-run with -Apply after validating group names.'}
foreach($member in 'SG-Sales-Users','SG-HR-Users','SG-Finance-Users','SG-Finance-Consultant','SG-Managers'){if($PSCmdlet.ShouldProcess('SG-Restricted-Users',"Add $member")){Add-ADGroupMember -Identity 'SG-Restricted-Users' -Members $member}}
Write-Warning 'SG-IT-Admins → Domain Admins is intentionally omitted. Use least-privilege delegation instead.'
