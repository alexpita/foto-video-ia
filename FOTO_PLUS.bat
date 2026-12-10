@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"

rem Foto potenziate: modello meno compresso (Q8) e LoRA per luci piu' realistiche.
rem Doppio click: apre l'interfaccia nel browser.
rem Con un testo genera subito:  .\FOTO_PLUS.bat "a red fox in the snow"
rem La prima volta scarica circa 6,8 GB.

if not exist motore\sd-cli.exe goto manca
if not exist modelli\ae.safetensors goto manca
if not exist modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf goto manca

set "CURL=%SystemRoot%\System32\curl.exe"
set "HF=https://huggingface.co"
if not exist lora_foto mkdir lora_foto
call :get modelli\z_image_turbo-Q8_0.gguf %HF%/leejet/Z-Image-Turbo-GGUF/resolve/main/z_image_turbo-Q8_0.gguf || goto errore
call :get lora_foto\foto_luce.safetensors %HF%/F16/z-image-turbo-flow-dpo/resolve/main/zit_fdpo_v1.safetensors || goto errore

if "%~1"=="" (
  call "%~dp0INTERFACCIA.bat" foto_plus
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

motore\sd-cli.exe ^
  --diffusion-model modelli\z_image_turbo-Q8_0.gguf ^
  --vae modelli\ae.safetensors ^
  --llm modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf ^
  --lora-model-dir lora_foto ^
  -p "!TESTO! <lora:foto_luce:0.8>" ^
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
echo Prima lancia SCARICA.bat
pause
exit /b 1

:errore
echo.
echo ERRORE. Controlla internet e spazio su disco, poi rilancia FOTO_PLUS.bat.
pause
exit /b 1

:get
if exist "%~1" exit /b 0
echo scarico: %~1
"%CURL%" -L --fail --retry 5 -C - -o "%~1.part" "%~2" || exit /b 1
move /y "%~1.part" "%~1" >nul
exit /b 0
