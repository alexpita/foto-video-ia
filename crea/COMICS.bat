@echo off
setlocal
cd /d "%~dp0.."

rem Immagini in stile fumetto a colori. Usa il modello di FOTO.bat, non scarica altro.
rem Doppio click: apre l'interfaccia con lo stile gia' scritto.
rem Con un testo genera subito:  .\crea\COMICS.bat "a fox riding a bicycle"
rem Per cambiare stile modifica la riga qui sotto.

set "STILE=comic book illustration, bold black ink lines, halftone dots, saturated colors, dramatic shadows, dynamic action pose"
set "NOME=comics"
call "%~dp0FOTO.bat" %1
