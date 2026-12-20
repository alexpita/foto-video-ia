**Italiano** | [English](HOW_TO_IMPROVE.md)

# Come ottenere risultati migliori

Hai installato tutto e le immagini escono mediocri? Quasi sempre il problema è la descrizione o un'impostazione. Parti da qui.

## 1. Scrivi la descrizione in inglese, e completa

Metti in fila: **chi**, **cosa fa**, **dove**, **con che luce**, **come è inquadrato**.

| Così così | Meglio |
|---|---|
| `un pescatore` | `close-up photo of an old fisherman repairing a net on a wooden pier, warm evening light, shallow depth of field` |
| `una volpe nella neve` | `a red fox walking in fresh snow at sunrise, pine forest behind, soft golden light, wildlife photography` |

Se non sai l'inglese, fai tradurre la frase a un traduttore.

## 2. Prova più volte

Il **seed** è il numero che decide il punto di partenza. Con la stessa frase, seed diversi danno immagini diverse. Genera 4 o 5 immagini e tieni la migliore. Quando una ti piace, segnati il seed per rifarla.

## 3. Per le foto lascia CFG 1 e 8 step

Il modello delle foto è fatto per lavorare così. Un CFG più alto rovina l'immagine. Con CFG 1 il campo *negative prompt* non ha effetto.

## 4. Foto Plus

**FOTO_PLUS.bat** usa due cose in più:

- lo stesso modello in una versione meno compressa (Q8 invece di Q4);
- una LoRA, `foto_luce`, pensata per luci e ombre più realistiche ([Flow-DPO](https://huggingface.co/F16/z-image-turbo-flow-dpo)).

Si installa con `SCARICA.bat`, rispondendo **S** a Foto Plus e alla sua LoRA: sono altri 6,8 GB.

**Dal browser** (doppio click su `FOTO_PLUS.bat`):

1. premi **LoRA**, poi **Add LoRA**;
2. scegli `foto_luce` e metti **0.8** come forza;
3. scrivi la descrizione, premi **Generate**, poi **Download** per salvare.

Senza il passo 1 e 2 la LoRA non viene usata.

**Da riga di comando** la LoRA, se installata, si aggiunge da sola e la foto finisce nella cartella `output`:

```
.\crea\FOTO_PLUS.bat "a red fox walking in fresh snow at sunrise"
```

Cosa aspettarsi: nella nostra prova cambia soprattutto la luce, più calda e contrastata, con ombre più scure. Non è per forza meglio: se preferisci l'altra, usa `FOTO.bat`. La descrizione conta molto di più.

Foto Plus occupa più memoria di Foto. Su una Radeon 780M con 32 GB di RAM una foto 768x432 da riga di comando ha richiesto circa 1 minuto e 40 secondi. Salva il tuo lavoro prima di generare.

## 5. Video

- Aggiungi sempre la LoRA `wan_veloce` con forza 1. Senza, il video viene male.
- Un solo soggetto e un movimento semplice: `a red fox walking slowly in the snow, static camera`.
- Il modello dei video è piccolo: non aspettarti la qualità delle foto.

## Se esce male

| Cosa vedi | Cosa fare |
|---|---|
| Immagine che non c'entra con la richiesta | Scrivi in inglese |
| Immagine generica, piatta | Aggiungi luogo, luce e inquadratura |
| Colori bruciati, contorni duri | Riporta CFG a 1; abbassa la forza della LoRA |
| Video fatto di macchie | Aggiungi `wan_veloce` |
| Pulsante Generate grigio | Nel menu del modello rimetti **Current server model** |
| Mani con dita in più | Cambia seed, oppure inquadra senza le mani in primo piano |
| Personaggio che cambia faccia | È normale: serve una LoRA addestrata su quel personaggio |
