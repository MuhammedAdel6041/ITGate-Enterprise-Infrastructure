# Architecture

These diagrams document the final recorded lab design. They show a **single Windows Server** hosting the core roles and intentionally do not imply redundancy, dedicated role servers, or physical VLAN tagging.

| Diagram | Purpose |
| --- | --- |
| [Network Topology](Network-Topology.svg) | VMware NAT segment, core server, and two domain clients |
| [Active Directory Architecture](Active-Directory-Architecture.svg) | Domain, departments, group model, lifecycle controls |
| [File Server Architecture](File-Server-Architecture.svg) | SMB, NTFS, ABE, role-based access |
| [Security Architecture](Security-Architecture.svg) | Policy layers and hardening boundaries |
| [Deployment & Recovery](Deployment-Recovery.svg) | PXE/WDS plus file-level recovery boundaries |

Navy represents the core Windows management plane. Teal represents logical flow. “VLAN10”/“VLAN20” are recorded VMware lab labels, not 802.1Q tags.
