<#PLANNING
A technician who is hired to fix all the main computer
at a shady  spot. Objective is to fix the bug and get 
the computer working again but if they pry too much,
the scary entity awakens and kills the computer and
the user. #>

# Connecting other classes
. "$PSScriptRoot/Functions/Computer.ps1"
. "$PSScriptRoot/Functions/Diagnostics.ps1"

$stats = @{
    battery = 100
    systemIntegrity = 65
    repairProgress = 0
    temperature = 38
    ramUsage = 30
    virusLevel = 45
    entityAwareness = 0
}


Write-Host "============WELCOME TO A NIGHT TO REPAIR============"
Start-Sleep -Seconds 1
Write-Host "You are a technician hired to fix the main computer, this computer at an old motel"
Write-Host "The motel is counting on you to fix their main organizational system"
Write-Host "Fix the computer by using your skills as an expert technician and navigating the terminal"
Write-Host "But beware, pry too much, the computer might get angry"
Start-Sleep -Seconds 4

$start = Read-Host "Type y if you are ready to start"
if ($start -eq "y") {
    Start-Sleep -Seconds 2
    Clear-Host
} else {
    Write-Host "How do you mess up this early? smh"
    Start-Sleep -Seconds 1
    Write-Host "I'm voluntelling you to play the game, good luck"
    Start-Sleep -Seconds 3
    Clear-Host
}

Write-Host ""
Write-Host "INITALIZING SYSTEM..."
Write-Host "Connecting to remote server..."
Write-Host ""
Start-Sleep -Seconds 2

Write-Host "Connection established."
Write-Host ""
Start-Sleep -Seconds 2

Write-Host "UNKNOWN USER - PLEASE SIGN IN"

$password = Read-Host "PLEASE ENTER YOUR PASSWORD: "

while($password -ne "1939"){
    Start-Sleep -Seconds 2
    Write-Host "Sorry, that's not right"
    Write-Host "HINT: What year was Alan Turing's Bombe invented?"
    Write-Host ""
    $password = Read-Host "PLEASE ENTER YOUR PASSWORD: "
}

Write-Host ""
Write-Host "ACCESS GRANTED"
Start-Sleep -Seconds 2
Clear-Host


Write-Host "============================================================="
Write-Host "                   MOTEL MANAGEMENT SYSTEM                   "
Write-Host "============================================================="
Write-Host ""
Write-Host "WELCOME AUTHORIZED ADMIN"
Write-Host ""
Write-Host "SYSTEM STATUS: CRITICAL"
Write-Host "NETWORK STATUS: UNSTABLE"
Write-Host "DATABASE STATUS: CORRUPTED"
Write-Host "SECURITY STATUS: UNKNOWN"
Write-Host ""
Write-Host "YOUR OBJECTIVE:"
Write-Host "Repair this computer by completing the necessary tasks"
Write-Host ""
Write-Host "WARNING: Unauthorized system investigations are prohibited"
Write-Host ""

Write-Host "Here are the initial computer stats"
checkStats -stats $stats
Write-Host ""
Write-Host "Do not forget these stats; if they get too low, the computer will crash"

Write-Host "In order to fix these problems, you must complete your tasks while ensuring the computer stats are safe"
Start-Sleep -Seconds 2
Write-Host "Below are your tasks and how to complete them: " 
Start-Sleep -Seconds 1
Write-Host "1. Restore the corrupted motel guest database"
Write-Host "    To do this, navigate through directories using navdir command"
Write-Host "    To open files, type the open command"
Write-Host "    To restore the file, you must make a copy of the corrupted file using copy command"
Write-Host "    Finish by deleting old corrupted file using delete command"
Start-Sleep -Seconds 5
Write-Host ""

Write-Host "2. Repair the security system"
Write-Host "    Inspect the security system status"
Write-Host "    Identify a corrupted security configuration"
Write-Host "    Locate the relevant configuration file"
Write-Host "    Repair or replace the configuration"
Write-Host "    Restart the security system"
Write-Host "    Verify that the security system is operational"

Write-Host "3. Fix the network server"
Write-Host ""

Write-Host "4. Investigate unknown processes"
Write-Host "    "
Write-Host ""

Write-Host "(1) Restore Corrupted Hotel Database"
Write-Host "(2) Repair the Security System"
Write-Host "(3) Fix the Network Server"
Write-Host "(4) Investigate Unknown Processes"
Write-Host ""
Write-Host "Please type 1, 2, 3, or 4"
$Which_One = Read-Host -Prompt "Which task would you like to finish first?: "

if ($Which_One -eq 1){
    Task1
} elseif ($Which_One -eq 2){
    Task2
} elseif ($Which_One -eq 3){
    Task3
} elseif ($Which_One -eq 4){
    Task4
} else {
    Write-Host "smh dude, I'm voluntelling you again to do task 1"
    Task1
}