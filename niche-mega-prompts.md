# Hero Video Prompts (ChatGPT image tool → Seedance)

Make a cinematic hero loop in two moves: generate an on-brand **still** in the ChatGPT image tool, then **animate** it in Seedance. Feed both your real colors + mood from `design.md`. Replace the `[BRACKETS]`.

---

## 1. Hero still — ChatGPT image tool

```
A cinematic, atmospheric hero image for [BRAND] — [what the brand does in a few words].
Mood: [3 MOOD WORDS from design.md, e.g. premium, quiet, confident].
Color palette: dominant [CANVAS_HEX], with [ACCENT_HEX] used sparingly as a glow/highlight. [light or dark] scene.
Composition: 16:9, cinematic depth and lighting, lots of clean negative space on [left/center] where headline text will go later. Subtle texture/grain, soft volumetric light.
Subject: [the scene — e.g. "a sleek dark control-room desk with ambient teal light bars", "an abstract liquid-glass surface", "a minimal product on a seamless backdrop"].
No text, no logos, no watermarks, no people's faces unless asked. Photoreal / premium 3D render.
```

Generate 4–6, pick the strongest, and save it as `hero-still.png`.

## 2. Motion — Seedance (image → video)

Upload `hero-still.png` and prompt an image-to-video generation:

```
Animate this image into a 6-second seamless looping hero background.
Motion: subtle and cinematic only — a slow push-in (gentle zoom), soft ambient drift, faint light movement. Keep it calm; text will sit on top and must stay readable.
Keep the exact colors and composition of the source image. No new objects, no camera shake, no fast motion.
Loop: start and end frames should match for a clean loop. 16:9, high quality.
```

Download as `hero.mp4`.

## Tips
- **Still first, always.** A strong still makes a strong video; fix the still before you animate.
- **Subtle wins.** Hero video is a backdrop, not the show — if motion competes with the headline, dial it down.
- Get a poster frame for fast loading: `ffmpeg -i hero.mp4 -vframes 1 hero-poster.jpg` (Claude Code can run this).
- Drop `hero.mp4` + `hero-poster.jpg` into your `assets/` folder so the website build (Lesson 5) can use them.
