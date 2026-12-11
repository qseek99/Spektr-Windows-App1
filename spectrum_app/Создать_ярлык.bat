@echo off
chcp 65001 >nul
set "APP=%~dp0Spektr.exe"
if not exist "%APP%" (echo Не найден Spektr.exe. Поместите этот BAT рядом с папкой Spektr.exe.& pause& exit /b 1)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([IO.Path]::Combine([Environment]::GetFolderPath('Desktop'),'Спектр.lnk')); $s.TargetPath='%APP%'; $s.WorkingDirectory='%~dp0'; $s.IconLocation='%~dp0Spektr.exe,0'; $s.Description='Система контроля испытаний PU-13'; $s.Save()"
echo Ярлык Спектр создан на рабочем столе.
pause
