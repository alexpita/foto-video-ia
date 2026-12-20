@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0.."

rem Doppio click: apre l'interfaccia nel browser.
rem Con un testo genera subito:  .\crea\VIDEO.bat "a red fox walking in the snow"
rem NVIDIA: circa 2 secondi a 832x480. CPU: circa 1 secondo a 480x272.

if not exist motore\sd-cli.exe (
  echo Prima lancia SCARICA.bat, nella cartella principale
  pause
  exit /b 1
)

if not exist modelli\wan2.1_t2v_1.3B_fp16.safetensors (
  echo Questo modello non e' installato.
  echo Lancia SCARICA.bat e rispondi S a: Video
  pause
  exit /b 1
)

if "%~1"=="" (
  call "%~dp0..\sistema\INTERFACCIA.bat" video
  exit /b
)

set "TESTO=%~1"
if not defined TESTO set /p "TESTO=Descrivi il video (meglio in inglese): "
if not defined TESTO exit /b 1
set "TESTO=!TESTO:"=!"

for /f %%t in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "ORA=%%t"
if not exist output mkdir output
set "FILE=output\video_!ORA!"

set "SCHEDA=cpu"
if exist motore\ggml-vulkan.dll set "SCHEDA=vulkan"
if exist motore\tipo.txt set /p "SCHEDA="<motore\tipo.txt
set "BACKEND="
if /i "!SCHEDA!"=="vulkan" set "BACKEND=--backend te=cpu"
set "GRANDE="
if /i "!SCHEDA!"=="cuda" set "GRANDE=1"
if /i "!SCHEDA!"=="rocm" set "GRANDE=1"
set "MISURE=-W 832 -H 480 --video-frames 33 --steps 8"
if not defined GRANDE set "MISURE=-W 480 -H 272 --video-frames 17 --steps 6"

set "LORA="
if exist lora\video\wan_veloce.safetensors set "LORA= <lora:wan_veloce:1>"

motore\sd-cli.exe -M vid_gen ^
  --diffusion-model modelli\wan2.1_t2v_1.3B_fp16.safetensors ^
  --vae modelli\wan_2.1_vae.safetensors ^
  --t5xxl modelli\umt5-xxl-encoder-Q8_0.gguf ^
  --lora-model-dir lora\video ^
  -p "!TESTO!!LORA!" ^
  --cfg-scale 1.0 --sampling-method euler --flow-shift 8.0 ^
  !MISURE! --fps 16 -s -1 ^
  !BACKEND! --offload-to-cpu --vae-tiling ^
  -o "!FILE!.avi"

if errorlevel 1 (
  echo ERRORE nella generazione.
  pause
  exit /b 1
)

rem Conversione in mp4 se ffmpeg e' disponibile
set "FFMPEG="
if exist ffmpeg_percorso.txt set /p "FFMPEG="<ffmpeg_percorso.txt
if not defined FFMPEG where ffmpeg >nul 2>&1 && set "FFMPEG=ffmpeg"
set "RISULTATO=!FILE!.avi"
if defined FFMPEG (
  "!FFMPEG!" -y -loglevel error -i "!FILE!.avi" -c:v libx264 -crf 18 -pix_fmt yuv420p "!FILE!.mp4" && set "RISULTATO=!FILE!.mp4"
)
echo.
echo Video salvato: !RISULTATO!
if "%~1"=="" (
  start "" "!RISULTATO!"
  pause
)
