@echo off
setlocal
cd /d "%~dp0.."

rem Immagini in stile cartoni animati 3D. Usa il modello di FOTO.bat, non scarica altro.
rem Doppio click: apre l'interfaccia con lo stile gia' scritto.
rem Con un testo genera subito:  .\crea\CARTONI_3D.bat "a fox riding a bicycle"
rem Per cambiare stile modifica la riga qui sotto.

set "STILE=3D animated movie style render, rounded stylized character, big expressive eyes, soft studio lighting, vibrant colors"
set "NOME=cartoni_3d"
call "%~dp0FOTO.bat" %1
