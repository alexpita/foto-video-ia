@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0.."

rem Foto in stile anime con Stable Diffusion 1.5: http://127.0.0.1:1234
rem Le LoRA per SD 1.5 vanno nella cartella lora\anime
rem Il modello si installa con SCARICA.bat, rispondendo S ad Anime

if not exist motore\sd-server.exe (
  echo Prima lancia SCARICA.bat, nella cartella principale
  pause
  exit /b 1
)

if not exist modelli\Counterfeit-V3.0_fix_fp16.safetensors (
  echo Questo modello non e' installato.
  echo Lancia SCARICA.bat e rispondi S a: Anime
  pause
  exit /b 1
)

set "SCHEDA=cpu"
if exist motore\ggml-vulkan.dll set "SCHEDA=vulkan"
if exist motore\tipo.txt set /p "SCHEDA="<motore\tipo.txt
set "BACKEND="
if /i "!SCHEDA!"=="vulkan" set "BACKEND=--backend te=cpu"
if not exist lora\anime mkdir lora\anime

echo.
echo Interfaccia su http://127.0.0.1:1234
echo Lascia aperta questa finestra. Per chiudere: Ctrl+C
echo.
rem Chiude l'interfaccia aperta prima, altrimenti il browser mostra quella vecchia
"%SystemRoot%\System32\taskkill.exe" /f /im sd-server.exe >nul 2>&1

rem Apre il browser appena il server risponde
start "" /b powershell -NoProfile -WindowStyle Hidden -Command "for($i=0;$i -lt 120;$i++){try{Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 http://127.0.0.1:1234 | Out-Null; Start-Process http://127.0.0.1:1234; break}catch{Start-Sleep 1}}"
motore\sd-server.exe -m modelli\Counterfeit-V3.0_fix_fp16.safetensors --lora-model-dir lora\anime -W 512 -H 512 --steps 20 --cfg-scale 7 --sampling-method dpm++2m --scheduler karras !BACKEND! --offload-to-cpu --vae-tiling --output-dir output
if errorlevel 1 pause
