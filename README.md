**Italiano** | [English](guide/README.en.md)

# Foto e video con l'IA sul tuo PC, gratis

Scrivi una descrizione, il tuo computer crea la foto o il video. Nessun abbonamento, nessun limite di generazioni. Internet serve solo per il primo scaricamento.

## Cosa serve

- Windows 10 o 11
- spazio sul disco secondo cosa installi: circa 20 GB per foto e video, altri 7 GB per Foto Plus, 2 GB per Anime
- provato su un PC con 32 GB di RAM

## Come si fa

1. In questa pagina premi il pulsante verde **Code**, poi **Download ZIP**.
2. Estrai lo ZIP in una cartella (tasto destro, **Estrai tutto**).
3. Doppio click su **SCARICA.bat**. Per ogni modello ti chiede se lo vuoi, e se vuoi la sua LoRA: premi **S** per sì, **N** per no. Le domande sono tutte all'inizio, poi sceglie il motore giusto per la tua scheda e scarica da solo. Per aggiungere altro in seguito, rilancialo. Non servono Python né altri programmi: se manca Visual C++ di Microsoft lo installa lui, e Windows ti chiede conferma.
4. Apri la cartella **crea** e fai doppio click su **FOTO.bat** oppure **VIDEO.bat**. Si apre il browser: scrivi la descrizione (meglio in inglese) e premi **Generate**.

Se Windows mostra "Windows ha protetto il PC", premi **Ulteriori informazioni** e poi **Esegui comunque**. Prima, se vuoi, apri il file con il Blocco note e leggi cosa fa.

## Cosa c'è nelle cartelle

| Cartella | Contenuto |
|---|---|
| `crea` | i file da aprire per creare foto e video |
| `guide` | consigli, versione inglese, comandi manuali |
| `sistema` | serve agli altri file, non aprirla |
| `output` | i risultati creati da riga di comando |
| `lora` | le LoRA, divise in `video`, `foto` e `anime` |

`output`, `lora`, `modelli` e `motore` compaiono dopo `SCARICA.bat`.

## Foto migliori

Guarda [i prompt degli esempi](guide/PROMPT.md), ognuno con la foto o il video che ha creato: puoi copiarli.

Leggi [COME_MIGLIORARE.md](guide/COME_MIGLIORARE.md): conta soprattutto come scrivi la descrizione.

C'è anche **FOTO_PLUS.bat**, con un modello meno compresso e una LoRA per le luci. Si installa con `SCARICA.bat`, rispondendo **S** a Foto Plus: sono altri 6,8 GB.

## Cartoni, fumetti e anime

Nella cartella `crea`, doppio click sul file dello stile che vuoi:

| File | Stile | In `SCARICA.bat` rispondi S a |
|---|---|---|
| `CARTONI.bat` | cartoni animati 2D | Foto |
| `CARTONI_3D.bat` | cartoni animati 3D | Foto |
| `COMICS.bat` | fumetto a colori | Foto |
| `MANGA.bat` | fumetto in bianco e nero | Foto |
| `ANIME.bat` | anime, con un modello dedicato | Anime (2,1 GB) |

Nei primi quattro lo stile è già scritto nel riquadro: aggiungi in fondo cosa vuoi vedere, in inglese, e premi **Generate**. Per cambiare stile apri il file con il Blocco note e modifica la riga `STILE`.

In `ANIME.bat` il riquadro è vuoto: scrivi tutto tu.

## Il pulsante Generate è grigio?

Nel menu del modello è stata scelta una ricetta che richiede altri file. Il menu è il primo pulsante in basso a sinistra.

1. Premi quel pulsante.
2. In **Recipe** scegli la prima voce, **Current server model**.
3. Premi **Done**.

Se ricarichi la pagina può succedere di nuovo: ripeti i tre passi. Non scegliere "Anima": è un altro modello, non quello di `ANIME.bat`.

## Importante per i video

Prima di premere Generate apri il pulsante **LoRA**, premi **Add LoRA**, scegli `wan_veloce` e lascia 1 come forza. Senza, il video viene male.

`wan_veloce` serve **solo per i video**. Se nelle foto compare `wan_veloce (unavailable)`, premi **Remove** e poi **Done**.

Il risultato non si salva da solo: premi **Download**.

Foto e video si usano uno alla volta. Per passare dall'una all'altro chiudi la finestra nera e apri l'altro file.

## Aggiungere altre LoRA

1. Scarica il file `.safetensors` della LoRA.
2. Mettilo in `lora/video` se è per i video, in `lora/foto` se è per le foto e gli stili, in `lora/anime` se è per `ANIME.bat`.
3. Riapri il file che usavi, poi **LoRA**, **Add LoRA**, scegli il file.

La LoRA deve essere fatta per lo stesso modello: **Wan 2.1 T2V 1.3B** per i video, **Z-Image-Turbo** per le foto, **Stable Diffusion 1.5** per l'anime. Quelle per altri modelli non funzionano. Per i video lascia anche `wan_veloce`.

## Quale scheda viene usata

| Il tuo PC | Motore | Provato |
|---|---|---|
| Scheda NVIDIA | CUDA | sì, su RTX 4060 Ti 16 GB |
| Radeon o Intel, anche integrata | Vulkan | sì, su Radeon 780M |
| Nessuna scheda utilizzabile | CPU | sì |

Se la scheda non risponde, `SCARICA.bat` passa da solo al motore successivo, fino alla CPU. Se invece la generazione dà errore o il PC va in difficoltà, usa la CPU con `.\SCARICA.bat cpu`.

Per forzare una scelta, apri il Prompt dei comandi nella cartella e scrivi `.\SCARICA.bat cpu` (oppure `cuda`, `vulkan`, `rocm` per le Radeon RX, non provata).

## Tempi misurati

NVIDIA RTX 4060 Ti 16 GB, dal browser:

| | Tempo |
|---|---|
| Foto, cartoni, comics, manga (1024x576) | 12-13 secondi |
| Foto Plus (1024x576) | 22 secondi |
| Anime (512x512) | 5 secondi |
| Video di 2 secondi (832x480, 33 fotogrammi) | circa 1 minuto |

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
- [Counterfeit V3.0](https://huggingface.co/gsdf/Counterfeit-V3.0) per Anime

Motore e modelli non sono in questo repository: `SCARICA.bat` li prende dalle pagine dei rispettivi autori, ognuno con la sua licenza.
