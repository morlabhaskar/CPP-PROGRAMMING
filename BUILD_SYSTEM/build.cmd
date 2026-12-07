
@echo off
setlocal

echo ==========================================
echo       CAMERA DIAGNOSTICS BUILD SYSTEM
echo ==========================================

REM Project root directory
set "ROOT=%~dp0"

REM CMake executable
set "CMAKE=C:\Program Files\CMake\bin\cmake.exe"

REM Default build type
set "TYPE=static"
set "BUILD_DIR=build-static"
set "SHARED=OFF"

REM Check CMake installation
if not exist "%CMAKE%" (
    echo ERROR: CMake not found!
    exit /b 1
)

REM Process command-line arguments
if /I "%~1"=="shared" goto shared
if /I "%~1"=="static" goto static
if /I "%~1"=="clean" goto clean
if /I "%~1"=="rebuild" goto rebuild
if /I "%~1"=="run" goto run
if not "%~1"=="" goto usage

goto build

:static
set "TYPE=static"
set "BUILD_DIR=build-static"
set "SHARED=OFF"
goto build

:shared
set "TYPE=shared"
set "BUILD_DIR=build-shared"
set "SHARED=ON"
goto build

:build
echo.
echo Build Type: %TYPE%

REM Configure CMake
echo.
echo [1/2] CMake Configuration...

"%CMAKE%" -S "%ROOT%." -B "%ROOT%%BUILD_DIR%" -G "MinGW Makefiles" -DBUILD_SHARED_LIBS=%SHARED%

if errorlevel 1 (
    echo ERROR: CMake configuration failed!
    exit /b 1
)

REM Compile and link
echo.
echo [2/2] Compiling and Linking...

"%CMAKE%" --build "%ROOT%%BUILD_DIR%" --parallel

if errorlevel 1 (
    echo ERROR: Build failed!
    exit /b 1
)

echo.
echo ==========================================
echo          BUILD SUCCESSFUL
echo ==========================================
echo Output: %BUILD_DIR%
exit /b 0

:clean
echo Cleaning build directories...

if exist "%ROOT%build-static" rmdir /s /q "%ROOT%build-static"
if exist "%ROOT%build-shared" rmdir /s /q "%ROOT%build-shared"

echo CLEAN SUCCESSFUL
exit /b 0

:rebuild
if /I "%~2"=="shared" (
    set "TYPE=shared"
    set "BUILD_DIR=build-shared"
    set "SHARED=ON"
) else (
    set "TYPE=static"
    set "BUILD_DIR=build-static"
    set "SHARED=OFF"
)

if exist "%ROOT%%BUILD_DIR%" rmdir /s /q "%ROOT%%BUILD_DIR%"
goto build

:run
set "BUILD_DIR=build-static"
set "SHARED=OFF"

call "%~f0" static

if errorlevel 1 exit /b 1

echo.
echo Starting Camera Diagnostics...

"%ROOT%build-static\CameraApp.exe"
exit /b %ERRORLEVEL%

:usage
echo Invalid argument.
echo.
echo Usage:
echo build.cmd
echo build.cmd static
echo build.cmd shared
echo build.cmd clean
echo build.cmd rebuild
echo build.cmd rebuild shared
echo build.cmd run
exit /b 1
