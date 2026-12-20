@echo off
setlocal
cd /d "%~dp0.."

rem Immagini in stile cartoni animati 2D. Usa il modello di FOTO.bat, non scarica altro.
rem Doppio click: apre l'interfaccia con lo stile gia' scritto.
rem Con un testo genera subito:  .\crea\CARTONI.bat "a fox riding a bicycle"
rem Per cambiare stile modifica la riga qui sotto.

set "STILE=2D cartoon illustration, bold clean outlines, flat bright colors, simple shapes, cheerful expressive character design"
set "NOME=cartoni"
call "%~dp0FOTO.bat" %1
