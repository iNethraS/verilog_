@echo off
setlocal ENABLEDELAYEDEXPANSION

IF "%~1"=="" (
    echo Usage: sim.bat ^<project_name^>
    exit /b 1
)

:: Set the project folder path
set "PROJECT_DIR=%~dp0%1"
cd /d "%PROJECT_DIR%" || (
    echo Failed to change directory to "%PROJECT_DIR%"
    exit /b
)

:: Clean up old compiled files
vdel -all >nul 2>&1

:: Create work directory
vlib work

:: Compile all Verilog files
for %%f in (*.v) do (
    echo Compiling %%f ...
    vlog %%f
)

:: Find testbench name
set "TB_NAME="
for %%f in (*_tb.v) do (
    set "TB_NAME=%%~nf"
)

:: Simulate
if defined TB_NAME (
    echo Simulating testbench: !TB_NAME!
    vsim -c work.!TB_NAME! -do "run -all; quit"
) else (
    echo No testbench file found matching *_tb.v
)

endlocal
