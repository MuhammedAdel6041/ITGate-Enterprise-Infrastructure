#requires -Version 5.1
# Reconstructed SMB configuration; NTFS ACLs must be separately reviewed.
# Changes local share configuration. Use only in a new isolated lab after review.
[CmdletBinding(SupportsShouldProcess)]
param([switch]$Apply)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
if (-not $Apply) { throw 'Preview only. Re-run with -Apply after validating paths and groups.' }

$shares = @{
    Sales = @{ Path = 'S:\Sales'; Change = 'SG-Sales-Users','SG-Sales-Manager' }
    IT = @{ Path = 'I:\IT'; Change = 'SG-IT-Manager' }
    HR = @{ Path = 'H:\HR'; Change = 'SG-HR-Users','SG-HR-Manager' }
    Finance = @{ Path = 'F:\Finance'; Change = 'SG-Finance-Users','SG-Finance-Manager','SG-Finance-Consultant' }
    Managers = @{ Path = 'M:\Managers'; Change = 'SG-Managers-Manager' }
    Public = @{ Path = 'P:\Public'; Change = 'SG-Public-Access' }
}

foreach ($name in $shares.Keys) {
    $config = $shares[$name]
    if (-not (Test-Path -LiteralPath $config.Path)) {
        if ($PSCmdlet.ShouldProcess($config.Path, 'Create share folder')) {
            New-Item -ItemType Directory -Path $config.Path | Out-Null
        }
    }

    if (-not (Get-SmbShare -Name $name -ErrorAction SilentlyContinue)) {
        if ($PSCmdlet.ShouldProcess($name, 'Create SMB share')) {
            $changeAccess = @($config.Change | ForEach-Object { "ITGATE\$_" })
            New-SmbShare -Name $name -Path $config.Path -FolderEnumerationMode AccessBased `
                -FullAccess 'ITGATE\Domain Admins','ITGATE\SG-IT-Admins' `
                -ChangeAccess $changeAccess
        }
    }
}
