[Italiano](PROMPT.md) | **English**

# Example prompts

These are the prompts used in the video, with the result each one gave. Copy them, paste them into the box and change whatever you like.

You get a different image every time, even with the same prompt. If you don't like the first one, press **Generate** again.

## Photos

### Realistic photo

![Realistic photo](esempi/foto.jpg)

Open `crea/FOTO.bat`

```text
A cozy mountain cabin by a lake at sunrise, light fog on the water, realistic photo
```

### Photo Plus

![Photo Plus](esempi/foto_plus.jpg)

Open `crea/FOTO_PLUS.bat` · LoRA: `foto_luce`, 0.8

```text
A barista pouring latte art in a small Italian cafe, warm morning light, realistic photo
```

### Pixel art

![Pixel art](esempi/pixel.jpg)

Open `crea/FOTO.bat` · LoRA: `pixel_art_style_z_image_turbo`, 1

`SCARICA.bat` does not download this LoRA. Get the `.safetensors` file from [Hugging Face](https://huggingface.co/tarn59/pixel_art_style_lora_z_image_turbo) and put it in `lora/foto`.

```text
Pixel art style. A medieval castle on a cliff at sunset, flying dragon
```

### 2D cartoon

![2D cartoon](esempi/cartoni.jpg)

Open `crea/CARTONI.bat`

The style is already in the box: just add this at the end.

```text
a fox riding a bicycle in a sunny park
```

Full prompt:

```text
2D cartoon illustration, bold clean outlines, flat bright colors, simple shapes, cheerful expressive character design, a fox riding a bicycle in a sunny park
```

### 3D cartoon

![3D cartoon](esempi/cartoni_3d.jpg)

Open `crea/CARTONI_3D.bat`

The style is already in the box: just add this at the end.

```text
a small robot watering flowers in a garden
```

Full prompt:

```text
3D animated movie style render, rounded stylized character, big expressive eyes, soft studio lighting, vibrant colors, a small robot watering flowers in a garden
```

### Comics

![Comics](esempi/comics.jpg)

Open `crea/COMICS.bat`

The style is already in the box: just add this at the end.

```text
a masked hero with a red cape jumping between skyscrapers at night
```

Full prompt:

```text
comic book illustration, bold black ink lines, halftone dots, saturated colors, dramatic shadows, dynamic action pose, a masked hero with a red cape jumping between skyscrapers at night
```

### Manga

![Manga](esempi/manga.jpg)

Open `crea/MANGA.bat`

The style is already in the box: just add this at the end.

```text
a samurai with a sword in the rain, bamboo forest
```

Full prompt:

```text
black and white manga illustration, fine ink lines, screentone shading, speed lines, high contrast, monochrome, a samurai with a sword in the rain, bamboo forest
```

### Anime

![Anime](esempi/anime.jpg)

Open `crea/ANIME.bat`

```text
masterpiece, best quality, samurai warrior in armor, long red scarf, cherry blossoms, sunset, detailed sky
```

## Videos

For all of them: open `crea/VIDEO.bat` and add the `wan_veloce` LoRA with strength 1. Each video lasts about 2 seconds.

### Realistic

![Realistic](esempi/video_realistico.webp)

```text
A red fox walking through a snowy forest, sunlight between the trees, cinematic, realistic
```

### 2D cartoon

![2D cartoon](esempi/video_cartoni.webp)

```text
2D cartoon animation, bold outlines, flat bright colors, a happy fox riding a bicycle in a sunny park
```

### 3D cartoon

![3D cartoon](esempi/video_cartoni_3d.webp)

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
