# Network Infrastructure

## VMware and addressing

| Component | Recorded final state |
| --- | --- |
| Hypervisor | VMware Workstation on Linux |
| Active network | VMnet10 NAT, `192.168.10.0/24` |
| Server | Static `192.168.10.10/24`; DNS loopback after DNS role |
| NAT gateway | `192.168.10.2` |
| Clients | Windows DHCP leases and internal DNS |
| Secondary segment | VMnet20, `192.168.20.0/24`, inactive |
| VMware DHCP | Disabled to avoid competing leases |

## DHCP

| Scope | State | Range | Lease |
| --- | --- | --- | --- |
| ITGate-VLAN10 | Active | `192.168.10.20–192.168.10.200` | 8 days |
| ITGate-VLAN20 | Inactive | `192.168.20.20–192.168.20.200` | 8 days |

The active scope supplied gateway `.2`, DNS `.10`, domain suffix `itgate.local`, and a 691200-second lease. Two active leases were present at export.

## DNS and verification

AD-integrated forward/reverse zones used secure dynamic updates. The server had an external `8.8.8.8` forwarder; clients continued to use internal DNS for directory discovery.

```powershell
Get-NetIPConfiguration
Get-DhcpServerInDC
Get-DhcpServerv4Scope
Get-DhcpServerv4Lease -ScopeId 192.168.10.0
Get-DnsServerZone
Get-DnsServerForwarder
Resolve-DnsName pdc.itgate.local
Resolve-DnsName 192.168.10.10 -Type PTR
Test-NetConnection 192.168.10.10 -Port 389
```

A ping failure was corrected with scoped ICMPv4 firewall rules. ICMP is not proof that directory or other TCP services work.
