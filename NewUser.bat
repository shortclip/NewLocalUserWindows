@echo off
setlocal

:: Define the desired admin account
set "username=TeleSourceAdmin"
set "password=TeleSource123!"

:: Create the user account (if it doesn't already exist)
net user "%username%" "%password%" /add

:: Add the user to the Administrators group
net localgroup Administrators "%username%" /add

:: Remove all other accounts from Administrators group
for /f "skip=6 tokens=1" %%i in ('net localgroup Administrators') do (
    if /i not "%%i"=="%username%" (
        net localgroup Administrators "%%i" /delete
    )
)

:: (Optional) Disable the built-in Administrator account
net user Administrator /active:no

echo Only "%username%" remains in the Administrators group.
endlocal
pause
