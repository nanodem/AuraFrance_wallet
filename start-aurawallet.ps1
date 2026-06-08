$projectPath = "C:\Users\Abonmer\Downloads\AuraFrance_wallet\AuraFrance_wallet"
Set-Location $projectPath

# Start the Node server if port 8080 is not already in use
$portCheck = Test-NetConnection -ComputerName 127.0.0.1 -Port 8080 -WarningAction SilentlyContinue
if (-not $portCheck.TcpTestSucceeded) {
    $nodePath = (Get-Command node.exe -ErrorAction Stop).Source
    Start-Process -FilePath $nodePath -ArgumentList "server.js" -WorkingDirectory $projectPath -WindowStyle Hidden
}

# Start localtunnel for global access to port 8080
Start-Process -FilePath "cmd.exe" -ArgumentList "/c npx --yes localtunnel --port 8080 --subdomain aurafrancewallet" -WorkingDirectory $projectPath -WindowStyle Hidden

# Wait briefly so the tunnel can establish
Start-Sleep -Seconds 5

Write-Output "AuraFrance wallet startup script launched. Visit https://afraid-ape-30.loca.lt if the tunnel is active."