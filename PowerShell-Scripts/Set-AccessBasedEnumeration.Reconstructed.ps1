#requires -Version 5.1
# Reconstructed final ABE setting; changes SMB shares.
[CmdletBinding(SupportsShouldProcess)] param([switch]$Apply)
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; if(-not $Apply){throw 'Preview only. Re-run with -Apply after validating six shares.'}
foreach($name in 'Sales','IT','HR','Finance','Managers','Public'){if($PSCmdlet.ShouldProcess($name,'Set Access-Based Enumeration')){Set-SmbShare -Name $name -FolderEnumerationMode AccessBased -Force}}
Get-SmbShare -Name Sales,IT,HR,Finance,Managers,Public | Select Name,Path,FolderEnumerationMode
