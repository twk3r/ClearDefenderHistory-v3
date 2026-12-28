::TWK3R - CLEAR DEFENDER HISTORY AND CONTROL FOLDER ACCESS HISTORY

::This will prompt you to press yes and restart PC, do so, after that it should be clear.
fltmc >nul 2>&1
if errorlevel 1 powershell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'" & exit /b

wevtutil cl "Microsoft-Windows-Windows Defender/Operational"
if errorlevel 1 echo Event log was NOT cleared

schtasks /create /f /sc onstart /ru "NT AUTHORITY\SYSTEM" /tn DWDH /tr "cmd /c cd /d 'C:\ProgramData\Microsoft\Windows Defender\Scans' & rd /s /q History\Service & del /f /a mpenginedb.db* & schtasks /delete /f /tn DWDH"
if errorlevel 1 echo Task was NOT created & pause & exit /b

choice /m "Restart now"
if errorlevel 2 exit /b
shutdown /r /t 0