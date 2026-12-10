[Italiano](README.md) | **English**

# Free AI photos and videos on your own PC

You write a description, your computer creates the photo or video. No subscription, no generation limit. You only need the internet for the first download.

## What you need

- Windows 10 or 11
- about 20 GB of free disk space (7 GB more if you use Foto Plus)
- tested on a PC with 32 GB of RAM

## How to do it

1. On this page press the green **Code** button, then **Download ZIP**.
2. Extract the ZIP into a folder (right click, **Extract all**).
3. Double click **SCARICA.bat** ("scarica" means "download"). It picks the right engine for your graphics card and downloads the models (about 16 GB). No Python or other programs needed: if Microsoft Visual C++ is missing it installs it, and Windows asks you to confirm.
4. Double click **FOTO.bat** (photos) or **VIDEO.bat** (videos). The browser opens: write the description in English and press **Generate**.

If Windows shows "Windows protected your PC", press **More info** and then **Run anyway**. Before that, you can open the file with Notepad and read what it does.

## Messages in the scripts are in Italian

| You see | It means |
|---|---|
| `Prima lancia SCARICA.bat` | Run SCARICA.bat first |
| `scarico: ...` | downloading: ... |
| `gia' presente: ...` | already downloaded: ... |
| `TUTTO SCARICATO` | Everything downloaded |
| `ERRORE. Controlla internet e spazio su disco` | Error. Check your internet connection and disk space |
| `Cosa vuoi creare? Scrivi foto oppure video` | What do you want to create? Type `foto` or `video` |
| `Descrivi la foto` / `Descrivi il video` | Describe the photo / the video |
| `Foto salvata` / `Video salvato` | Photo saved / Video saved |
| `Lascia aperta questa finestra` | Keep this window open |

## Better photos

Read [HOW_TO_IMPROVE.md](HOW_TO_IMPROVE.md): what matters most is how you write the description.

There is also **FOTO_PLUS.bat**, with a less compressed model and a LoRA for lighting. Use it after `SCARICA.bat`: the first time it downloads 6.8 GB more.

## Important for videos

Before pressing Generate open the **LoRA** button, press **Add LoRA**, choose `wan_veloce` and leave 1 as the strength. Without it the video comes out badly.

`wan_veloce` is **only for videos**. If `wan_veloce (unavailable)` appears on photos, press **Remove** and then **Done**.

The result is not saved automatically: press **Download**.

Photos and videos are used one at a time. To switch, close the black window and open the other file.

## Adding more LoRAs

1. Download the LoRA `.safetensors` file.
2. Put it in `lora` if it is for videos, in `lora_foto` if it is for photos.
3. Reopen `VIDEO.bat` or `FOTO.bat`, then **LoRA**, **Add LoRA**, choose the file.

The LoRA must be made for the same model: **Wan 2.1 T2V 1.3B** for videos, **Z-Image-Turbo** for photos. LoRAs for other models do not work. For videos keep `wan_veloce` as well.

## Which hardware is used

| Your PC | Engine | Tested |
|---|---|---|
| NVIDIA card | CUDA | no |
| Radeon or Intel, integrated too | Vulkan | yes, on a Radeon 780M |
| No usable card | CPU | yes |

If the card does not respond, `SCARICA.bat` moves on to the next engine by itself, down to the CPU. If generation gives an error or the PC struggles, use the CPU with `.\SCARICA.bat cpu`.

To force a choice, open the Command Prompt in the folder and type `.\SCARICA.bat cpu` (or `cuda`, `vulkan`, `rocm` for Radeon RX cards, not tested).

## Measured times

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

Engine and models are not in this repository: `SCARICA.bat` gets them from their authors' pages, each with its own license.

The same steps as single commands: [COMMANDS.txt](COMMANDS.txt).
