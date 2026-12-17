# Implementation Summary

VMware Workstation supplied a NAT-backed private network. Windows DHCP was the only DHCP service on the active segment; the core server used a fixed address and then hosted AD DS, AD-integrated DNS, DHCP, SMB file services, WDS, and backup features.

The `itgate.local` domain was a single forest/domain with Windows Server 2016 functional levels. A company root OU plus five departments and Users/Groups/Computers child OUs produced 21 custom company OUs. Thirteen custom security groups drove file access and policy targeting.

Six SMB shares used share access, root NTFS ACLs, and ABE. GPOs delivered restrictions, wallpaper, group-targeted drive mappings, password policy, endpoint controls, and auditing configuration. WDS deployed Windows 10 Pro to one PXE virtual client; Windows Server Backup recorded a file recovery scenario; shadow-copy automation recorded six successful volumes.

Only two original project scripts were available in the export: consultant disabling and shadow-copy creation. The rest of this repository’s scripts are marked **Reconstructed** and should only be used in a new isolated lab after review.
