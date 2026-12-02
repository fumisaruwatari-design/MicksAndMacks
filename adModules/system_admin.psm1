#=====================Logging Function================================

function Write-ServerLog {
    param(
        [string]$FunctionTask
    )

    $LogFolder = "C:\myLogs"
    $LogFile = "C:\myLogs\system_admin.log"

    if (!(Test-Path $LogFolder)) {
        New-Item -Path $LogFolder -ItemType Directory | Out-Null
    }

    $DateTime = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    Add-Content -Path $LogFile -Value "$DateTime - $FunctionTask"
}


function Test-Server {
    Write-Host "Testing Server connection..."

    Write-ServerLog -FunctionTask "Test function started"

    Write-Host "Server connection and logging test completed."

    Write-ServerLog -FunctionTask "Test function completed"
}

#Export-ModuleMember -Function @('Write-ServerLog', 'Test-Server')
#Get-Command Write-ServerLog, Test-Server



#=====================Domain Controller promotion=============================

function Promote-DC {

    $DomainName = "FSmicksandmacks.local"

    $adminPass = Read-Host "Enter DSRM password" -AsSecureString

    Install-WindowsFeature AD-Domain-Services -IncludeManagementTools

    Import-Module ADDSDeployment

    Install-ADDSForest `
        -DomainName $DomainName `
        -CreateDnsDelegation:$false `
        -DomainMode WinThreshold `
        -ForestMode WinThreshold `
        -InstallDNS `
        -DatabasePath "C:\Windows\NTDS" `
        -SafeModeAdministratorPassword $adminPass `
        -Force
}



#Import-Module "C:\Users\Administrator\Documents\MicksAndMacks\adModules\system_admin.psm1" -Force
#Get-Command Write-ServerLog, Test-Server, Promote-DC
<#after exit
Invoke-Command -ComputerName 192.168.100.20 -Credential $cred -ScriptBlock {
    Import-Module "C:\Users\Administrator\Documents\MicksAndMacks\adModules\system_admin.psm1" -Force
    Promote-DC
}
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Domain, PartOfDomain
#>

#=====================Connect to Computer=============================
function Connect-ToComputer {
    param(
        [Parameter(Mandatory = $true)]
        [string]$ComputerName
    )

    $Credential = Get-Credential

    Enter-PSSession -ComputerName $ComputerName -Credential $Credential
}

Export-ModuleMember -Function Connect-ToComputer

Export-ModuleMember -Function @(
    'Write-ServerLog',
    'Test-Server',
    'Promote-DC'
    'Connect-ToComputer'
)

#=====================Add ADUser=============================
