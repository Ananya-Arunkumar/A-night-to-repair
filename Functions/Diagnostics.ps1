. "$PSScriptRoot/Functions/Computer.ps1"

function charge($stats){
    if($stats.battery -ge 100){
        Write-Host "Battery is already full"
    } else {
        Write-Host "Charging..."
        $stats.battery = 100
        Start-Sleep -Seconds 5 
        Write-Host "Battery Successfully Charged"
    }
}

function coolDown($stats) {
    Write-Host "Reduce workload! End four unnecessary tasks now!"
    Write-Host ""
    taskManager
    Write-Host ""
    Write-Host "Which 4 tasks are you ending?"
    $removedTasks = @()
    while($removedTasks.Count -lt 4){
        $remove = Read-Host "Enter Task Number: "

        if($remove -notin @(2,3,5,7)){
            Write-Host "WARNING: Cannot end necessary procedure"
        } elseif ($remove -in $removedTasks) {
            Write-Host "Task has already been terminated"
        } else {
            $removedTasks += $remove
            Write-Host "Task $remove successfully terminated"
            Write-Host "Tasks remaining: $((4-$removedTasks.Count))"
        }
    }
    $stats.temperature = 30
    $stats.ramUsage = 15
    
    Write-Host ""
    Write-Host "Computer has cooled down"
    $stats.entityAwareness += 5
}

function Task1{
    param(
        [hashtable]$stats
    )
    
    Write-Host ""
    Write-Host "========== DATABASE RECOVERY ==========" -ForegroundColor Cyan
    Write-Host "The guest database is corrupted."
    Write-Host "Your objective is to restore a working copy."
    Write-Host ""
    Write-Host "Available commands: "
    Write-Host "navdir"
    Write-Host "open <filename>"
    Write-Host "copyfile <filename>"
    Write-Host "delete <filename>"

    
    while($true){
        wait-PlayerCommand -stats $stats
        
        $restoredFile = Test-Path ".\Files\Guest_Database\RESTORED_guest_records_CORRUPTED.txt"
        $corruptedFile = Test-Path ".\Files\Guest_Database\guest_records_CORRUPTED.txt"
        
        if ($stats.entityAwareness -ge 100){
            Write-Host ""
            Write-Host "========================================" -ForegroundColor Red
            Write-Host "         UNKNOWN ENTITY DETECTED        " -ForegroundColor Red
            Write-Host "========================================" -ForegroundColor Red
            Write-Host "The screen begins to flicker..."
            Start-Sleep -Seconds 2
            Write-Host "The computer is no longer responding."
            Start-Sleep -Seconds 2
            Write-Host "GAME OVER" -ForegroundColor Red

            return $false
        }

        if ($restoredFile -and -not $corruptedFile) {
            Write-Host "DATABASE RESTORED!" -ForegroundColor Green
            $stats.repairProgress += 25
            Start-Sleep -Seconds 2
            return $true
        }
    }
}

function Task2{
    param(
        [hashtable]$stats
    )

    $script:camera3Fixed = $false
    $script:securityRestarted = $false
    $script:camera4Safe = $false

    Write-Host "========== SECURITY SYSTEM REPAIR =========="
    Write-Host "The motel security system is malfunctioning."
    Write-Host "Inspect the system and restore its functionality."
    Write-Host "Available commands: "
    Write-Host "navdir"
    Write-Host "open <filename>"
    Write-Host "repairCamera <cameraNumber>"
    Write-Host "investigate <cameraNumber>"
    Write-Host "restartSecurity"

    while ($true) {
        wait-PlayerCommand -stats $stats
        if ($stats.entityAwareness -ge 100){
            Write-Host ""
            Write-Host "========================================" -ForegroundColor Red
            Write-Host "         UNKNOWN ENTITY DETECTED        " -ForegroundColor Red
            Write-Host "========================================" -ForegroundColor Red
            Write-Host "The screen begins to flicker..."
            Start-Sleep -Seconds 2
            Write-Host "The computer is no longer responding."
            Start-Sleep -Seconds 2
            Write-Host "GAME OVER" -ForegroundColor Red

            return $false
        }

        if($script:camera3Fixed -and $script:securityRestarted -and $script:camera4Safe){
            Write-Host "SECURITY SYSTEM RESTORED!" -ForegroundColor Green

            $stats.repairProgress += 25

            return $true
        }
    }
}

function Task3{
    param(
        [hashtable]$stats
    )

    $script:networkFixed = $false
    $script:unknownDeviceRemoved = $false
    $script:serverRestarted = $false

    Write-Host "========== NETWORK CONFIGURATION REPAIR =========="
    Write-Host "The motel network is corrupted."
    Write-Host "Inspect the system and restore its functionality."
    Write-Host "Available commands: "
    Write-Host "pingGateway"
    Write-Host "checkNetwork"
    Write-Host "configureNetwork"
    Write-Host "restartServer"
    Write-Host "disconnectDevice"

    while ($true) {
        wait-PlayerCommand -stats $stats
        if ($stats.entityAwareness -ge 100){
            Write-Host ""
            Write-Host "========================================" -ForegroundColor Red
            Write-Host "         UNKNOWN ENTITY DETECTED        " -ForegroundColor Red
            Write-Host "========================================" -ForegroundColor Red
            Write-Host "The screen begins to flicker..."
            Start-Sleep -Seconds 2
            Write-Host "The computer is no longer responding."
            Start-Sleep -Seconds 2
            Write-Host "GAME OVER" -ForegroundColor Red

            return $false
        }

        if($script:networkFixed -and $script:serverRestarted -and $script:unknownDeviceRemoved){
            Write-Host "NETWORK SYSTEM CONFIGURED SUCCESSFULLY!" -ForegroundColor Green

            $stats.repairProgress += 25

            return $true
        }
    }

}

function Task4{
    param (
        [hashtable]$stats
    )

    $script:removeUnkown13 = $false
    $script:entityHostInvestigated = $false
    

    Write-Host "========== INVESTIGATE UNKNOWN PROCESSES =========="
    Write-Host "There are unknown tasks being run on this computer."
    Write-Host "Inspect the task manager and investigate."
    Write-Host "You may need to kill some processes, others are best left alone."
    Write-Host " "
    Write-Host "Available commands: "
    Write-Host "taskManager"
    Write-Host "open <filename>"
    Write-Host "killProcess <process>"

    while ($true) {
        wait-PlayerCommand -stats $stats

        if($stats.entityAwareness -ge 100) {
            Write-Host "UNKNOWN ENTITY DETECTED" -ForegroundColor Red
            Write-Host "GAME OVER"
            return $false
        }

        if($script:removeUnkown13 -and $script:entityHostInvestigated) {
            Write-Host "UNKNOWN PROCESS REMOVED! TASK 4 COMPLETED!" -ForegroundColor Green

            $stats.repairProgress += 25

            return $true
        }
    }
}
