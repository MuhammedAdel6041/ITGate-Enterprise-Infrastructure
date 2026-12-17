# Windows Deployment Services

| Setting | Recorded state |
| --- | --- |
| Mode | Native, AD-integrated |
| RemoteInstall | `W:RemoteInstall` |
| Authorization | Authorized |
| DHCP coexistence | WDS does not listen on DHCP ports; option 60 configured |
| PXE answer policy | Answers known and unknown clients; no delay |
| Boot image | ITGate - Windows 10 Boot (x64) |
| Install image | Windows 10 Pro / ITGate-Windows-10 |
| Naming policy | `ITGATE-PC-%02#` |
| Automatic domain join | Enabled; default Computers container |
| WDS unattend files | Disabled |

A new UEFI VM PXE-booted without an ISO, installed Windows, and resulted in `ITGATE-PC-01`; the project history records domain login, policy, and mapped-drive checks afterward.

**Not claimed:** unattended installation, 50-device deployment, multicast performance testing, or production device approval. The environment accepted unknown clients, which is a lab convenience that should be replaced by approval/prestaging and a restricted provisioning network.

```powershell
Get-Service WDSServer
wdsutil /Get-Server /Show:Config
Get-WdsBootImage
Get-WdsInstallImage
```
