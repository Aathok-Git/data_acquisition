@echo off
REM Bonsai launcher for Ephys + Miniscope + Syringe
REM Accepts command-line arguments: path and rat_name

REM Get command-line arguments with defaults for testing
set "PATH_ARG=%1"
set "RAT_NAME=%2"

if "%PATH_ARG%"=="" set "PATH_ARG=..\data\experiment_results"
if "%RAT_NAME%"=="" set "RAT_NAME=test"
if "%DATA_ACQUISITION_EPHYS_CHANNELS%"=="" set "DATA_ACQUISITION_EPHYS_CHANNELS=0,1,2,3,4,5,6,7"

set "SCRIPT=%~dp0..\bonsai\bonsai_ephys_miniscope.bonsai"
set "LAYOUT=%~dp0..\bonsai\bonsai_ephys_miniscope_syringe.layout"

REM Run Bonsai with parameters
bonsai --no-editor --visualizer-layout "%LAYOUT%" -p path="%PATH_ARG%" -p rat_name="%RAT_NAME%" -p EphysChannels="%DATA_ACQUISITION_EPHYS_CHANNELS%" "%SCRIPT%"

if %ERRORLEVEL% NEQ 0 (
    echo Bonsai exited with error %ERRORLEVEL%
)
exit /b %ERRORLEVEL%
REM Bonsai launcher for Ephys + Miniscope + Syringe
REM Update BONSAI_EXE to point to your Bonsai executable.
REM This workflow file should be configured for ephys + miniscope with syringe control.

set "BONSAI_EXE=C:\Program Files\Bonsai\Bonsai.exe"
set "SCRIPT=%~dp0workflow_ephys_miniscope_syringe.bonsai"

REM Run Bonsai with ephys + miniscope + syringe configuration
"%BONSAI_EXE%" "%SCRIPT%"

if %ERRORLEVEL% NEQ 0 (
    echo Bonsai exited with error %ERRORLEVEL%
)
exit /b %ERRORLEVEL%
