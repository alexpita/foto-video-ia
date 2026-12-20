@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0.."

rem Doppio click: apre l'interfaccia nel browser.
rem Con un testo genera subito:  .\crea\FOTO.bat "a red fox in the snow"

if not exist motore\sd-cli.exe (
  echo Prima lancia SCARICA.bat, nella cartella principale
  pause
  exit /b 1
)

if not exist modelli\z_image_turbo-Q4_K.gguf (
  echo Questo modello non e' installato.
  echo Lancia SCARICA.bat e rispondi S a: Foto
  pause
  exit /b 1
)

if "%~1"=="" (
  call "%~dp0..\sistema\INTERFACCIA.bat" foto
  exit /b
)

set "TESTO=%~1"
if not defined TESTO set /p "TESTO=Descrivi la foto (meglio in inglese): "
if not defined TESTO exit /b 1
set "TESTO=!TESTO:"=!"
rem STILE e NOME arrivano da CARTONI.bat, COMICS.bat e simili
if defined STILE set "TESTO=!STILE!, !TESTO!"
if not defined NOME set "NOME=foto"

for /f %%t in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "ORA=%%t"
if not exist output mkdir output
set "FILE=output\!NOME!_!ORA!.png"

set "SCHEDA=cpu"
if exist motore\ggml-vulkan.dll set "SCHEDA=vulkan"
if exist motore\tipo.txt set /p "SCHEDA="<motore\tipo.txt
set "BACKEND="
if /i "!SCHEDA!"=="vulkan" set "BACKEND=--backend te=cpu"
set "GRANDE="
if /i "!SCHEDA!"=="cuda" set "GRANDE=1"
if /i "!SCHEDA!"=="rocm" set "GRANDE=1"
set "MISURE=-W 1024 -H 576"
if not defined GRANDE set "MISURE=-W 768 -H 432"

motore\sd-cli.exe ^
  --diffusion-model modelli\z_image_turbo-Q4_K.gguf ^
  --vae modelli\ae.safetensors ^
  --llm modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf ^
  -p "!TESTO!" ^
  --cfg-scale 1.0 --steps 8 !MISURE! -s -1 ^
  !BACKEND! --offload-to-cpu --vae-tiling ^
  -o "!FILE!"

if errorlevel 1 (
  echo ERRORE nella generazione.
  pause
  exit /b 1
)
echo.
echo Foto salvata: !FILE!
if "%~1"=="" (
  start "" "!FILE!"
  pause
)
