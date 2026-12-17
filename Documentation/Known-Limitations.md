# Known Limitations

| Limitation | Why it matters | Next step |
| --- | --- | --- |
| Single DC / single host | One fault domain covers identity, DNS, DHCP, file services, WDS | Add a second DC and separate critical roles |
| Backup on same virtual disk | Does not resist host/VMDK loss or ransomware | Use independent immutable off-host backups and test recovery |
| Full recovery not tested | File restore does not prove bare-metal/system-state recovery | Run a controlled recovery exercise |
| WDS accepts unknown clients | Lab convenience, unsafe in production | Prestage/approve devices and restrict provisioning network |
| Logical VLAN labels only | No network segmentation proof | Design actual tagged/routed networks if required |
| IT in Domain Admins | Excessive privilege | Delegate least privilege and separate admin identities |
| UI restrictions | Not a strong execution-control boundary | Evaluate WDAC/AppLocker and privilege design |
| Audit GPO discrepancy | Effective settings initially differed | Investigate policy processing and verify end-to-end |
| ACL save behavior | Some apps require rename/delete on save | Run application compatibility tests |
