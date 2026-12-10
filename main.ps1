<#PLANNING
A technician who is hired to fix all the main computer
at a shady  spot. Objective is to fix the bug and get 
the computer working again but if they pry too much,
the scary entity awakens and kills the computer and
the user. #>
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
Write-Host "ACCESS GRANTED - WELCOME"
Start-Sleep -Seconds 2
Clear-Host

