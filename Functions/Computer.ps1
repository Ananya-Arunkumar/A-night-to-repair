. "$PSScriptRoot/Functions/Diagnostics.ps1"

function updateStats($stats){
if ($stats.battery -le 10){
        $stats.systemIntegrity -= 10
        $stats.temperature += 3

    }
    if($stats.ramUsage -ge 80){
        $stats.battery -= 10
        $stats.systemIntegrity -=2
    }
    if($stats.virusLevel -ge 80){
        $stats.systemIntegrity -=50
        $stats.repairProgress -= 20
    }
}
function checkStats($stats){
    Write-Host ""
    Write-Host "========== SYSTEM DIAGNOSTIC =========="
    Write-Host "Battery: $($stats.battery)%"
    Write-Host "Integrity: $($stats.systemIntegrity)%"
    Write-Host "Repair Progress: $($stats.repairProgress)%"
    Write-Host "Temperature: $($stats.temperature) C"
    Write-Host "RAM Usage: $($stats.ramUsage)%"
    Write-Host "Virus Level: $($stats.virusLevel)%"
    updateStats -stats $stats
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

function open{
    param (
        [string]$FileName
    )

    $foundFile = Get-ChildItem -Path ".\Files" -Recurse -File -Filter $FileName | Select-Object -First 1

    if($foundFile){
        if($foundFile.Name -like "*entity*"){
            $script:stats.entityAwareness += 35
            Write-Host "[WARNING: ENTITY AWARENESS INCREASED]" -ForegroundColor Red
        }
        Get-Content -Path $foundFile.FullName
    } else {
        Write-Host "Could not find '$FileName' anywhere inside the files folder" -ForegroundColor Red
    }
}

function navdir{
    Get-ChildItem -Path ".\Files" -Recurse | Select-Object Directory, Name
}

function wait-PlayerCommand {
    $playerInput = Read-Host "`n>"
    $parts = $playerInput -split " ",2

    $command = $parts[0]
    $argument = if ($parts.Count -gt 1) { $parts[1] } else { "" }

    switch ($command.toLower()){
        "navdir" {
            navdir
        }

        "open" {
            open -FileName $argument
        }

        "copy" {
            copyfile -FileName $argument
        }

        "delete" {
            delete -FileName $argument
        }
        default {
            Write-Host "Unknown command, try navdir, open, copy, or delete." -ForegroundColor Red
        }
    }
}

function copyfile{
    param([String]$FileName)

    $file = Get-ChildItem -Path ".\Files" -Recurse -File -Filter $FileName | Select-Object -First 1
    if($file){
        $newPath = Join-Path $file.DirectoryName "RESTORED_$($file.Name)"
        if(Test-Path $newPath){
            Write-Host "Restored Copy already exists!"
        } else {
        Copy-Item -Path $file.FullName -Destination $newPath
        Write-Host "Copied $($file.Name) to RESTORED_$($file.Name)" -ForegroundColor Green
       } 
    }
}

function delete{
    param([string]$FileName)
    
     $file = Get-ChildItem -Path ".\Files" -Recurse -File -Filter $FileName | Select-Object -First 1
    if ($file) {
        Remove-Item -Path $file.FullName
        Write-Host "Deleted $($file.Name)" -ForegroundColor Yellow
    } else {
        Write-Host "File '$FileName' not found" -ForegroundColor Red
    }
}

function repairCamera {
    param(
        [int]$cameraNumber,
        [hashtable]$stats
    )

    if ($cameraNumber -eq 3) {
        Write-Host "Restoring Camera 3..."
        Start-Sleep -Seconds 2
        Write-Host "Camera 3 successfully restored" -ForegroundColor Green

        $script:camera3fixed = $true
    }

    elseif ($cameraNumber -eq 4) {
        Write-Host "ERROR: Camera 4 cannot be restored normally."
        Write-Host "Unknown connection detected." -ForegroundColor Red

        $stats.entityAwareness += 20
    }

    else {
        Write-Host "Invalid camera number."
    }
}