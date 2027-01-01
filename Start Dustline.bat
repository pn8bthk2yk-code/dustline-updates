@echo off
rem GitHub cannot hold a file over 100 MB, so two big ones come in pieces. The first start puts them together, then runs the game.
cd /d "%~dp0"
set A=Dustline\Binaries\Win64\Dustline-Win64-Shipping.exe
set B=Dustline\Content\ShaderArchive-Global-PCD3D_SM6-PCD3D_SM6.ushaderbytecode
if not exist "Dustline\Binaries\Win64" goto unzip
call :join "%A%" || goto bad
call :join "%B%" || goto bad
start "" "Dustline.exe"
exit /b 0
:join
if not exist "%~1.part1" exit /b 0
if not exist "%~1.part2" exit /b 1
echo Getting the game ready, one moment...
copy /b /y "%~1.part1"+"%~1.part2" "%~1" >nul || exit /b 1
del "%~1.part1" "%~1.part2"
exit /b 0
:unzip
echo Right-click the zip and choose Extract All first, then run this from the new folder.
pause
exit /b 1
:bad
echo Something is missing or there is no room on the disk. Extract the zip again and try once more.
pause
exit /b 1
