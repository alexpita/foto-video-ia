@echo off
setlocal
cd /d "%~dp0.."

rem Immagini in stile fumetto manga in bianco e nero. Usa il modello di FOTO.bat, non scarica altro.
rem Doppio click: apre l'interfaccia con lo stile gia' scritto.
rem Con un testo genera subito:  .\crea\MANGA.bat "a fox riding a bicycle"
rem Per cambiare stile modifica la riga qui sotto.

set "STILE=black and white manga illustration, fine ink lines, screentone shading, speed lines, high contrast, monochrome"
set "NOME=manga"
call "%~dp0FOTO.bat" %1
