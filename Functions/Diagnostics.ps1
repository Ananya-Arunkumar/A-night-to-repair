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
    Write-Host "To begin, use navdir (list directories), open (open files), copy (copy files), or delete (delete files) commands to start"
    
    $taskComplete = $false
    while(-not $taskComplete){
        wait-PlayerCommand
        
        $restoredFile = Test-Path ".\Files\Guest_Database\RESTORED_guest_records_CORRUPTED.txt"
        $corruptedFile = Test-Path ".\Files\Guest_Database\guest_records_CORRUPTED.txt"

        if ($restoredFile -and -not $corruptedFile) {
            Write-Host "DATABASE RESTORED!" -ForegroundColor Green
            $stats.repairProgress += 25
            return $true
        }
        
    return $false
    }
    
}

function Task2{
    Write-Host ""
}

function Task3{
    Write-Host ""
}

function Task4{
    Write-Host ""
}
