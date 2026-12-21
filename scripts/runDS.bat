@echo off
setlocal enabledelayedexpansion

set "ROOT=socials"
echo Creating %ROOT% directory structure...

mkdir "%ROOT%" 2>nul
cd /d "%ROOT%"

mkdir "assets" 2>nul
type nul > "assets\.gitkeep"

for %%P in (
    "01-student-era"
    "02-industry-era"
    "03-founder-and-consulting"
) do (
    for %%D in (
        "01-silicon-quantum"
        "02-eda-and-vlsi"
        "03-rad-hard-and-hardware-security"
        "04-ai-silicon-and-accelerators"
        "05-ev-uam-and-space-systems"
    ) do (
        mkdir "%%~P\%%~D" 2>nul
        type nul > "%%~P\%%~D\.gitkeep"
    )
)

if not exist "README.md" (
    (
        echo # Quantum2Cosmos ^(socials^)
        echo.
        echo ^> **RTL · VLSI · EDA · Embedded SoC ^| AI Silicon ^& Quantum Chips · EV, UAM, Space ^& Cosmos · Rad-Hard ^& Hardware Security**
    ) > "README.md"
)

git init -b main
git add .
git commit -m "chore: initialize Quantum2Cosmos socials directory structure"

echo.
echo Done! All 16 folders created and committed in "%CD%".
pause
