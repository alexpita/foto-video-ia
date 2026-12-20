[Italiano](../README.md) | **English**

# Free AI photos and videos on your own PC

You write a description, your computer creates the photo or video. No subscription, no generation limit. You only need the internet for the first download.

## What you need

- Windows 10 or 11
- disk space depends on what you install: about 20 GB for photos and videos, 7 GB more for Foto Plus, 2 GB for Anime
- tested on a PC with 32 GB of RAM

## How to do it

1. On this page press the green **Code** button, then **Download ZIP**.
2. Extract the ZIP into a folder (right click, **Extract all**).
3. Double click **SCARICA.bat** ("scarica" means "download"). For each model it asks whether you want it, and whether you want its LoRA: press **S** for yes, **N** for no. All the questions come first, then it picks the right engine for your graphics card and downloads by itself. To add more later, run it again. No Python or other programs needed: if Microsoft Visual C++ is missing it installs it, and Windows asks you to confirm.
4. Open the **crea** folder ("crea" means "create") and double click **FOTO.bat** (photos) or **VIDEO.bat** (videos). The browser opens: write the description in English and press **Generate**.

If Windows shows "Windows protected your PC", press **More info** and then **Run anyway**. Before that, you can open the file with Notepad and read what it does.

## Messages in the scripts are in Italian

| You see | It means |
|---|---|
| `Prima lancia SCARICA.bat` | Run SCARICA.bat first |
| `Scegli cosa installare: S = si', N = no` | Choose what to install: S = yes, N = no |
| `LoRA wan_veloce, senza i video vengono male` | wan_veloce LoRA, videos come out badly without it |
| `Questo modello non e' installato` | This model is not installed: run SCARICA.bat and answer S |
| `Gia' installato` | Already installed |
| `scarico: ...` | downloading: ... |
| `gia' presente: ...` | already downloaded: ... |
| `TUTTO SCARICATO` | Everything downloaded |
| `ERRORE. Controlla internet e spazio su disco` | Error. Check your internet connection and disk space |
| `Cosa vuoi creare? Scrivi foto oppure video` | What do you want to create? Type `foto` or `video` |
| `Descrivi la foto` / `Descrivi il video` | Describe the photo / the video |
| `Foto salvata` / `Video salvato` | Photo saved / Video saved |
| `Lascia aperta questa finestra` | Keep this window open |

## What is in the folders

| Folder | Contents |
|---|---|
| `crea` | the files you open to create photos and videos |
| `guide` | tips, this page, manual commands |
| `sistema` | used by the other files, no need to open it |
| `output` | results created from the command line |
| `lora` | LoRAs, split into `video`, `foto` and `anime` |

`output`, `lora`, `modelli` and `motore` appear after `SCARICA.bat`.

## Better photos

See [the example prompts](PROMPTS.md), each with the photo or video it made: feel free to copy them.

Read [HOW_TO_IMPROVE.md](HOW_TO_IMPROVE.md): what matters most is how you write the description.

There is also **FOTO_PLUS.bat**, with a less compressed model and a LoRA for lighting. Install it with `SCARICA.bat`, answering **S** to Foto Plus: it is 6.8 GB more.

## Cartoons, comics and anime

In the `crea` folder, double click the file for the style you want:

| File | Style | In `SCARICA.bat` answer S to |
|---|---|---|
| `CARTONI.bat` | 2D cartoon | Foto |
| `CARTONI_3D.bat` | 3D cartoon | Foto |
| `COMICS.bat` | colour comic book | Foto |
| `MANGA.bat` | black and white manga | Foto |
| `ANIME.bat` | anime, with its own model | Anime (2.1 GB) |

In the first four the style is already written in the box: add what you want to see at the end and press **Generate**. To change the style, open the file with Notepad and edit the `STILE` line.

In `ANIME.bat` the box is empty: write the whole description yourself.

## Is the Generate button greyed out?

The model menu is set to a recipe that needs other files. The menu is the first button at the bottom left.

1. Press that button.
2. Under **Recipe** choose the first entry, **Current server model**.
3. Press **Done**.

It can happen again if you reload the page: repeat the three steps. Do not choose "Anima": it is a different model, not the one used by `ANIME.bat`.

## Important for videos

Before pressing Generate open the **LoRA** button, press **Add LoRA**, choose `wan_veloce` and leave 1 as the strength. Without it the video comes out badly.

`wan_veloce` is **only for videos**. If `wan_veloce (unavailable)` appears on photos, press **Remove** and then **Done**.

The result is not saved automatically: press **Download**.

Photos and videos are used one at a time. To switch, close the black window and open the other file.

## Adding more LoRAs

1. Download the LoRA `.safetensors` file.
2. Put it in `lora/video` if it is for videos, in `lora/foto` if it is for photos and styles, in `lora/anime` if it is for `ANIME.bat`.
3. Reopen the file you were using, then **LoRA**, **Add LoRA**, choose the file.

The LoRA must be made for the same model: **Wan 2.1 T2V 1.3B** for videos, **Z-Image-Turbo** for photos, **Stable Diffusion 1.5** for anime. LoRAs for other models do not work. For videos keep `wan_veloce` as well.

## Which hardware is used

| Your PC | Engine | Tested |
|---|---|---|
| NVIDIA card | CUDA | yes, on an RTX 4060 Ti 16 GB |
| Radeon or Intel, integrated too | Vulkan | yes, on a Radeon 780M |
| No usable card | CPU | yes |

If the card does not respond, `SCARICA.bat` moves on to the next engine by itself, down to the CPU. If generation gives an error or the PC struggles, use the CPU with `.\SCARICA.bat cpu`.

To force a choice, open the Command Prompt in the folder and type `.\SCARICA.bat cpu` (or `cuda`, `vulkan`, `rocm` for Radeon RX cards, not tested).

## Measured times

NVIDIA RTX 4060 Ti 16 GB, from the browser:

| | Time |
|---|---|
| Photos, cartoons, comics, manga (1024x576) | 12-13 seconds |
| Photo Plus (1024x576) | 22 seconds |
| Anime (512x512) | 5 seconds |
| 2-second video (832x480, 33 frames) | about 1 minute |

Ryzen 7 8700G with Radeon 780M:

| | Vulkan (780M) | CPU |
|---|---|---|
| Photo | about 40 seconds (512x288) | 2 min 45 s |
| Short video (480x272, 17 frames) | 2 min 30 s | 7 min |

The photos in the two columns are not the same size, so the photo comparison is only a rough guide.

## Warning

Generation puts a heavy load on the graphics card. On a Radeon 780M a large video (832x480) with Vulkan once caused a blue screen. Save your work before generating and, with integrated cards, keep the sizes small.

## What is used

- [stable-diffusion.cpp](https://github.com/leejet/stable-diffusion.cpp), the engine
- Z-Image-Turbo for photos, Wan 2.1 for videos, CausVid LoRA to make them fast
- [Flow-DPO](https://huggingface.co/F16/z-image-turbo-flow-dpo) LoRA for Foto Plus
- [Counterfeit V3.0](https://huggingface.co/gsdf/Counterfeit-V3.0) for Anime

Engine and models are not in this repository: `SCARICA.bat` gets them from their authors' pages, each with its own license.

The same steps as single commands: [COMMANDS.txt](COMMANDS.txt).
