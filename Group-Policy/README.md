# Group Policy

The final environment recorded **14 GPOs**: 12 custom policies and two built-in defaults. Configuration reports prove final settings, links, and filtering; they do not prove effective application on every client.

| GPO | Purpose / final settings | Link and scope | GUI path | Verification / caveat |
| --- | --- | --- | --- | --- |
| Default Domain Policy | 14 chars, 24 history, min age 1 day, no max age, complexity on, reversible encryption off, lockout 0 | Domain; Authenticated Users | Computer → Policies → Windows Settings → Security Settings → Account Policies | `Get-ADDefaultDomainPasswordPolicy`; zero lockout is lab-only |
| Default Domain Controllers Policy | Default DC security rights/options; recorded SMB signing | Domain Controllers OU | Computer → Policies → Windows Settings → Security Settings → Local Policies | `Get-GPOReport`; retain default policy purpose |
| ITGate-Block-CMD | Prevent command prompt; script processing not disabled | Company OU; `SG-Restricted-Users` | User → Admin Templates → System | `gpresult`; UI control only |
| ITGate-Block-PowerShell | Blocks powershell.exe, ISE, pwsh.exe | Company OU; restricted users | User → Admin Templates → System → Don't run specified apps | `gpresult`; name-based restriction bypassable |
| ITGate-Restrict-ControlPanel | Blocks control.exe; dummy allowed Control Panel list | Company OU; restricted users | User → Admin Templates → System / Control Panel | `gpresult`; Settings not fully blocked |
| ITGate-Block-USB | Deny read/write to removable disks | Company OU; restricted users | User → Admin Templates → System → Removable Storage | `gpresult`; keyboard/mouse unaffected |
| ITGate-Desktop-Wallpaper | UNC wallpaper, Fill, prevent change | Company OU | User → Admin Templates → Desktop / Personalization | `Test-Path` + historical client result |
| ITGate-Department-DriveMapping | S/I/H/F/M persistent Replace maps, group-targeted | Company OU; item-level targeting | User → Preferences → Windows Settings → Drive Maps | `gpupdate`, `gpresult`, `net use` |
| ITGate-Public-DriveMapping | P persistent Replace map for Public | Company OU; `SG-Public-Access` | User → Preferences → Windows Settings → Drive Maps | Share + NTFS access still required |
| ITGate-Automatic-Screen-Lock | Machine inactivity limit: 600 seconds | Domain | Computer → Security Options | Temporary 60-second conflict was repaired/restored |
| ITGate-Windows-Defender | “Turn off antivirus” and “turn off real-time protection” disabled | Domain | Computer → Windows Defender Antivirus | `Get-MpComputerStatus` |
| ITGate-Advanced-Audit-Policy | Advanced categories plus force-subcategory override | Domain | Computer → Advanced Audit Policy | `auditpol`; effective-policy discrepancy recorded |
| ITGate-Disable-AutoRun-AutoPlay | No AutoRun commands; AutoPlay off on all drives | Domain | Computer → AutoPlay Policies | `gpresult` / registry report |
| ITGate-Login-Security-Banner | Authorized-access legal notice | Domain | Computer → Security Options | `legalnoticecaption` / `legalnoticetext` |

## Drive mapping detail

S: `\PDCSales` · I: `\PDCIT` · H: `\PDCHR` · F: `\PDCFinance` · M: `\PDCManagers` · P: `\PDCPublic`.

```powershell
Get-GPO -All | Select DisplayName,GpoStatus,Id
Get-GPInheritance -Target 'DC=itgate,DC=local'
Get-GPInheritance -Target 'OU=ITGate-Company,DC=itgate,DC=local'
gpresult /h C:gpresult.html
```
