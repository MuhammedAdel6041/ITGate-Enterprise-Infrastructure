# Backup and Recovery

## Windows Server Backup

Windows Server Backup was scheduled daily at 21:00. The documented selection included Bare Metal Recovery, System State, EFI/Recovery, and OS/data volumes, while the B: backup volume was excluded from selection. The backup target shared the same virtual disk.

A historical file recovery scenario for `H:Backup-Test.txt` was recorded after deletion, restoring to its original location with ACL restoration. This is evidence of **file recovery only**.

## Shadow Copies and scheduled tasks

The original shadow-copy script created client-accessible VSS snapshots for S:, I:, H:, F:, M:, and P:. Its source log recorded six PASS entries. The recorded scheduled tasks were:

| Task | Schedule / principal |
| --- | --- |
| ITGate-Disable-ExpiredConsultant | 1 February 2027 00:00; SYSTEM |
| ITGate-ShadowCopies | Sunday–Thursday 09:00 and 13:00; SYSTEM / highest privileges |

Tasks were manually run during the lab; future scheduled runs were not evidence at export.

## Limits

Shadow Copies are not independent backups. The project did not test a full server, bare-metal, system-state, or disaster recovery. An external VM copy existed separately, but its integrity was not independently verified in the source materials.

```powershell
wbadmin get versions -backupTarget:B:
vssadmin list shadows
vssadmin list shadowstorage
Get-ScheduledTask -TaskName ITGate-*
```
