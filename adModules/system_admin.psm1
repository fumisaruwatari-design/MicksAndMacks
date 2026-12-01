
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

Export-ModuleMember -Function @('Write-ServerLog', 'Test-Server')
