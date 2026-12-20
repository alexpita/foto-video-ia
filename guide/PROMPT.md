**Italiano** | [English](PROMPTS.md)

# I prompt degli esempi

Questi sono i prompt usati nel video, con il risultato che hanno dato. Copiali, incollali nel riquadro e cambia quello che vuoi.

Ogni volta esce un'immagine diversa, anche con lo stesso prompt. Se la prima non ti piace, premi di nuovo **Generate**.

## Foto

### Foto realistica

![Foto realistica](esempi/foto.jpg)

Apri `crea/FOTO.bat`

```text
A cozy mountain cabin by a lake at sunrise, light fog on the water, realistic photo
```

### Foto Plus

![Foto Plus](esempi/foto_plus.jpg)

Apri `crea/FOTO_PLUS.bat` · LoRA: `foto_luce`, 0.8

```text
A barista pouring latte art in a small Italian cafe, warm morning light, realistic photo
```

### Pixel art

![Pixel art](esempi/pixel.jpg)

Apri `crea/FOTO.bat` · LoRA: `pixel_art_style_z_image_turbo`, 1

Questa LoRA non la scarica `SCARICA.bat`. Prendi il file `.safetensors` da [Hugging Face](https://huggingface.co/tarn59/pixel_art_style_lora_z_image_turbo) e mettilo in `lora/foto`.

```text
Pixel art style. A medieval castle on a cliff at sunset, flying dragon
```

### Cartone 2D

![Cartone 2D](esempi/cartoni.jpg)

Apri `crea/CARTONI.bat`

Lo stile è già scritto nel riquadro: aggiungi in fondo solo questo.

```text
a fox riding a bicycle in a sunny park
```

Prompt completo:

```text
2D cartoon illustration, bold clean outlines, flat bright colors, simple shapes, cheerful expressive character design, a fox riding a bicycle in a sunny park
```

### Cartone 3D

![Cartone 3D](esempi/cartoni_3d.jpg)

Apri `crea/CARTONI_3D.bat`

Lo stile è già scritto nel riquadro: aggiungi in fondo solo questo.

```text
a small robot watering flowers in a garden
```

Prompt completo:

```text
3D animated movie style render, rounded stylized character, big expressive eyes, soft studio lighting, vibrant colors, a small robot watering flowers in a garden
```

### Comics

![Comics](esempi/comics.jpg)

Apri `crea/COMICS.bat`

Lo stile è già scritto nel riquadro: aggiungi in fondo solo questo.

```text
a masked hero with a red cape jumping between skyscrapers at night
```

Prompt completo:

```text
comic book illustration, bold black ink lines, halftone dots, saturated colors, dramatic shadows, dynamic action pose, a masked hero with a red cape jumping between skyscrapers at night
```

### Manga

![Manga](esempi/manga.jpg)

Apri `crea/MANGA.bat`

Lo stile è già scritto nel riquadro: aggiungi in fondo solo questo.

```text
a samurai with a sword in the rain, bamboo forest
```

Prompt completo:

```text
black and white manga illustration, fine ink lines, screentone shading, speed lines, high contrast, monochrome, a samurai with a sword in the rain, bamboo forest
```

### Anime

![Anime](esempi/anime.jpg)

Apri `crea/ANIME.bat`

```text
masterpiece, best quality, samurai warrior in armor, long red scarf, cherry blossoms, sunset, detailed sky
```

## Video

Per tutti: apri `crea/VIDEO.bat`, aggiungi la LoRA `wan_veloce` con forza 1. Ogni video dura circa 2 secondi.

### Realistico

![Realistico](esempi/video_realistico.webp)

```text
A red fox walking through a snowy forest, sunlight between the trees, cinematic, realistic
```

### Cartone 2D

![Cartone 2D](esempi/video_cartoni.webp)

```text
2D cartoon animation, bold outlines, flat bright colors, a happy fox riding a bicycle in a sunny park
```

### Cartone 3D

![Cartone 3D](esempi/video_cartoni_3d.webp)

```text
3D animated movie style, a cute small robot watering flowers in a garden, soft light, vibrant colors
```

### Comics

![Comics](esempi/video_comics.webp)

```text
Comic book style animation, bold black ink lines, saturated colors, a masked hero with a red cape flying over a city at night
```

### Manga

![Manga](esempi/video_manga.webp)

```text
Black and white manga style animation, ink lines, a samurai walking in the rain in a bamboo forest, monochrome
```

### Anime

![Anime](esempi/video_anime.webp)

```text
Anime style animation, a samurai with a long red scarf moving in the wind, cherry blossom petals falling, sunset
```
