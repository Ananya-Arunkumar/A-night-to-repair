. "$PSScriptRoot/Functions/Diagnostics.ps1"

function checkStats($stats){
    Write-Host ""
    Write-Host "========== SYSTEM DIAGNOSTIC =========="
    Write-Host "Battery: $($stats.battery)%"
    Write-Host "Integrity: $($stats.systemIntegrity)%"
    Write-Host "Repair Progress: $($stats.repairProgress)%"
    Write-Host "Temperature: $($stats.temperature) C"
    Write-Host "RAM Usage: $($stats.ramUsage)%"
    Write-Host "Virus Level: $($stats.virusLevel)"
}

function taskManager{
    Write-Host "[1] Kernel - 12% CPU Use"
    Write-Host "[2] Facebook - 20% CPU Use"
    Write-Host "[3] Thermal Camera - 11% CPU Use"
    Write-Host "[4]Security System - 30% CPU Use"
    Write-Host "[5] Map Software - 15% CPU Use"
    Write-Host "[6] Network Server - 2% CPU Use"
    Write-Host "[7] Spotify - 9% CPU Use"
    Write-Host "[8] CCTV Cameras - 1% CPU Use"
}

function open(){

}