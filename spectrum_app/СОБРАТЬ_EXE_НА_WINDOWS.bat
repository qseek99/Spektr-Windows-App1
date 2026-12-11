@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo === Сборка приложения Спектр для Windows ===
py -3.12 -m pip install --upgrade pip
if errorlevel 1 goto error
py -3.12 -m pip install -r requirements.txt pyinstaller
if errorlevel 1 goto error
py -3.12 -m PyInstaller --noconfirm --clean --windowed --onedir --name Spektr --icon Spektr.ico ^
  --add-data "web;web" ^
  --add-data "ref;ref" ^
  --add-data "config.json;." ^
  --add-data "program.json;." ^
  --add-data "labels.json;." ^
  --add-data "templates.npz;." ^
  --hidden-import uvicorn.logging ^
  --hidden-import uvicorn.lifespan.on ^
  --hidden-import uvicorn.lifespan.off ^
  --hidden-import uvicorn.protocols.http.auto ^
  --hidden-import multipart ^
  --collect-all cv2 ^
  launcher.py
if errorlevel 1 goto error
if not exist "dist\Spektr\uploads" mkdir "dist\Spektr\uploads"
copy /Y "Создать_ярлык.bat" "dist\Spektr\Создать_ярлык.bat" >nul
copy /Y "Spektr.ico" "dist\Spektr\Spektr.ico" >nul
echo.
echo Готово: dist\Spektr\Spektr.exe
echo Для ярлыка запустите Создать_ярлык.bat рядом с exe.
pause
exit /b 0
:error
echo.
echo Сборка завершилась с ошибкой. Проверьте сообщения выше.
pause
exit /b 1
