@echo off
setlocal

:: Set your desired username and password
set "username=TeleSourceAdmin"
set "password=TeleSource123!"

:: Create the user account
net user "%username%" "%password%" /add

:: Add the user to the Administrators group
net localgroup Administrators "%username%" /add

echo User "%username%" created and added to Administrators group.
endlocal
pause
