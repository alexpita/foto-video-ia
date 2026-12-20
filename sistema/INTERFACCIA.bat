@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0.."

rem Apre l'interfaccia web nel browser: http://127.0.0.1:1234
rem Uso: doppio click, oppure  .\sistema\INTERFACCIA.bat foto  /  .\sistema\INTERFACCIA.bat video

if not exist motore\sd-server.exe (
  echo Prima lancia SCARICA.bat, nella cartella principale
  pause
  exit /b 1
)

set "COSA=%~1"
if not defined COSA set /p "COSA=Cosa vuoi creare? Scrivi foto oppure video: "

rem Misure grandi solo con scheda dedicata (cuda, rocm), piccole altrimenti
set "SCHEDA=cpu"
if exist motore\ggml-vulkan.dll set "SCHEDA=vulkan"
if exist motore\tipo.txt set /p "SCHEDA="<motore\tipo.txt
set "BACKEND="
if /i "!SCHEDA!"=="vulkan" set "BACKEND=--backend te=cpu"
set "GRANDE="
if /i "!SCHEDA!"=="cuda" set "GRANDE=1"
if /i "!SCHEDA!"=="rocm" set "GRANDE=1"

if /i "!COSA!"=="foto" goto foto
if /i "!COSA!"=="foto_plus" goto fotoplus
if /i "!COSA!"=="video" goto video
echo Scrivi foto oppure video.
pause
exit /b 1

:foto
if not exist modelli\z_image_turbo-Q4_K.gguf goto manca
set "MISURE=-W 1024 -H 576"
if not defined GRANDE set "MISURE=-W 768 -H 432"
set MODELLI=--diffusion-model modelli\z_image_turbo-Q4_K.gguf --vae modelli\ae.safetensors --llm modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf --lora-model-dir lora\foto
if not exist lora\foto mkdir lora\foto
set "OPZIONI=--cfg-scale 1.0 --steps 8"
if not defined STILE goto avvia
set OPZIONI=!OPZIONI! -p "!STILE!, "
echo.
echo Lo stile e' gia' scritto nel riquadro: aggiungi in fondo cosa vuoi vedere.
goto avvia

:fotoplus
set "MISURE=-W 1024 -H 576"
if not defined GRANDE set "MISURE=-W 768 -H 432"
set MODELLI=--diffusion-model modelli\z_image_turbo-Q8_0.gguf --vae modelli\ae.safetensors --llm modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf --lora-model-dir lora\foto
set "OPZIONI=--cfg-scale 1.0 --steps 8"
if not exist lora\foto mkdir lora\foto
if not exist lora\foto\foto_luce.safetensors goto avvia
echo.
echo FOTO PLUS: nel browser premi LoRA, Add LoRA, scegli foto_luce, forza 0.8
goto avvia

:video
if not exist modelli\wan2.1_t2v_1.3B_fp16.safetensors goto manca
set "MISURE=-W 832 -H 480 --video-frames 33 --steps 8"
if not defined GRANDE set "MISURE=-W 480 -H 272 --video-frames 17 --steps 6"
set MODELLI=--diffusion-model modelli\wan2.1_t2v_1.3B_fp16.safetensors --vae modelli\wan_2.1_vae.safetensors --t5xxl modelli\umt5-xxl-encoder-Q8_0.gguf --lora-model-dir lora\video
set "OPZIONI=--cfg-scale 1.0 --sampling-method euler --flow-shift 8.0"
echo.
if exist lora\video\wan_veloce.safetensors (
  echo VIDEO: nel browser premi LoRA, Add LoRA, scegli wan_veloce, forza 1
) else (
  echo Manca la LoRA wan_veloce: i video verranno male. Lancia SCARICA.bat per aggiungerla.
)

:avvia
echo.
echo Interfaccia su http://127.0.0.1:1234
echo Lascia aperta questa finestra. Per chiudere: Ctrl+C
echo.
rem Chiude l'interfaccia aperta prima, altrimenti il browser mostra quella vecchia
"%SystemRoot%\System32\taskkill.exe" /f /im sd-server.exe >nul 2>&1

rem Apre il browser appena il server risponde
start "" /b powershell -NoProfile -WindowStyle Hidden -Command "for($i=0;$i -lt 120;$i++){try{Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 http://127.0.0.1:1234 | Out-Null; Start-Process http://127.0.0.1:1234; break}catch{Start-Sleep 1}}"
motore\sd-server.exe !MODELLI! !OPZIONI! !MISURE! !BACKEND! --offload-to-cpu --vae-tiling --output-dir output
if errorlevel 1 pause
exit /b

:manca
echo Questo modello non e' installato: lancia SCARICA.bat e rispondi S.
pause
exit /b 1
