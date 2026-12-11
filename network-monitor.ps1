
param(
    [int]$Interval = 1
)

$Adapters = @('Ethernet', 'Wi-Fi')

$Previous = @{}
Get-NetAdapterStatistics -Name $Adapters -ErrorAction Stop |
    ForEach-Object {
        $Previous[$_.Name] = $_.ReceivedBytes
    }

try {
    while ($true) {
        Start-Sleep -Seconds $Interval

        $Current = Get-NetAdapterStatistics -Name $Adapters
        $Results = foreach ($Adapter in $Current) {
            $Delta = $Adapter.ReceivedBytes - $Previous[$Adapter.Name]
            $Speed = $Delta / 1MB / $Interval

            $Previous[$Adapter.Name] = $Adapter.ReceivedBytes

            [PSCustomObject]@{
                Interface = $Adapter.Name
                Speed     = $Speed
            }
        }

        Clear-Host
        Write-Host "Network download speed (MB/s)" -ForegroundColor Cyan
        Write-Host "--------------------------------"

        foreach ($Result in $Results) {
            Write-Host ("{0,-12} {1,8:N2} MB/s" -f `
                $Result.Interface, $Result.Speed)
        }

        $Total = ($Results | Measure-Object Speed -Sum).Sum

        Write-Host "--------------------------------"
        Write-Host ("{0,-12} {1,8:N2} MB/s" -f "TOTAL", $Total) `
            -ForegroundColor Green

        Write-Host "`nPress Ctrl+C to exit" -ForegroundColor DarkGray
    }
}
finally {
    Write-Host "`nMonitor stopped."
}
