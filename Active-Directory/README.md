# Active Directory

## Domain platform

| Property | Recorded state |
| --- | --- |
| Domain / NetBIOS | `itgate.local` / `ITGATE` |
| Forest/domain | Single forest, single domain |
| Functional levels | Windows Server 2016 domain and forest |
| DCs / Global Catalog | One PDC / enabled |
| FSMO | All five roles held by PDC |

## Organization and lifecycle

`ITGate-Company` contains Sales, IT, HR, Finance, and Managers. Each department has Users, Groups, and Computers child OUs: **21 custom company OUs** total. The three prepared IT accounts were disabled at export. The finance consultant had a scheduled disable after expiry; it was not deleted. Non-IT accounts used Sunday–Thursday, 09:00–17:00 Cairo logon hours; IT was exempt.

Thirteen custom global security groups implement department access, manager access, IT administration, consultant access, Public access, and restricted-user GPO targeting. The lab nested `SG-IT-Admins` into Domain Admins, which is documented as a training simplification—not an enterprise privilege model.

Two Windows 10 clients were recorded in the default Computers container: one manually joined and one joined during the WDS test.

```powershell
Get-ADDomain
Get-ADForest
netdom query fsmo
Get-ADDomainController -Filter * | Select Name,IsGlobalCatalog
Get-ADOrganizationalUnit -Filter * -SearchBase 'OU=ITGate-Company,DC=itgate,DC=local'
```
