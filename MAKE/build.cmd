
@echo off

echo =====================================
echo       CMAKE BUILD STARTED
echo =====================================

REM Set CMake path
set CMAKE="C:\Program Files\CMake\bin\cmake.exe"

REM Create build directory if not exists
if not exist build (
    mkdir build
)

REM Navigate to build directory
cd build

REM Configure project
echo.
echo [1/2] Configuring project...

%CMAKE% .. -G "MinGW Makefiles"

if errorlevel 1 (
    echo ERROR: CMake configuration failed!
    exit /b 1
)

REM Compile project
echo.
echo [2/2] Building project...

%CMAKE% --build .

if errorlevel 1 (
    echo ERROR: Compilation failed!
    exit /b 1
)

echo.
echo =====================================
echo       BUILD SUCCESSFUL
echo =====================================

exit /b 0
