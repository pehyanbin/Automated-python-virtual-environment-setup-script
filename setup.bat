
@echo off
title Python Virtual Environment Manager
color 0B

cd /d "%~dp0"

:menu
cls
echo ==================================================
echo       Python Virtual Environment Manager
echo ==================================================
echo.
echo  [1] Create and activate virtual environment
echo  [2] Activate existing virtual environment
echo  [3] Install requirements.txt
echo  [4] Exit
echo.
echo ==================================================
echo.

choice /c 1234 /n /m "Select an option [1-4]: "

if errorlevel 4 goto exit
if errorlevel 3 goto install
if errorlevel 2 goto activate
if errorlevel 1 goto create

:create
echo.
echo Creating virtual environment...
python -m venv .venv

if errorlevel 1 goto error

echo Virtual environment created successfully.
goto activate

:activate
echo.
if not exist ".venv\Scripts\activate.bat" (
    echo ERROR: Virtual environment does not exist.
    pause
    goto menu
)

call ".venv\Scripts\activate.bat"

if errorlevel 1 goto error

echo Virtual environment activated successfully.
echo.
cmd /k
goto menu

:install
echo.
if not exist "requirements.txt" (
    echo ERROR: requirements.txt not found.
    pause
    goto menu
)

if not exist ".venv\Scripts\activate.bat" (
    echo ERROR: Virtual environment does not exist.
    pause
    goto menu
)

call ".venv\Scripts\activate.bat"

if errorlevel 1 goto error

echo Installing dependencies...
pip install -r requirements.txt

if errorlevel 1 goto error

echo.
echo Dependencies installed successfully.
pause
goto menu

:error
echo.
echo ERROR: Operation failed.
pause
goto menu

:exit
exit /b 0
