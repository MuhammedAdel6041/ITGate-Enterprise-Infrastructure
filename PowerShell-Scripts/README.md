# PowerShell Scripts

## Provenance and safety

No password, token, recovery password, or raw configuration export is published here.

- **Original-derived:** behavior retained from one of the two original source scripts, with safe parameters/comments.
- **Reconstructed:** created from the final report/export evidence and not presented as a verbatim executed script.
- **Read-only:** queries state and does not intentionally modify it.

Do not execute change-oriented scripts against the final lab or production. Reconstructed scripts require `-Apply` and should be reviewed in a new isolated lab.

| Script | Type | Purpose |
| --- | --- | --- |
| [Get-ProjectStatistics.ps1](Get-ProjectStatistics.ps1) | Read-only | Company user, account, OU, group, and GPO counts |
| [New-ITGateOrganizationalUnits.Reconstructed.ps1](New-ITGateOrganizationalUnits.Reconstructed.ps1) | Reconstructed | 21-OU hierarchy |
| [New-ITGateSecurityGroups.Reconstructed.ps1](New-ITGateSecurityGroups.Reconstructed.ps1) | Reconstructed | 13 security groups |
| [New-ITGateUsers.Reconstructed.ps1](New-ITGateUsers.Reconstructed.ps1) | Reconstructed | Secure-prompt provisioning template |
| [Set-ITGateGroupMembership.Reconstructed.ps1](Set-ITGateGroupMembership.Reconstructed.ps1) | Reconstructed | Nesting and group model |
| [Set-ITGateLogonHours.Reconstructed.ps1](Set-ITGateLogonHours.Reconstructed.ps1) | Reconstructed | Business-hour logon mask |
| [Disable-ExpiredConsultant.ps1](Disable-ExpiredConsultant.ps1) | Original-derived | Disables expired consultant account |
| [New-DepartmentShares.Reconstructed.ps1](New-DepartmentShares.Reconstructed.ps1) | Reconstructed | SMB shares; separate NTFS review required |
| [Set-AccessBasedEnumeration.Reconstructed.ps1](Set-AccessBasedEnumeration.Reconstructed.ps1) | Reconstructed | ABE for six shares |
| [Set-ITGateGpoRegistrySettings.Reconstructed.ps1](Set-ITGateGpoRegistrySettings.Reconstructed.ps1) | Reconstructed | Evidence-backed GPO registry examples |
| [Create-ShadowCopies.ps1](Create-ShadowCopies.ps1) | Original-derived | VSS snapshot creation/logging |
| [Export-ITGateConfiguration.Reconstructed.ps1](Export-ITGateConfiguration.Reconstructed.ps1) | Reconstructed | Sensitive review-export pattern |
| [Test-ITGateInfrastructure.ps1](Test-ITGateInfrastructure.ps1) | Read-only | Selected infrastructure validation |

Prerequisites vary by script: an elevated Windows PowerShell session, relevant RSAT/server modules, validated target DNs/paths, and explicit permission to change a lab. Never put secrets in source control.
