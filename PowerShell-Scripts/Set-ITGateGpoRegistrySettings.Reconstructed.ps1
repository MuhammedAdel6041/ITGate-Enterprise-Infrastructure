#requires -Version 5.1
# Reconstructed limited GPO examples. Use GPMC; never edit SYSVOL registry.pol directly.
[CmdletBinding(SupportsShouldProcess)] param([switch]$Apply)
Set-StrictMode -Version Latest; $ErrorActionPreference='Stop'; Import-Module GroupPolicy -ErrorAction Stop
if(-not $Apply){throw 'Preview only. Re-run with -Apply after reviewing GPO links/filtering/precedence.'}
$key='HKLMSoftwareMicrosoftWindowsCurrentVersionPoliciesExplorer';if($PSCmdlet.ShouldProcess('ITGate-Disable-AutoRun-AutoPlay','Set AutoRun policy')){Set-GPRegistryValue -Name 'ITGate-Disable-AutoRun-AutoPlay' -Key $key -ValueName NoDriveTypeAutoRun -Type DWord -Value 255;Set-GPRegistryValue -Name 'ITGate-Disable-AutoRun-AutoPlay' -Key $key -ValueName NoAutorun -Type DWord -Value 1}
$notice='HKLMSOFTWAREMicrosoftWindowsCurrentVersionPoliciesSystem';if($PSCmdlet.ShouldProcess('ITGate-Login-Security-Banner','Set legal notice')){Set-GPRegistryValue -Name 'ITGate-Login-Security-Banner' -Key $notice -ValueName legalnoticecaption -Type String -Value 'ITGate - Authorized Access Only';Set-GPRegistryValue -Name 'ITGate-Login-Security-Banner' -Key $notice -ValueName legalnoticetext -Type String -Value 'This computer is the property of ITGate. Access is restricted to authorized personnel only. Unauthorized access is prohibited. System activities may be monitored and recorded.'}
