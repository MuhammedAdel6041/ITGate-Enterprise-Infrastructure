# Business Requirements

## Scenario

ITGate is a simulated single-branch company requiring centralized user, computer, group, and policy administration for Sales, IT, HR, Finance, and Managers. The project goal was to design an infrastructure from requirements rather than simply install server roles.

| Area | Requirement interpreted for the lab |
| --- | --- |
| Identity | Central user, computer, group, and policy management through AD DS |
| Access | Department resources restricted by role; IT owns administration/deletion |
| Network | Automatic addressing, internal DNS, NAT-backed external access |
| Security | Restrictions for ordinary users, wallpaper, and selected hardening |
| Operations | Windows deployment, repeatable task automation, backup/recovery |

## Key decisions

- The active DHCP range became `192.168.10.20–192.168.10.200`; this superseded an earlier `.1–.50` proposal.
- “VLAN10/VLAN20” are logical VMware segment labels. Only VMnet10 was active; no physical/802.1Q VLAN tagging was implemented.
- The temporary finance consultant is disabled after expiry, not deleted.
- Fifty workstations were part of the scenario; one PXE virtual deployment was tested.
- Backup evidence is limited to file recovery, not full server recovery.
