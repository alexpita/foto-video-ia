[Italiano](COME_MIGLIORARE.md) | **English**

# How to get better results

Everything installed and the images look mediocre? The problem is almost always the description or a setting. Start here.

## 1. Write the description in English, and make it complete

Put in order: **who**, **doing what**, **where**, **in what light**, **how it is framed**.

| So-so | Better |
|---|---|
| `a fisherman` | `close-up photo of an old fisherman repairing a net on a wooden pier, warm evening light, shallow depth of field` |
| `a fox in the snow` | `a red fox walking in fresh snow at sunrise, pine forest behind, soft golden light, wildlife photography` |

## 2. Try several times

The **seed** is the number that sets the starting point. With the same sentence, different seeds give different images. Generate 4 or 5 and keep the best. When you like one, write down its seed to make it again.

## 3. For photos keep CFG 1 and 8 steps

The photo model is made to work this way. A higher CFG ruins the image. At CFG 1 the *negative prompt* field has no effect.

## 4. Foto Plus

**FOTO_PLUS.bat** uses two extra things:

- the same model in a less compressed version (Q8 instead of Q4);
- a LoRA, `foto_luce`, meant for more realistic light and shadows ([Flow-DPO](https://huggingface.co/F16/z-image-turbo-flow-dpo)).

Install it with `SCARICA.bat`, answering **S** to Foto Plus and to its LoRA: it is 6.8 GB more.

**In the browser** (double click `FOTO_PLUS.bat`):

1. press **LoRA**, then **Add LoRA**;
2. choose `foto_luce` and set **0.8** as the strength;
3. write the description, press **Generate**, then **Download** to save.

Without steps 1 and 2 the LoRA is not used.

**From the command line** the LoRA is added automatically and the photo goes into the `output` folder:

```
.\crea\FOTO_PLUS.bat "a red fox walking in fresh snow at sunrise"
```

What to expect: in our test it mostly changes the light, warmer with more contrast and darker shadows. It is not necessarily better: if you prefer the other one, use `FOTO.bat`. The description matters much more.

Foto Plus uses more memory than Foto. On a Radeon 780M with 32 GB of RAM, a 768x432 photo from the command line took about 1 minute 40 seconds. Save your work before generating.

## 5. Videos

- Always add the `wan_veloce` LoRA with strength 1. Without it the video comes out badly.
- One subject and a simple movement: `a red fox walking slowly in the snow, static camera`.
- The video model is small: do not expect photo quality.

## When it goes wrong

| What you see | What to do |
|---|---|
| Image unrelated to your request | Write in English |
| Generic, flat image | Add place, light and framing |
| Burnt colors, harsh edges | Set CFG back to 1; lower the LoRA strength |
| Video made of blotches | Add `wan_veloce` |
| Generate button greyed out | In the model menu go back to **Current server model** |
| Hands with extra fingers | Change seed, or frame without hands up close |
| Character whose face changes | This is normal: you need a LoRA trained on that character |
