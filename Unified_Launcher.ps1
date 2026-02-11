$action = $args[0]
$saveUrl = "https://pastebin.com/raw/1jPPAir1"
$setupUrl = "https://pastebin.com/raw/yjkCULLe"

if ($action -eq "SAVE") {
    Write-Host "Syncing SAVE script..." -ForegroundColor Cyan
    (Invoke-WebRequest -Uri $saveUrl -UseBasicParsing).Content | IEX
} elseif ($action -eq "SETUP") {
    Write-Host "Syncing SETUP script..." -ForegroundColor Cyan
    (Invoke-WebRequest -Uri $setupUrl -UseBasicParsing).Content | IEX
}
