# Troubleshooting

The project history distinguishes confirmed fixes from uncertain causes. Where a root cause was not proven, this document says so.

| Incident | Investigation / root cause | Solution | Verification and lesson |
| --- | --- | --- | --- |
| Network connectivity failure | Inbound ICMP was not permitted | Scoped ICMPv4 firewall rules on server/client | Ping passed; test TCP services separately |
| Wallpaper UNC issue | UNC typo confirmed | Corrected UNC path | `Test-Path` true; wallpaper historically confirmed |
| Control Panel restriction | Original policy did not block tested path | Added `RestrictCpl` dummy item and `control.exe` block | Categories visible, content blocked; test exact user path |
| Drive mapping | Finance filters wrong; M mapping missing | Backed up mapping XML; corrected filtering/mapping | Historical 61/61 result; validate targeting + access |
| NTFS deletion | CREATOR OWNER Modify granted deletion | Replaced with Write + Read & Execute | Deletion/rename restriction tested |
| WDS wizard timeout | WDSServer stopped | Automatic startup, start, reboot | Service later running |
| PXE credentials | Incorrect domain credential format | Corrected format | Deployment completed historically |
| Screen lock conflict | Conflicting settings | Removed conflict, tested 60, restored 600 | Final value 600 seconds |
| Audit policy | GPO configured; effective audit initially missing; cause not proven | Local `auditpol` configuration | Values persisted; configuration ≠ effective proof |
| Forced VM shutdown | Event 41/6008 and DFSR recovery | Allowed recovery; ran SYSVOL checks | Health checks passed after recovery |
| ADWS initialization | Likely timing; not proven | Retried with fresh PowerShell/explicit server | Later query succeeded |
| DHCP authorization | Historical authorization lookup issue; exact cause not preserved | Final DHCP authorized | Authorized scopes/leases exported |
| ABE inconsistency | HR/Finance not set to AccessBased | Set both to AccessBased | All six final values checked |

The shared discipline: isolate the failing layer, inspect actual state, make one targeted change, retest, and document uncertainty.
