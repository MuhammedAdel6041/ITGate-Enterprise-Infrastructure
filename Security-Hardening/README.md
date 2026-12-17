# Security Hardening

| Control | Recorded final state | Boundary |
| --- | --- | --- |
| Passwords | 14 chars, history 24, complexity enabled, reversible encryption disabled | Lockout threshold 0 is not a production baseline |
| Privileged access | IT-admin group nested in Domain Admins | Replace with delegated least privilege/separate admin identities |
| UI controls | CMD, PowerShell, Control Panel, USB restrictions for restricted users | Not strong security boundaries |
| Endpoint protection | Defender antivirus and real-time protection enabled | Requires ongoing platform/update validation |
| Session control | 600-second inactivity lock | Verify precedence/effective endpoint behavior |
| Media controls | AutoRun/AutoPlay disabled | Common baseline control |
| Visibility | Logon, account/group, file-system, policy-change auditing | Central effective policy initially differed |

The project recorded file-system SACLs for creation and delete-related activity and selected Security-log evidence. GPO configuration initially did not match `auditpol` output, so a local remediation was applied; the root cause was not proven. This repository documents that uncertainty.

MFA, LAPS, AppLocker, WDAC, and a production privileged-access workflow were not implemented. ABE is not authorization, and the consultant was not restricted to a dedicated workstation.

```powershell
Get-ADDefaultDomainPasswordPolicy
Get-MpComputerStatus | Select AntivirusEnabled,RealTimeProtectionEnabled,AMServiceEnabled
auditpol /get /category:*
Get-WinEvent -FilterHashtable @{LogName='Security';Id=4663,5145} -MaxEvents 20
```
