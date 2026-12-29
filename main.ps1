# Connecting other classes
$script:GameRoot = $PSScriptRoot
. "$PSScriptRoot/Functions/Computer.ps1"
. "$PSScriptRoot/Functions/Diagnostics.ps1"


$stats = @{
    battery = 100
    systemIntegrity = 65
    repairProgress = 0
    temperature = 38
    ramUsage = 30
    entityAwareness = 0
}


Write-Host "============WELCOME TO A NIGHT TO REPAIR============"
Write-Host "              Made by Ananya Arunkumar              "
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
Write-Host "INITIALIZING SYSTEM..."
Write-Host "Connecting to remote server..."
Write-Host ""
Start-Sleep -Seconds 2

Write-Host "Connection established."
Write-Host ""
Start-Sleep -Seconds 2

Write-Host "UNKNOWN USER - PLEASE SIGN IN"

$password = Read-Host "PLEASE ENTER YOUR PASSWORD"

while($password -ne "1939"){
    Start-Sleep -Seconds 2
    Write-Host "Sorry, that's not right"
    Write-Host "HINT: What year was Alan Turing's Bombe invented?"
    Write-Host ""
    $password = Read-Host "PLEASE ENTER YOUR PASSWORD"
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
Write-Host "    To open files, type the open <filename> command"
Write-Host "    To restore the file, you must make a copy of the corrupted file using copyfile command"
Write-Host "    Finish by deleting old corrupted file using delete command"
Start-Sleep -Seconds 5
Write-Host ""

Write-Host "2. Repair the security system"
Write-Host "    The motel's security system has reported two malfunctioning cameras:"
Write-Host "    One camera is offline, and the other has been disconnected. "
Write-Host "    To restore the security system:"
Write-Host "    - Use navdir to navigate through the directories and locate the security system files"
Write-Host "    - Use open <filename> to inspect the camera diagnostic reports and identify the problems. Camera 3 requires a manual repair. "
Write-Host "    - Once you have identified the issue, use repairCamera <cameraNumber> to restore it. "
Write-Host "    - Investigate the disconnected connection status carefully using investigate <cameraNumber>. It may not be accidental."
Write-Host "    - Once the offline camera has been restored, verify that the security system is operational. "
Write-Host ""
Write-Host "WARNING: Do not attempt to reconnect unknown devices or investigate suspicious connections without considering the consequences."
Start-Sleep -Seconds 5
Write-Host ""


Write-Host "3. Fix the network server"
Write-Host "    The motel's guest WiFi has gone offline, and the"
Write-Host "    security connection is experiencing instability."
Write-Host "    To restore network:"
Write-Host "    - Use navdir and open <filename> to gather information from files in the Network subfolder"
Write-Host "    - Use pingGateway to test network connection"
Write-Host "    - Use checkNetwork to get a network diagnostic"
Write-Host "    - Use configureNetwork to configure new network"
Write-Host "    - Disconnect any unknown devices using disconnectDevice"
Write-Host "    - Use restartServer to restart server and ensure everything is synced up"
Start-Sleep -Seconds 5
Write-Host ""

Write-Host "4. Investigate unknown processes"
Write-Host "    The motel has some unknown processes running."
Write-Host "    Investigate them. Remember, not all processes"
Write-Host "    are best removed."
Write-Host "    To investigate and deal with:"
Write-Host "    - Use taskManager to look at currently running processes"
Write-Host "    - Use open <filename> to look into each process"
Write-Host "    - Use killProcess <processname> to end a process"
Write-Host ""

Write-Host "(1) Restore Corrupted Hotel Database"
Write-Host "(2) Repair the Security System"
Write-Host "(3) Fix the Network Server"
Write-Host "(4) Investigate Unknown Processes"
Write-Host ""
Write-Host "Please type 1, 2, 3, or 4"

$completedTasks = @()

while ($completedTasks.Count -lt 4) {

    # 1. check for game over conditions before showing menu
    if ($stats.entityAwareness -ge 100) {
        Clear-Host
        Write-Host "=================================================" -ForegroundColor DarkRed
        Write-Host "   FATAL ERROR: UNAUTHORIZED PRESENCE DETECTED   " -ForegroundColor DarkRed
        Write-Host "=================================================" -ForegroundColor DarkRed
        Write-Host "The screen goes pitch black. Behind you, the door to Room 013 clicks open" -ForegroundColor DarkRed
        Write-Host "GAME OVER - YOU PRIED TOO MUCH." -ForegroundColor DarkRed
        exit
    }

    if ($stats.systemIntegrity -le 0 -or $stats.battery -le 0) {
        Clear-Host 
        Write-Host "SYSTEM CRASHED. THE MOTEL MAINFRAME IS DEAD"
        Write-Host "GAME OVER - YOU SHOULD'VE KEPT TRACK OF YOUR STATS"
        exit
    }

    #2. display current stats and task menu
    checkStats -stats $stats
    Write-Host "`n--- AVAILABLE TASKS ($($completedTasks.Count)/4 Complete) ---" -ForegroundColor Cyan
    Write-Host "(1) Restore Corrupted Hotel Database $(if (1 -in $completedTasks) {'[DONE]'})"
    Write-Host "(2) Repair the Security System $(if (2 -in $completedTasks) {'[DONE]'})"
    Write-Host "(3) Fix the Network Server $(if (3 -in $completedTasks) {'[DONE]'})"
    Write-Host "(4) Investigate Unknown Processes $(if (4 -in $completedTasks) {'[DONE]'})"
    Write-Host "(C) Charge Battery | (F) Cool Down System"

    $choice = Read-Host "`nSelect an option"

    switch ($choice) {
        "1" {
            if (1 -in $completedTasks) {
                Write-Host "Task 1 is already complete." -ForegroundColor Yellow
            }
            else { 
                $result = Task1 -stats $stats

                if ($result) {
                    $completedTasks += 1
                    Write-Host "Task 1 completed successfully!" -ForegroundColor Green
                }
                else {
                    Write-Host "Task 1 is not finished yet." -ForegroundColor Yellow
                }
            }
        }


    "2" {
            if (2 -in $completedTasks) {
                Write-Host "Task 2 is already complete." -ForegroundColor Yellow
            }
            else { 
                $result = Task2 -stats $stats

                if ($stats.entityAwareness -ge 100){
                    exit
                }
                elseif ($result) {
                    $completedTasks += 2
                    Write-Host "Task 2 completed successfully!" -ForegroundColor Green
                }
                else {
                    Write-Host "Task 2 is not finished yet." -ForegroundColor Yellow
                }
            }
        }

    "3" {
            if (3 -in $completedTasks) {
                Write-Host "Task 3 is already complete." -ForegroundColor Yellow
            }
            else { 
                $result = Task3 -stats $stats

                if ($result) {
                    $completedTasks += 3
                    Write-Host "Task 3 completed successfully!" -ForegroundColor Green
                }
                else {
                    Write-Host "Task 3 is not finished yet." -ForegroundColor Yellow
                }
            }
        }

    "4" {
            if (4 -in $completedTasks) {
                Write-Host "Task 4 is already complete." -ForegroundColor Yellow
            }
            else { 
                $result = Task4 -stats $stats

                if ($result) {
                    $completedTasks += 4
                    Write-Host "Task 4 completed successfully!" -ForegroundColor Green
                }
                else {
                    Write-Host "Task 4 is not finished yet." -ForegroundColor Yellow
                }
            }
        }
        
        "C" {charge -stats $stats}
        "F" {coolDown -stats $stats}

        default {
            Write-Host "Invalid selection, bruh lock in. Type 1, 2, 3, 4, C, or F." -ForegroundColor Red
        }
    }
}

Clear-Host
Write-Host "=============================================================" -ForegroundColor Green
Write-Host "   ALL SYSTEMS RESTORED - MOTEL MAINFRAME ONLINE (100%)      " -ForegroundColor Green
Write-Host "=============================================================" -ForegroundColor Green
Write-Host "You pack up your tools and leave before sunrise. You survived."

Start-Sleep -Seconds 2
Write-Host ""
Write-Host "An additional system report has been discovered."
Write-Host ""

Write-Host "The report appears to contain information about Room 013."
Write-Host ""

Write-Host "Would you like to investigate?"
Write-Host ""

Write-Host "[1] Access room 013 records and find out what happened"
Write-Host "[2] Ignore the report and finish the job"

$finalchoice = Read-Host "Select an option"

if ($finalchoice -eq "2") {
    Clear-Host

    Write-Host "FINAL REPORT"
    Write-Host ""

    Write-Host "All motel systems successfully restored."
    Write-Host "No further technical issues detected"
    Write-Host ""

    Start-Sleep -Seconds 3

    Write-Host "You collect your equipment and leave the motel."
    Start-Sleep -Seconds 3

    Write-Host ""
    Write-Host "As you reach your car, your phone vibrates."
    Start-Sleep -Seconds 3

    Write-Host ""
    Write-Host "UNKNOWN NUMBER:"
    Write-Host '"Thank you for fixing the computer.'
    Write-Host 'We can see you much better now."'
    Start-Sleep -Seconds 3

    Write-Host ""
    Write-Host "ENDING: JUST ANOTHER NIGHT"
} else {
    Write-Host ""
    Write-Host "ACCESSING RESTRICTED DIRECTORY..."
    Start-Sleep -Seconds 2
    
    Write-Host "ROOM 013 ARCHIVE"
    Write-Host ""
    Write-Host "Directory contains 1 archived file."
    Write-Host ""
    Write-Host "================== PROJECT EVERLASTING =================="
    Write-Host "Led by: Dr. Morgan Elias"
    Write-Host "Project Initiated: 06/14/2009"
    Write-Host "Project Status: TERMINATED"
    Write-Host "Research Location: Room 013"
    Write-Host ""

    Start-Sleep -Seconds 2

    Write-Host "PROJECT OVERVIEW"
    Write-Host ""
    Write-Host "Project EVERLASTING was an experimental research"
    Write-Host "initiative focused on the preservation of human"
    Write-Host "conciousness through digital storage."
    Write-Host ""
    Write-Host "The primary objective was to develop a method of"
    Write-Host "transferring human conciousness into a computational"
    Write-Host "environment, theoretically allowing an individual"
    Write-Host "to exist beyond the limitations of biological life."
    Write-Host ""

    Start-Sleep -Seconds 3

    Write-Host "LEAD RESEARCHER: DR. MORGAN ELIAS"
    Write-Host ""
    Write-Host "Dr. Elias was a highly regarded computer scientist"
    Write-Host "and electrical engineer."
    Write-Host ""

    Write-Host "Following several personal tragedies, their research"
    Write-Host "became increasingly focused on the concept of"
    Write-Host "digital immortality."
    Write-Host ""

    Write-Host "Their ultimate objective was to preserve their own"
    Write-Host "consciousness indefinitely"
    Write-Host ""

    Start-Sleep -Seconds 3

    Write-Host "EXPERIMENT RESULTS"
    Write-Host ""
    Write-Host "On 11/13/2015, the first successful consciousness"
    Write-Host "transfer was recorded."
    Write-Host ""

    Write-Host "SUBJECT: DR. MORGAN ELIAS"
    Write-Host "TRANSFER STATUS: SUCCESSFUL"
    Write-Host "BIOLOGICAL STATUS: DECEASED"
    Write-Host "DIGITAL STATUS: ACTIVE"
    Write-Host ""

    Start-Sleep -Seconds 3

    Write-Host "ADDITIONAL OBSERVATION"
    Write-Host ""
    Write-Host "The subject demonstrated memory retention,"
    Write-Host "independent thought, and the ability to communicate"
    Write-Host "through the connected computer system"
    Write-Host ""

    Write-Host "However, the subsequent observations revealed"
    Write-Host "unexplained changes in the subject's behaviour."
    Write-Host ""

    Write-Host "The subject repeatedly attempted to establish"
    Write-Host "connections outside the research environment."
    Write-Host ""

    Start-Sleep -Seconds 3

    Write-Host "FINAL RESEARCHER NOTE"
    Write-Host ""
    Write-Host "The experiment worked. I can hear them"
    Write-Host ""
    Write-Host "But I don't think he understands what happened."
    Write-Host ""
    Write-Host "They don't want to be let out. They want control."
    Write-Host ""
    Write-Host "That's why they never let people enter room 013"
    Write-Host ""
    Write-Host "Their servers... if anyone finds them, they'll shut it off"
    Write-Host ""
    Start-Sleep -Seconds 2
    Write-Host "They're afraid of death"
    Write-Host ""

    Write-Host "DOCUMENT STATUS: ARCHIVED"
    Write-Host "LAST MODIFIED: 11/13/2015"
    Write-Host ""
    Write-Host "=========================================================="

}