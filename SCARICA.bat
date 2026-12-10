@echo off
setlocal
cd /d "%~dp0"

rem Uso: SCARICA.bat          (riconosce la scheda da solo)
rem      SCARICA.bat cuda     (NVIDIA)
rem      SCARICA.bat rocm     (Radeon RX dedicate, non provata)
rem      SCARICA.bat cpu      (va ovunque, lenta)
rem      SCARICA.bat vulkan   (Radeon e Intel, anche integrate: su una Radeon 780M
rem                            un video grande ha causato una schermata blu)

set "CURL=%SystemRoot%\System32\curl.exe"
set "TAR=%SystemRoot%\System32\tar.exe"
set "REL=https://github.com/leejet/stable-diffusion.cpp/releases/download/master-1218-1f84309"
set "HF=https://huggingface.co"

set "SCHEDA=%~1"
set "AUTO="
if not defined SCHEDA set "AUTO=1"
if not defined SCHEDA nvidia-smi >nul 2>&1 && set "SCHEDA=cuda"
if not defined SCHEDA if exist "%SystemRoot%\System32\vulkan-1.dll" set "SCHEDA=vulkan"
if not defined SCHEDA set "SCHEDA=cpu"

if /i not "%SCHEDA%"=="rocm" if /i not "%SCHEDA%"=="cuda" if /i not "%SCHEDA%"=="vulkan" if /i not "%SCHEDA%"=="cpu" (
  echo Scelta non valida: %SCHEDA%. Usa cuda, rocm, vulkan oppure cpu.
  exit /b 1
)

for %%d in (modelli lora output) do if not exist %%d mkdir %%d

rem Il motore richiede Visual C++ di Microsoft: se manca lo installa
set "MANCA="
for %%f in (msvcp140.dll vcruntime140.dll vcruntime140_1.dll vcomp140.dll) do if not exist "%SystemRoot%\System32\%%f" set "MANCA=1"
if not defined MANCA goto runtime_ok
echo Manca Visual C++ di Microsoft: lo scarico e lo installo. Conferma la richiesta di Windows.
"%CURL%" -L --fail --retry 5 -o vc_redist.x64.exe https://aka.ms/vs/17/release/vc_redist.x64.exe || goto errore
"%~dp0vc_redist.x64.exe" /install /passive /norestart
del vc_redist.x64.exe
:runtime_ok

echo === Motore: %SCHEDA% ===
set "ATTUALE="
if exist motore\tipo.txt set /p ATTUALE=<motore\tipo.txt
if /i "%ATTUALE%"=="%SCHEDA%" if exist motore\sd-cli.exe goto modelli

:installa
echo === Scarico il motore %SCHEDA% ===
if exist motore rmdir /s /q motore
mkdir motore
if /i "%SCHEDA%"=="rocm" call :motore sd-master-1f84309-bin-win-rocm-10.1.0-x64.zip || goto errore
if /i "%SCHEDA%"=="vulkan" call :motore sd-master-1f84309-bin-win-vulkan-x64.zip || goto errore
if /i "%SCHEDA%"=="cpu" call :motore sd-master-1f84309-bin-win-cpu-x64.zip || goto errore
if /i "%SCHEDA%"=="cuda" call :motore sd-master-1f84309-bin-win-cuda12-x64.zip || goto errore
if /i "%SCHEDA%"=="cuda" call :motore cudart-sd-bin-win-cu12-x64.zip || goto errore
>motore\tipo.txt echo %SCHEDA%

rem Scelta automatica: se la scheda non risponde, CUDA ripiega su Vulkan e Vulkan su CPU
if not defined AUTO goto modelli
if /i "%SCHEDA%"=="cpu" goto modelli
motore\sd-cli.exe --list-devices 2>nul | findstr /b /i "%SCHEDA%" >nul && goto modelli
echo La scheda non risponde con %SCHEDA%: provo un altro motore.
if /i "%SCHEDA%"=="cuda" (set "SCHEDA=vulkan") else set "SCHEDA=cpu"
goto installa

:modelli
echo === Modelli video (circa 9 GB) ===
call :get modelli\wan2.1_t2v_1.3B_fp16.safetensors %HF%/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/diffusion_models/wan2.1_t2v_1.3B_fp16.safetensors || goto errore
call :get modelli\wan_2.1_vae.safetensors %HF%/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/vae/wan_2.1_vae.safetensors || goto errore
call :get modelli\umt5-xxl-encoder-Q8_0.gguf %HF%/city96/umt5-xxl-encoder-gguf/resolve/main/umt5-xxl-encoder-Q8_0.gguf || goto errore
call :get lora\wan_veloce.safetensors %HF%/Kijai/WanVideo_comfy/resolve/main/Wan21_CausVid_bidirect2_T2V_1_3B_lora_rank32.safetensors || goto errore

echo === Modelli foto (circa 7 GB) ===
call :get modelli\z_image_turbo-Q4_K.gguf %HF%/leejet/Z-Image-Turbo-GGUF/resolve/main/z_image_turbo-Q4_K.gguf || goto errore
call :get modelli\ae.safetensors %HF%/Comfy-Org/z_image_turbo/resolve/main/split_files/vae/ae.safetensors || goto errore
call :get modelli\Qwen3-4B-Instruct-2507-Q4_K_M.gguf %HF%/unsloth/Qwen3-4B-Instruct-2507-GGUF/resolve/main/Qwen3-4B-Instruct-2507-Q4_K_M.gguf || goto errore

echo.
echo TUTTO SCARICATO. Ora usa FOTO.bat o VIDEO.bat
pause
exit /b 0

:errore
echo.
echo ERRORE. Controlla internet e spazio su disco, poi rilancia SCARICA.bat.
pause
exit /b 1

:motore
"%CURL%" -L --fail --retry 5 -o motore\pacchetto.zip "%REL%/%~1" || exit /b 1
"%TAR%" -xf motore\pacchetto.zip -C motore || exit /b 1
del motore\pacchetto.zip
exit /b 0

:get
if exist "%~1" (
  echo gia' presente: %~1
  exit /b 0
)
echo scarico: %~1
"%CURL%" -L --fail --retry 5 -C - -o "%~1.part" "%~2" || exit /b 1
move /y "%~1.part" "%~1" >nul
exit /b 0
