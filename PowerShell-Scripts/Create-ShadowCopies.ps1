#requires -Version 5.1
# Original-derived from the source export. Creates VSS snapshots; run as Administrator/SYSTEM only after review.
[CmdletBinding()]
param(
    [string[]]$Volumes = @('S:','I:','H:','F:','M:','P:'),
    [string]$LogFile = (Join-Path $PSScriptRoot 'ShadowCopies.log')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$failed = $false

foreach ($volume in $Volumes) {
    try {
        $result = Invoke-CimMethod -ClassName Win32_ShadowCopy -MethodName Create -Arguments @{
            Volume = "$volume\"
            Context = 'ClientAccessible'
        }
        if ($result.ReturnValue -ne 0) { throw "VSS Error: $($result.ReturnValue)" }
        $message = "[PASS] $volume - $($result.ShadowID)"
    }
    catch {
        $failed = $true
        $message = "[FAIL] $volume - $_"
    }
    Add-Content -Path $LogFile -Value "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $message"
}

if ($failed) { exit 1 }
exit 0
