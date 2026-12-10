**Italiano** | [English](README.en.md)

# Foto e video con l'IA sul tuo PC, gratis

Scrivi una descrizione, il tuo computer crea la foto o il video. Nessun abbonamento, nessun limite di generazioni. Internet serve solo per il primo scaricamento.

## Cosa serve

- Windows 10 o 11
- circa 20 GB liberi sul disco (altri 7 GB se usi Foto Plus)
- provato su un PC con 32 GB di RAM

## Come si fa

1. In questa pagina premi il pulsante verde **Code**, poi **Download ZIP**.
2. Estrai lo ZIP in una cartella (tasto destro, **Estrai tutto**).
3. Doppio click su **SCARICA.bat**. Sceglie il motore giusto per la tua scheda e scarica i modelli (circa 16 GB). Non servono Python né altri programmi: se manca Visual C++ di Microsoft lo installa lui, e Windows ti chiede conferma.
4. Doppio click su **FOTO.bat** oppure **VIDEO.bat**. Si apre il browser: scrivi la descrizione (meglio in inglese) e premi **Generate**.

Se Windows mostra "Windows ha protetto il PC", premi **Ulteriori informazioni** e poi **Esegui comunque**. Prima, se vuoi, apri il file con il Blocco note e leggi cosa fa.

## Foto migliori

Leggi [COME_MIGLIORARE.md](COME_MIGLIORARE.md): conta soprattutto come scrivi la descrizione.

C'è anche **FOTO_PLUS.bat**, con un modello meno compresso e una LoRA per le luci. Usalo dopo `SCARICA.bat`: la prima volta scarica altri 6,8 GB.

## Importante per i video

Prima di premere Generate apri il pulsante **LoRA**, premi **Add LoRA**, scegli `wan_veloce` e lascia 1 come forza. Senza, il video viene male.

`wan_veloce` serve **solo per i video**. Se nelle foto compare `wan_veloce (unavailable)`, premi **Remove** e poi **Done**.

Il risultato non si salva da solo: premi **Download**.

Foto e video si usano uno alla volta. Per passare dall'una all'altro chiudi la finestra nera e apri l'altro file.

## Aggiungere altre LoRA

1. Scarica il file `.safetensors` della LoRA.
2. Mettilo in `lora` se è per i video, in `lora_foto` se è per le foto.
3. Riapri `VIDEO.bat` o `FOTO.bat`, poi **LoRA**, **Add LoRA**, scegli il file.

La LoRA deve essere fatta per lo stesso modello: **Wan 2.1 T2V 1.3B** per i video, **Z-Image-Turbo** per le foto. Quelle per altri modelli non funzionano. Per i video lascia anche `wan_veloce`.

## Quale scheda viene usata

| Il tuo PC | Motore | Provato |
|---|---|---|
| Scheda NVIDIA | CUDA | no |
| Radeon o Intel, anche integrata | Vulkan | sì, su Radeon 780M |
| Nessuna scheda utilizzabile | CPU | sì |

Se la scheda non risponde, `SCARICA.bat` passa da solo al motore successivo, fino alla CPU. Se invece la generazione dà errore o il PC va in difficoltà, usa la CPU con `.\SCARICA.bat cpu`.

Per forzare una scelta, apri il Prompt dei comandi nella cartella e scrivi `.\SCARICA.bat cpu` (oppure `cuda`, `vulkan`, `rocm` per le Radeon RX, non provata).

## Tempi misurati

Ryzen 7 8700G con Radeon 780M:

| | Vulkan (780M) | CPU |
|---|---|---|
| Foto | circa 40 secondi (512x288) | 2 min 45 s |
| Video breve (480x272, 17 fotogrammi) | 2 min 30 s | 7 min |

Le foto delle due colonne non hanno la stessa misura, quindi il confronto sulle foto è solo indicativo.

## Attenzione

La generazione impegna molto la scheda video. Su una Radeon 780M un video grande (832x480) con Vulkan ha causato una volta una schermata blu. Salva il tuo lavoro prima di generare e, con le schede integrate, lascia le misure piccole.

## Cosa viene usato

- [stable-diffusion.cpp](https://github.com/leejet/stable-diffusion.cpp), il motore
- Z-Image-Turbo per le foto, Wan 2.1 per i video, LoRA CausVid per renderli veloci
- LoRA [Flow-DPO](https://huggingface.co/F16/z-image-turbo-flow-dpo) per Foto Plus

Motore e modelli non sono in questo repository: `SCARICA.bat` li prende dalle pagine dei rispettivi autori, ognuno con la sua licenza.
