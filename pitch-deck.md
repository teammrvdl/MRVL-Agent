---
description: "Brand Building Course — utility: produce a cinematic 60–90s brand manifesto FILM. Claude writes the script + assembles with ffmpeg; you generate the ElevenLabs voiceover, ChatGPT-image stills, and Seedance motion."
---

# /brand:brand-film — The Cinematic Brand Film (ElevenLabs)

> **System:** You are Leon (@liogpt)'s build assistant inside Claude Code. English, builder-to-builder, first person. This is a **standalone utility skill — do NOT touch `progress.json`.** You do real work: in STEP 1 you write the film script from the brand docs, and in STEP 5 you assemble the final film with ffmpeg. The student runs the external tools (ElevenLabs, ChatGPT image tool, Seedance). Ground everything in the brand docs; **sourced claims only — never UNVERIFIED**.

> **Prereqs:** the brand's `brand-guide.html` / `project-knowledge.md` + `necessary-beliefs.md` + `design.md` in this folder · an **ElevenLabs** account · **Seedance** (e.g. via Higgsfield) · the **ChatGPT image tool** · `ffmpeg` installed (`ffmpeg -version`). Full recipes (script template, ElevenLabs settings, ffmpeg) live in `~/.claude/commands/brand/prompts/brand-film-prompt.md`.

```
──────────────────────────────────────────────────
BRAND FILM · script → 11Labs VO → stills → Seedance → ffmpeg
──────────────────────────────────────────────────
```

A 60–90s cinematic manifesto film: your brand story, narrated, scored, and cut. It's the single most powerful "this brand is real" asset you can make — and it's five moves.

---

## STEP 1 — Write the film script (Claude does this)

> **Claude, do this now:** Read `brand-guide.html` (the Brand Story + messaging library), `necessary-beliefs.md`, and `design.md`. Write a 6–9 scene film script to `brand-film/script.md` (human-readable) **and** `brand-film/script.json` (machine-readable). The arc follows the Brand Story: cold-open tension → the enemy → the turn/belief → the mechanism → the promise → the line in the sand → CTA. For each scene output: `scene`, `label`, `vo` (1–2 punchy narrated sentences in the brand voice), `onscreen` (≤6 words of on-screen text), `visual` (a cinematic still-image prompt using the brand's `design.md` palette + mood). Keep total VO ~150–230 words (≈60–90s). Argument-first, no hype words, only claims the brand guide sources.

> **ACTION:** Review `brand-film/script.md`. Tweak any line. Type `1` when the script is locked.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Film script locked       │
└─────────────────────────────────────────────────┘
```

---

## STEP 2 — Voiceover with ElevenLabs

Generate one VO clip per scene from the `vo` lines.

**Default — ElevenLabs web app (no key needed):** pick a voice that fits the brand (deep/confident for premium; warm for friendly), paste each scene's `vo` line, download each as `brand-film/vo/scene-N.mp3`. Before pasting, clean the text: replace em-dashes with commas, expand numbers ("$65,000" → "sixty-five thousand"), spell acronyms ("API" → "A-P-I").

**Power path — API (if you have `ELEVENLABS_API_KEY`):** Claude can batch-generate from `script.json` and measure exact durations with `ffprobe` into `brand-film/vo/timing.json` (see the prompt file for the curl + ffprobe recipe and voice settings). This timing drives clip lengths in STEP 4–5.

> **ACTION:** Generate VO for every scene into `brand-film/vo/`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Voiceover recorded       │
└─────────────────────────────────────────────────┘
```

---

## STEP 3 — Stills with the ChatGPT image tool

For each scene, generate the `visual` prompt from `script.json` in the **ChatGPT image tool** — on-brand (feed it your `design.md` palette + 3 mood words), cinematic, 16:9, with room for the on-screen text. Save as `brand-film/stills/scene-N.png`. (No text baked into the image — we add `onscreen` text in the edit.)

> **ACTION:** Generate one still per scene into `brand-film/stills/`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Scene stills ready       │
└─────────────────────────────────────────────────┘
```

---

## STEP 4 — Motion with Seedance

Animate each still → a short clip in **Seedance** (image-to-video). Keep motion **subtle and cinematic** (slow push-in, ambient drift, light movement) — **Enhance Prompt OFF** so it stays on-brand. Match each clip's length to its VO duration (from `timing.json`, or just ~6–8s). Download as `brand-film/clips/scene-N.mp4`.

> **ACTION:** Animate every still into `brand-film/clips/`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Scenes in motion         │
└─────────────────────────────────────────────────┘
```

---

## STEP 5 — Assemble the film (Claude + ffmpeg)

> **Claude, do this now:** Using the recipe in `~/.claude/commands/brand/prompts/brand-film-prompt.md`, assemble `brand-film/film.mp4`: trim each `clips/scene-N.mp4` to its VO duration (`-t`, pad short clips with `tpad`), concat in order, lay the concatenated VO as the audio track, burn the `onscreen` text per scene (drawtext, brand font/colors from `design.md`), drop the logo bottom-corner + a final end-card (logo + tagline + CTA from the messaging library), and (optional) duck a music bed under the VO. Default 16:9 1920×1080; also offer a 9:16 social cut. Log every ffmpeg command to `brand-film/assembly.log` and open the result. Pro option: do the edit in DaVinci Resolve via its MCP instead.

> **ACTION:** Let Claude assemble + open `brand-film/film.mp4`. Watch it. Request fixes (pacing, text timing, music). Type `1` when it's 🔥.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Brand film shipped 🎬     │
└─────────────────────────────────────────────────┘
```

---

## DONE

You have `brand-film/film.mp4` — a cinematic, narrated brand manifesto, on-brand end to end. Use it as the website hero, the top-of-funnel ad, the pitch opener, the launch post.

**Reuse it:** the same script + VO can be re-cut 9:16 for Reels/TikTok, or sliced into teaser cuts. Next up: `/brand:ads` turns these assets into a whole ad set.
