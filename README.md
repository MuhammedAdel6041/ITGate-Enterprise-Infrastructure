# ITGate — Enterprise Windows Server Infrastructure

![ITGate project cover](Screenshots/01-project-cover.png)

A documented **Windows Server 2019 enterprise infrastructure simulation** completed as a practical MCSA training project at IT Gate. The project turns business requirements into a single-server lab covering centralized identity, DNS, DHCP, file services, Group Policy, Windows deployment, and selected recovery workflows.

> **Evidence boundary:** This is an as-built portfolio of a simulated lab, not a production deployment guide. Claims are based on the verified configuration export dated 15 December 2026 and the public project report. Raw exports, credentials, account inventories, logs, VM files, and backup archives are excluded.

## Business requirements and objectives

The simulated company required centralized identities, automatic addressing and name resolution, department access control, user restrictions, Windows deployment, and recoverable data. IT administrators required broad lab administration while ordinary users, managers, and a temporary finance consultant received role-specific access.

- Build a Windows Server 2019 domain environment for five departments.
- Provision accounts and group-based access without publishing personal account data.
- Provide AD DS, DNS, DHCP, SMB, advanced NTFS permissions, ABE, and targeted drive maps.
- Apply documented Group Policy controls and security auditing.
- Demonstrate one Windows 10 Pro PXE deployment and file-level recovery.

Read [Business Requirements](Documentation/Business-Requirements.md) and [Project Scope](Documentation/Project-Scope.md).

## Verified project statistics

| Metric | Verified snapshot |
| --- | ---: |
| Company user accounts | 105 |
| Enabled / disabled accounts | 102 / 3 |
| Custom company OUs | 21 |
| Custom security groups | 13 |
| Group Policy Objects | 14 |
| Custom / default GPOs | 12 / 2 |
| Reviewed configuration-export files | 123 |
| SMB shares | 6 |
| Recorded domain clients | 2 |

The AD counts were recalculated from the exported UTF-16LE XML objects. The built-in **Domain Controllers** OU is excluded from the company-OU count. `ITGate-FinalExport.zip` passed an integrity test and its SHA-256 matched the internal report.

## Infrastructure architecture

[![Network topology](Architecture/Network-Topology.svg)](Architecture/Network-Topology.svg)

| Layer | Implemented design |
| --- | --- |
| Virtualization | VMware Workstation on Linux |
| Primary network | NAT-backed VMnet10 private segment |
| Secondary segment | VMnet20 prepared but inactive |
| Core server | AD DS, DNS, DHCP, File Services, WDS, Windows Server Backup |
| Endpoints | One manually joined Windows 10 Pro client and one PXE-deployed client |
| Management | Server Manager, AD tools, GPMC, PowerShell, Task Scheduler |

The lab used **one Windows Server VM** hosting multiple roles. It did not implement redundant domain controllers, high availability, RAID, VPN, production scale, or physical VLAN tagging. See [Architecture](Architecture/README.md).

## Technology stack

Windows Server 2019 Standard (Desktop Experience) · Windows 10 Pro · VMware Workstation · AD DS · DNS · DHCP · Group Policy · SMB/NTFS/ABE · WDS/PXE · Windows Server Backup · VSS/Shadow Copies · PowerShell.

## Implemented services

### Active Directory and automation

The final design recorded one `itgate.local` forest/domain at Windows Server 2016 functional levels. The single DC held all FSMO roles and was a Global Catalog. The company hierarchy contains Sales, IT, HR, Finance, and Managers, represented by 21 custom OUs and 13 custom security groups.

Future IT accounts were deliberately disabled. A finance consultant had an expiration date and scheduled disable process. Non-IT users were restricted to Sunday–Thursday, 09:00–17:00 Cairo logon hours without forced logoff. See [Active Directory](Active-Directory/README.md) and [PowerShell Scripts](PowerShell-Scripts/README.md).

### File server and access control

Six SMB shares — Sales, IT, HR, Finance, Managers, and Public — used share permissions, root NTFS ACLs, and Access-Based Enumeration. The model used department/manager groups, `CREATOR OWNER`, and `OWNER RIGHTS` to support creation while preventing ordinary-user deletion and rename operations. See [File Server](File-Server/README.md).

### Group Policy and security hardening

The final environment contained 14 GPOs: 12 custom policies and two defaults. Controls included password policy, 600-second inactivity lock, Defender real-time protection, AutoRun/AutoPlay restrictions, a login banner, targeted drive mappings, user-interface restrictions, and advanced-audit configuration. See [Group Policy](Group-Policy/README.md) and [Security Hardening](Security-Hardening/README.md).

### Windows deployment and recovery

WDS used a Windows 10 x64 boot image and Windows 10 Pro install image. One virtual PXE deployment with automatic naming and domain join was recorded. Windows Server Backup recorded a historical file recovery test; VSS automation recorded six successful volume snapshots. This does **not** claim unattended deployment, 50-device rollout, full server restore, or bare-metal recovery. See [WDS](WDS/README.md) and [Backup & Recovery](Backup-Recovery/README.md).

## Validation results

| Area | Recorded result | Evidence type |
| --- | --- | --- |
| Archive | 123 files; integrity test passed | Re-verified source archive |
| AD inventory | 105 users; 102 enabled; 3 disabled; 21 OUs; 13 groups | Re-verified XML export |
| DHCP / DNS | Active primary scope; zones and forwarder exported | Export-backed |
| Shares / ABE | Six shares with final ABE values | Export-backed |
| GPO | 14 reports, links, filtering, values | Export-backed; not every endpoint result proven |
| WDS | Authorized configuration and one PXE client recorded | Export-backed + historical test |
| Backup | File recovery recorded | Historical test only |
| Full server restore | Not tested | Explicit limit |

## Selected implementation screenshots

| Evidence | Screenshot |
| --- | --- |
| DHCP scopes | [Open](Screenshots/02-dhcp-scopes.png) |
| AD OU structure | [Open](Screenshots/03-active-directory-ous.png) |
| Shares | [Open](Screenshots/04-file-server-shares.png) |
| NTFS permissions | [Open](Screenshots/05-advanced-ntfs-permissions.png) |
| All GPOs | [Open](Screenshots/06-all-gpos.png) |
| Drive mapping | [Open](Screenshots/07-drive-mapping.png) |
| WDS / naming | [Open](Screenshots/08-wds-server.png) · [Open](Screenshots/09-wds-automatic-computer-naming.png) |
| Backup versions | [Open](Screenshots/10-backup-versions.png) |

## Repository structure

```text
Architecture/             SVG diagrams and architecture notes
Documentation/           Public, sanitized documentation and portfolio PDF
PowerShell-Scripts/      Read-only, original-derived, and reconstructed scripts
Network-Infrastructure/  VMware, DNS, DHCP, connectivity
Active-Directory/        Domain, OU, groups, lifecycle
File-Server/             Shares, NTFS, ABE, access model
Group-Policy/            All 14 final GPOs
Security-Hardening/      Controls and caveats
WDS/                     PXE implementation and limits
Backup-Recovery/         Backup, VSS, tasks, recovery scope
Troubleshooting/         Evidence-aware incident records
Screenshots/             Reviewed authentic evidence
```

## Documentation

[Public portfolio PDF](Documentation/ITGate-Enterprise-Infrastructure-Public-Portfolio.pdf) · [Implementation Summary](Documentation/Implementation-Summary.md) · [Project Results](Documentation/Project-Results.md) · [Known Limitations](Documentation/Known-Limitations.md) · [Troubleshooting](Troubleshooting/README.md)

## Known limitations and future improvements

The lab has a single DC and VM host, backup on the same virtual disk, no full recovery test, no real VLAN tagging, and no high-availability design. The next iteration should add redundant DCs, least-privilege delegation, separate administrative identities, off-host immutable backups, tested recovery, a controlled provisioning network, and stronger application/credential controls.

## Author and acknowledgements

**Mohamed Adel**  
Practical MCSA enterprise infrastructure simulation · December 2026

Completed as part of Windows Server Administration training at **IT Gate**. Special thanks to **Eng. Jonathan Maged Louis** for practical guidance, technical instruction, and mentorship throughout the project.
