# Project Results

| Area | Final recorded result | Evidence classification |
| --- | --- | --- |
| Archive | 123 files; integrity test passed | Re-verified source archive |
| Active Directory | 105 accounts, 102 enabled, 3 disabled, 21 company OUs, 13 custom groups | Re-verified XML export |
| Domain platform | One DC; all FSMO roles and Global Catalog on PDC | Export-backed |
| Network | Active DHCP primary scope, inactive secondary scope, zones/forwarder | Export-backed |
| File services | Six shares, root ACL exports, ABE final state | Export-backed |
| Policy | 14 GPO reports with links/filtering/settings | Export-backed |
| WDS | Authorized, boot/install image metadata, one PXE client recorded | Export-backed + historical result |
| Backup | File recovery test recorded | Historical result only |
| Shadow copies | Six PASS log entries | Original script log |

## Repository-preparation checks

- Source scan excluded this destination repository.
- `ITGate-FinalExport.zip` passed `unzip -t`.
- SHA-256 matched the internal report: `d32bfa1ec900cf58a5b6ca8bc46b12674b96dbeabc00e32fdb86ccf289f801ed`.
- Statistics were recalculated from the exported AD XML.
- Included screenshots were manually inspected for public relevance; raw exports and sensitive material were not copied.

## What is not proven

The source does not prove effective policy on every endpoint, full recovery, 50-device WDS scale, application compatibility with restrictive ACLs, or production resilience. This repository states those boundaries rather than inferring success.
