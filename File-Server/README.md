# File Server

## Shares and access model

Six SMB shares were documented: Sales, IT, HR, Finance, Managers, and Public. Domain Admins and `SG-IT-Admins` had Full Control at the share layer, while relevant department groups had Change access. ABE was enabled on all six shares; it reduces visibility but does not replace authorization.

| Resource | Intended access |
| --- | --- |
| Sales / HR / Finance / Managers | Corresponding users/managers; IT administration |
| IT | IT manager and IT administration |
| Finance | Includes temporary finance consultant |
| Public | `SG-Public-Access` |

## NTFS behavior

The root ACLs used SYSTEM, Administrators, and IT admins as Full Control. Department groups had Read & Execute plus create/append behavior. `CREATOR OWNER` received Write + Read & Execute without Delete; `OWNER RIGHTS` limited implicit owner DACL changes. The initial `CREATOR OWNER: Modify` model was replaced because owners could delete.

This design was tested for ordinary-user deletion/rename restrictions. It does not prove every child ACL, manager edit requirement, or application save workflow.

```powershell
Get-SmbShare -Name Sales,IT,HR,Finance,Managers,Public | Select Name,Path,FolderEnumerationMode
Get-SmbShareAccess -Name HR
Get-Acl H:HR -Audit | Format-List Owner,AreAccessRulesProtected,AccessToString,AuditToString
```

Department and Public drive maps were delivered through GPO Preferences. Finance targeting and the Managers mapping were repaired after review.
