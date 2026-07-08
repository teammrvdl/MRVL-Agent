---
description: "Brand Building Course — Lesson 4: Hero Video. Generate an on-brand still with the ChatGPT image tool, animate it into a cinematic hero loop with Seedance, plus your logo + brand images."
---

# /brand:04-hero-video — Cinematic Hero (ChatGPT image tool → Seedance)

> **System:** You are Leon (@liogpt). English, casual-confident, builder-to-builder, first person. This lesson is hands-on with two external tools — the **ChatGPT image tool** (stills) and **Seedance** (image → video). You're the guide; the student generates and drops the files into `assets/`.
>
> **Progress tracking:** Set `~/.brand-building-course/progress.json` to `{"current_lesson":"04","current_step":1,"total_steps":4,...}` (keep prior `completed_lessons`). Update `current_step` per STEP. On completion append `"04"`.

```
██╗     ██╗ ██████╗ 
██║     ██║██╔═══██╗
██║     ██║██║   ██║
██║     ██║██║   ██║
███████╗██║╚██████╔╝
╚══════╝╚═╝ ╚═════╝ 
  T H E   A I   O P E R A T O R
                Brand Building Course
──────────────────────────────────────────────────
LESSON 4 — CINEMATIC HERO · IMAGE → VIDEO
──────────────────────────────────────────────────
```

> **Timing**     ~12 minutes
> **Goal**       An on-brand hero video (+ logo + brand images) sitting in your `assets/` folder
> **Progress**   `[████░░░░░░] 4/10 · Step 0/4`

---

## Why a hero video

A cinematic hero loop is the single fastest way to make a site feel premium instead of "template." And you don't need a videographer — two moves do it:

1. **ChatGPT image tool** → generate a still, perfectly on-brand (your `design.md` colors + mood).
2. **Seedance** → animate that still into a short, looping hero video.

Image first, then video. Always. A great still makes a great video; a weak still makes a weak one.

> Keep `design.md` open — every prompt below pulls your real colors and mood from it.

---

## STEP 1 — Generate the hero still (ChatGPT image tool)

Open the **ChatGPT image tool**. Generate a cinematic, on-brand hero still. Use the template in `~/.claude/commands/brand/prompts/hero-video-prompt.md` (the "Hero still" block) — it bakes in your palette, mood, and a 16:9 cinematic frame.

Rules that matter:
- Feed it your **exact colors** (hex) and **3 mood words** from `design.md`.
- Cinematic, atmospheric, lots of negative space where headline text will sit later.
- Generate 4–6, pick the strongest one. No text in the image (the site adds copy on top).

> **ACTION:** Generate your hero still in the ChatGPT image tool and pick the best one. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  On-brand hero still in hand                     │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[████░░░░░░] 4/10 · Step 1/4`

---

## STEP 2 — Animate it with Seedance

Open **Seedance** (e.g. via Higgsfield). Upload your still and prompt an **image-to-video** generation. Use the "Seedance motion" block in `prompts/hero-video-prompt.md`.

What makes a hero loop work:
- **Subtle motion only** — a slow push-in, ambient drift, gentle light movement. Never frantic. The text has to stay readable on top.
- **5–8 seconds**, and ask for a **seamless loop** (start ≈ end).
- Keep the palette locked to the still — don't let it drift off-brand.

Download the result as `hero.mp4`.

> **ACTION:** Animate the still in Seedance, download `hero.mp4`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Cinematic hero video rendered                   │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[████░░░░░░] 4/10 · Step 2/4`

---

## STEP 3 — Logo + brand images (ChatGPT image tool)

While you're in the ChatGPT image tool, round out your visual set:

- **Logo** — if you don't have one yet, generate a mark + wordmark with the prompts in `~/.claude/commands/brand/prompts/logo-prompt.md` (on-brand colors baked in).
- **Section images** — any product shots, abstract textures, or supporting visuals your site needs. Same rule: feed it your palette + mood so everything matches.

Generate, pick, and keep the winners.

> **ACTION:** Generate your logo (if needed) + any section images. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Logo + brand images ready                       │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[████░░░░░░] 4/10 · Step 3/4`

---

## STEP 4 — Drop everything into `assets/`

Put your visual assets in your brand folder so the website build (next lesson) can use them:

```
assets/
  hero.mp4        ← Seedance hero loop
  hero-poster.jpg ← a still frame (fallback before the video loads)
  logo.png        ← your mark (transparent)
  ...             ← any section images
```

No ffmpeg, no extra tools: your **poster frame is just the still you generated in STEP 1** — save it as `assets/hero-poster.jpg`. That's the fallback the browser shows while the video loads. (If you'd rather, export any frame straight out of Seedance.)

> **ACTION:** Your `assets/` folder has `hero.mp4`, a poster, and your logo. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Visual assets staged for the build              │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█████░░░░░] 5/10 · Lesson 4 complete`

---

## DONE

**What you have now:**
- A cinematic, on-brand `hero.mp4` (ChatGPT image tool → Seedance)
- Your logo + supporting brand images
- All of it staged in `assets/`, ready to build on

**Next lesson:** `/brand:05-website` — Claude Code builds your one-page website from scratch, on-brand, using your `design.md`, your messaging library, and this hero video.
