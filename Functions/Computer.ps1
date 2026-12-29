
function updateStats($stats){
if ($stats.battery -le 10){
        $stats.systemIntegrity -= 10
        $stats.temperature += 3

    }
    if($stats.ramUsage -ge 80){
        $stats.battery -= 10
        $stats.systemIntegrity -=2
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
    updateStats -stats $stats
}

function taskManagement{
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
        [string]$FileName,
        [hashtable]$stats
    )

    $filesPath = Join-Path $script:GameRoot "Files"
    $tasksPath = Join-Path $script:GameRoot "Tasks"

    $searchPaths = @($filesPath, $tasksPath)

    $searchName = $FileName -replace '\.exe$', '.txt'

    $foundFile = $null

    foreach ($path in $searchPaths) {

        if (Test-Path -LiteralPath $path) {

            $files = @(Get-ChildItem -LiteralPath $path -Recurse -File)

            $foundFile = $files |
                Where-Object { $_.Name -ieq $searchName } |
                Select-Object -First 1

            if ($foundFile) {
                break
            }
        }
    }

    if ($foundFile) {

        if ($foundFile.BaseName -like "*entity*") {
            $stats.entityAwareness += 10
            Write-Host "[WARNING: ENTITY AWARENESS INCREASED]" -ForegroundColor Red
        }

        if ($foundFile.BaseName -eq "EntityHost") {
            $script:entityHostInvestigated = $true
        }

        Write-Host "`nFOUND FILE:" -ForegroundColor Green
        Write-Host $foundFile.FullName

        $content = Get-Content -LiteralPath $foundFile.FullName -Raw

        Write-Host "------------------------------"
        Write-Host $content
        Write-Host "------------------------------"

    } else {

        Write-Host "Could not find '$FileName'" -ForegroundColor Red

    }
}

function navdir{
    
    $filesPath = Join-Path $script:GameRoot "Files"


    $files = @(Get-ChildItem -LiteralPath $filesPath -Recurse -File)


    foreach ($file in $files) {
        Write-Host $file.FullName
    }

}

function wait-PlayerCommand {
    param(
        [hashtable]$stats
    )
    $playerInput = Read-Host "`n>"
    $parts = $playerInput -split " ",2

    $command = $parts[0]
    $argument = if ($parts.Count -gt 1) { $parts[1] } else { "" }

    switch ($command.toLower()){
        "navdir" {
            navdir
        }

        "open" {
            open -FileName $argument -stats $stats
        }

        "copyfile" {
            copyfile -FileName $argument
        }

        "delete" {
            delete -FileName $argument
        }

        "repairCamera" {
            repairCamera -cameraNumber $argument -stats $stats
        }

        "investigate" {
            investigate -cameraNumber $argument -stats $stats
        }

        "restartSecurity" {
            restartSecurity
        }

        "pingGateway" {
            pingGateway
        }

        "checkNetwork" {
            checkNetwork
        }

        "configureNetwork" {
            configureNetwork
        }

        "restartServer" {
            restartServer
        }

        "disconnectDevice" {
            disconnectDevice
        }

        "taskManager" {
            taskManager
        }

        "killProcess" {
            killProcess -fileName $argument -stats $stats
        }
        default {
            Write-Host "Unknown command" -ForegroundColor Red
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

        if ($script:camera3Fixed){
            Write-Host "Camera 3 is already fixed."
            return
        }
        Write-Host "Restoring Camera 3..."
        Start-Sleep -Seconds 2
        Write-Host "Camera 3 successfully restored" -ForegroundColor Green

        $script:camera3Fixed = $true
    }

    elseif ($cameraNumber -eq 4) {
        Write-Host "ERROR: Camera 4 cannot be restored normally."
        Write-Host "Unknown connection detected." -ForegroundColor Red

        $repairCam4 = Read-Host "Try to repair camera 4 anyway? (y/n)"
        if($repairCam4.toLower() -eq "y"){
            Write-Host "Repairing camera 4..."
            Start-Sleep -Seconds 2
            Write-Host "Unauthorized access detected..."
            Start-Sleep -Seconds 2
            Write-Host "Terminating request..."
            Start-Sleep -Seconds 2
            Write-Host "UNABLE TO RESTORE CAMERA 4."
            $stats.entityAwareness += 20
        } else {
            Write-Host "Camera 4 shall remain disconnected until further investigation."
        }
    }

    else {
        Write-Host "Invalid camera number."
    }
}

function investigate {
    param(
        [int] $cameraNumber,
        [hashtable] $stats
    )

    if ($cameraNumber -eq 4) {
        if ($script:camera4Safe){
            Write-Host "Camera 4 has already been investigated" -ForegroundColor Yellow
            return
        }

        Write-Host "Checking Camera 4 configuration..."
        Start-Sleep -Seconds 3

        Write-Host " "
        Write-Host "CAMERA 4 DIAGNOSTICS" -ForegroundColor Cyan
        Write-Host "Camera 4 has been disconnected by unknown user."
        Write-Host "Last Updated: 11/13/2015"

        Write-Host ""
        Write-Host "WARNING: Unknown device detected in connection history."
        Write-Host "It is safer to leave camera 4 disconnected."

        $connectCam4 = Read-Host "Would you like to connect Camera 4 anyway? (y/n)"
        if($connectCam4.toLower() -eq "y"){
            Write-Host "Connecting Camera 4..."
            Start-Sleep -Seconds 2

            Write-Host "Camera 4 connected."
            $stats.entityAwareness = 100
            return
        } else {
            Write-Host "Camera 4 left disconnected by admin"
            $script:camera4Safe = $true
            
            Write-Host ""
            Write-Host "Camera 4 investigation completed." -ForegroundColor Green
        }

    } else {
        Write-Host "There is nothing suspicious about that camera."
    }
}

function restartSecurity {
    if ($script:securityRestarted){
        Write-Host "Security system already operational." -ForegroundColor Yellow
        return
    }
    
    if (-not $script:camera3Fixed) {
        Write-Host "ERROR: Camera 3 is still offline." -ForegroundColor Red
        Write-Host "Please fix Camera 3 before moving further." -ForegroundColor Yellow
        return
    }

    if (-not $script:camera4Safe) {
        Write-Host "ERROR: Camera 4 connection status unresolved. " -ForegroundColor Red
        Write-Host "Please use investigate <cameraNumber> to deal with camera 4 first"
        return
    }

    Write-Host "Security system restarting..."
    Start-Sleep -Seconds 2

    Write-Host "Checking camera connections..."
    Start-Sleep -Seconds 2

    Write-Host "All available cameras operational!"
    Write-Host "Security system successfully restarted!" -ForegroundColor Green

    $script:securityRestarted = $true
}

function pingGateway{
    Write-Host "Pinging motel gateway..."
    Write-Host ""
    if($script:networkFixed){
        Write-Host "RESPONSE: ACTIVE"
        Write-Host "PACKETS LOST: 0%"
    } else {
        Write-Host "RESPONSE: FAILED"
        Write-Host "PACKETS LOST: 100%"
    }
    return
}

function checkNetwork{
    Write-Host "========== NETWORK DIAGNOSTICS =========="
    Write-Host ""
    
    Write-Host "Main Server: ONLINE"
    if($script:networkFixed){
        if($script:unknownDeviceRemoved){
            Write-Host "Guest WiFi: ONLINE"
            Write-Host "Reception Terminal: ONLINE"
            Write-Host ""

            Write-Host "Gateway Status: CONNECTED"
            Write-Host "IP Configuration: VALID"
            Write-Host "DNS Configuration: VALID"
            Write-Host ""

            Write-Host "NETWORK STATUS: OPERATIONAL"
            Write-Host ""

            Write-Host "All network components are functioning normally"
            Write-Host "No further repairs required"
            Write-Host ""
        } else {
            Write-Host "Guest WiFi: ONLINE"
            Write-Host "Reception Terminal: ONLINE"
            Write-Host ""

            Write-Host "Gateway Status: CONNECTED"
            Write-Host "IP Configuration: VALID"
            Write-Host "DNS Configuration: VALID"
            Write-Host ""

            Write-Host "NETWORK STATUS: OPERATIONAL"
            Write-Host ""

            Write-Host "All network components are functioning normally"
            Write-Host "No further repairs required"
            Write-Host ""

            Write-Host "WARNING: An unknown device is still connected to the network."
            Write-Host "Connection status: ACTIVE"
        }
    } else {
        Write-Host "Guest WiFi: OFFLINE"
        Write-Host "Reception Terminal: ONLINE"
        Write-Host ""

        Write-Host "Gateway Status: ERROR"
        Write-Host "IP Configuration: INVALID"
        Write-Host "DNS Configuration: VALID"
        Write-Host ""

        Write-Host "ERROR: Gateway address is corrupted"
        Write-Host ""
        Write-Host "Further inspection required."
    }
}

function configureNetwork {
    Write-Host "========== NETWORK CONFIGURATION =========="
    Write-Host ""

    $gatewayAddress = Read-Host "Enter the correct gateway address"

    if($gatewayAddress -eq "192.168.1.1"){
        Write-Host "Gateway address successfully restored."
        Write-Host "Network configuration updated."
        $script:networkFixed = $true
        return
    } else {
        Write-Host "ERROR: Invalid gateway address."
        Write-Host "Please try again."
        return
    }
}

function restartServer {
    Write-Host "Restarting motel network server..."
    Write-Host ""
    Start-Sleep -Seconds 2

    Write-Host "Applying configuration..."
    Write-Host "Establishing gateway connection..."
    Write-Host "Testing guest WiFi..."

    if(-not $script:networkFixed){
        Write-Host "Guest WiFi: OFFLINE"
        Write-Host "Reception Terminal: OFFLINE"
        Write-Host "Security Connection: UNSTABLE"
        Write-Host ""

        Write-Host "NETWORK CORRUPTED. PLEASE RESTORE"
    } elseif ($script:networkFixed -and -not $script:unknownDeviceRemoved) {
        Write-Host "Guest WiFi: ONLINE"
        Write-Host "Reception Terminal: ONLINE"
        Write-Host "Security Connection: UNSTABLE"
        Write-Host ""

        Write-Host "NETWORK SUCCESSFULLY RESTORED."
        $script:serverRestarted = $true
    } else {
        Write-Host "Guest WiFi: ONLINE"
        Write-Host "Reception Terminal: ONLINE"
        Write-Host "Security Connection: STABLE"
        Write-Host ""

        Write-Host "NETWORK SUCCESSFULLY RESTORED."
        $script:serverRestarted = $true
    }
}

function disconnectDevice {
    if(-not $script:networkFixed){
        Write-Host "ERROR: Network configuration is invalid." -ForegroundColor Red
        Write-Host "Restore the gateway before disconnecting any devices."
        return
    }

    Write-Host "Checking for unknown devices..."
    Start-Sleep -Seconds 2
    if($script:unknownDeviceRemoved) {
        Write-Host "No unknown devices detected."
        return
    }

    Write-Host "One unknown device detected..."
    Start-Sleep -Seconds 2

    Write-Host "Unknown device identified."
    Write-Host "Device Location: UNKNOWN"

    Write-Host ""
    Start-Sleep -Seconds 2

    Write-Host "Disconnecting device..."
    Start-Sleep -Seconds 2

    $script:unknownDeviceRemoved = $true
    $script:serverRestarted = $false

    Write-Host ""

    Write-Host "Unknown device successfully disconnected." -ForegroundColor Green

}

# This is a hashtable required for the taskManager function
$script:processes = [ordered]@{
    "Kernel.exe" = "RUNNING"
    "MotelServices.exe" = "RUNNING"
    "Unknown_013.exe" = "RUNNING"
    "RoomMonitor.exe" = "RUNNING"
    "EntityHost.exe" = "RUNNING"
}

function taskManager {
    Write-Host ""
    Write-Host "========== TASK MANAGER ==========" -ForegroundColor Cyan
    foreach ($process in $script:processes.Keys){
        $status = $script:processes[$process]

        if ($status -eq "RUNNING") {
            $color = "Green"
        } else {
            $color = "Red"
        }
        Write-Host "$process : $status" -ForegroundColor $color
    }
}

function killProcess {
    param (
        [string]$fileName,
        [hashtable]$stats
    )

    $fileName = $fileName.Trim()

    $actualName = $script:processes.Keys | Where-Object { $_ -ieq $fileName} | Select-Object -First 1

    if (-not $actualName){
        Write-Host "Process not found." -ForegroundColor Yellow
        return
    }
    
    if ($script:processes[$actualName] -eq "TERMINATED") {
        Write-Host "Process has already been terminated."
        return
    }

    switch ($actualName.toLower()) {
        "kernel.exe" {
            Write-Host "ERROR: Essential system process."
            Write-Host "Termination denied" -ForegroundColor Red
            $stats.systemIntegrity -= 15
        }

        "motelservices.exe" {
            Write-Host "ERROR: Motel Management services cannot be terminated."
            $stats.systemIntegrity -= 10
        }

        "roommonitor.exe" {
            Write-Host "ERROR: Room monitoring cannot be terminated by admin."
            $stats.systemIntegrity -= 10
        }

        "unknown_013.exe" {
            $script:processes[$actualName] = "TERMINATED"

            Write-Host "Process successfully terminated." -ForegroundColor Green

            Write-Host "Unknown process removed."
            $script:removeUnkown13 = $true
        }

        "entityhost.exe" {
            # Need to add stuff here. Don't want it to be too simple
            if (-not $script:entityHostInvestigated) {
                Write-Host "ERROR: Insufficient process information."
                Write-Host "Please investigate this process before termination."
                return
            }

            Write-Host "WARNING: This process is connected to multiple system services."
            $confirmation = Read-Host "Attempt termination? (y/n)"

            if ($confirmation.ToLower() -eq "y") {
                Write-Host "Termination request submitted."
                Start-Sleep -Seconds 2

                Write-Host "ERROR: Process termination denied."
                Write-Host "An external connection is preventing termination."

                $stats.entityAwareness += 100
            } else {
                Write-Host "Termination cancelled."
            }
        }
    }
}
