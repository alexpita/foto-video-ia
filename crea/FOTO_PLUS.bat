@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0.."

rem Foto potenziate: modello meno compresso (Q8) e LoRA per luci piu' realistiche.
rem Doppio click: apre l'interfaccia nel browser.
rem Con un testo genera subito:  .\crea\FOTO_PLUS.bat "a red fox in the snow"
rem Modello e LoRA si installano con SCARICA.bat, rispondendo S a Foto Plus

if not exist motore\sd-cli.exe goto manca
if not exist modelli\ae.safetensors goto manca
if not exist modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf goto manca

if not exist modelli\z_image_turbo-Q8_0.gguf goto manca

if "%~1"=="" (
  call "%~dp0..\sistema\INTERFACCIA.bat" foto_plus
  exit /b
)

set "TESTO=%~1"
set "TESTO=!TESTO:"=!"

for /f %%t in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "ORA=%%t"
if not exist output mkdir output
set "FILE=output\foto_plus_!ORA!.png"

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

set "LORA="
if exist lora\foto\foto_luce.safetensors set "LORA= <lora:foto_luce:0.8>"
if not exist lora\foto mkdir lora\foto

motore\sd-cli.exe ^
  --diffusion-model modelli\z_image_turbo-Q8_0.gguf ^
  --vae modelli\ae.safetensors ^
  --llm modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf ^
  --lora-model-dir lora\foto ^
  -p "!TESTO!!LORA!" ^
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
exit /b 0

:manca
echo Lancia SCARICA.bat e rispondi S a: Foto Plus
pause
exit /b 1
