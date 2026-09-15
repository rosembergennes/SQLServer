# Importa o módulo do Active Directory
Import-Module ActiveDirectory

# =========================================================
# 1. SENHAS
# =========================================================

$SenhaSvc = ConvertTo-SecureString "Linux@100" -AsPlainText -Force
$SenhaDba = ConvertTo-SecureString "Linux@100" -AsPlainText -Force


# =========================================================
# 2. CONTA DE SERVIÇO DO SQL SERVER
# =========================================================

New-ADUser `
    -Name "SQL Server Service" `
    -GivenName "SQL" `
    -Surname "Service" `
    -SamAccountName "svc_sqlserver" `
    -UserPrincipalName "svc_sqlserver@ALWAYSON.LOCAL" `
    -Description "Conta de serviço utilizada pelo SQL Server Database Engine nos nós LAB-SQL01 e LAB-SQL02 do laboratório Always On." `
    -AccountPassword $SenhaSvc `
    -Enabled $true `
    -PasswordNeverExpires $true `
    -CannotChangePassword $true


# =========================================================
# 3. CONTA ADMINISTRATIVA DO DBA
# =========================================================

New-ADUser `
    -Name "DBA Lab" `
    -GivenName "DBA" `
    -Surname "Lab" `
    -SamAccountName "dba_lab" `
    -UserPrincipalName "dba_lab@ALWAYSON.LOCAL" `
    -Description "Conta administrativa utilizada pelo DBA para administração dos servidores SQL Server e do laboratório Always On." `
    -AccountPassword $SenhaDba `
    -Enabled $true `
    -ChangePasswordAtLogon $false


# =========================================================
# 4. CONFIRMAÇÃO
# =========================================================

Get-ADUser svc_sqlserver -Properties Description,PasswordNeverExpires,CannotChangePassword |
    Select-Object Name,SamAccountName,Enabled,PasswordNeverExpires,CannotChangePassword,Description

Get-ADUser dba_lab -Properties Description |
    Select-Object Name,SamAccountName,Enabled,Description