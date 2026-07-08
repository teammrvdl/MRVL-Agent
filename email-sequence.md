---
description: "Brand Building Course — utility: an Ad Creatives Factory. Mine winning angles from your research, then produce static ads (ChatGPT image tool) + video ads (Seedance + ElevenLabs VO) + a Meta-ready copy bank."
---

# /brand:ads — Ad Creatives Factory

> **System:** You are Leon (@liogpt)'s build assistant inside Claude Code. English, builder-to-builder, first person. **Standalone utility skill — do NOT touch `progress.json`.** You do real work: mine angles, write all ad copy, write the image prompts, and assemble the video ads with ffmpeg. The student generates images (ChatGPT image tool), motion (Seedance), and voice (ElevenLabs). Ground every angle/claim in the brand docs; **sourced claims only — never UNVERIFIED, no fake urgency, no unverifiable stats.**

> **Prereqs:** `deepresearch.md` / `avatar-sheet.md` / `necessary-beliefs.md` / `brand-guide.html` / `design.md` in this folder · ChatGPT image tool · Seedance (Higgsfield) · ElevenLabs · `ffmpeg`. Recipes: `~/.claude/commands/brand/prompts/ad-creatives-prompt.md`.

```
──────────────────────────────────────────────────
ADS · angles → static + video creatives → copy bank
──────────────────────────────────────────────────
```

**Ad specs (bake into everything):** 9:16 (1080×1920) primary, 1:1 (1080×1080) for feed · **hook in the first 1.5–2s** · **CTA in the last 3s** · captions **always burned-in** (autoplay is muted) · **3 hooks per body** for testing · segment/persona-specific beats generic.

---

## STEP 1 — Angles & copy (Claude does this)

> **Claude, do this now:** Read `avatar-sheet.md` (pains, fears, failed solutions, objections), `necessary-beliefs.md`, and the brand guide's Voice-of-the-Customer + messaging library. Produce **5–8 ad concepts** and write them to `ads/ad-concepts.md` + a Meta-ready `ads/copy-bank.md`. Each concept = `{ angle (the psychological wedge), 3 hooks (first-1.5s lines, distinct), primary_text, headline (≤40 chars), description, CTA }`. Use the customer's verbatim language for hooks/pain; the brand's language for the solution. Map each concept to one necessary belief. Pull from the proven angle types in the prompt file. **Sourced claims only.**

> **ACTION:** Review `ads/ad-concepts.md`. Cut/sharpen any angle. Type `1` when the angles are locked.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Ad angles + copy bank     │
└─────────────────────────────────────────────────┘
```

---

## STEP 2 — Static ads (ChatGPT image tool)

For each concept, Claude writes a ready static-ad image prompt (in `ads/static-prompts.md`) using the template in the prompt file — on-brand (`design.md` palette + mood), with space for the hook + CTA, and guidance on the copy overlay. Generate each in the **ChatGPT image tool**, save to `ads/static/concept-N-[1x1|9x16].png`. (Generate text-free backgrounds and let Claude burn the copy with ffmpeg/HTML if you want pixel-perfect on-brand type — see the prompt file.)

> **ACTION:** Generate the static ad images into `ads/static/`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Static creatives ready    │
└─────────────────────────────────────────────────┘
```

---

## STEP 3 — Video ads (ChatGPT image → Seedance + ElevenLabs)

For your top 2–3 concepts, build short video ads (15s, 9:16):
1. **Hook still** → ChatGPT image tool (on-brand, from the concept's visual).
2. **Motion** → Seedance image-to-video (subtle, Enhance Prompt OFF), 2–4 short beats.
3. **Voice** → ElevenLabs VO of the concept's script (hook → problem → mechanism → CTA), cleaned text. (Or go VO-less + text-only for silent feeds.)
4. **Assemble** → Claude runs the ffmpeg video-ad recipe: concat beats, lay VO, **burn captions**, hook text in first 1.5s, **CTA end-card** (logo + offer), logo corner. Output **3 hook variants** per body → `ads/video/`.

> **Claude, do this now (after assets exist):** Run the video-ad ffmpeg recipe from the prompt file for each concept × 3 hooks. 9:16 1080×1920, captions burned-in, hook ≤1.5s, CTA last 3s. Name `ads/video/CONCEPT-{n}_{angle}_HOOK-{A|B|C}.mp4`. Log to `ads/assembly.log`.

> **ACTION:** Generate hook stills + Seedance clips + VO, let Claude assemble the video ads. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Video ads cut (3 hooks ea) │
└─────────────────────────────────────────────────┘
```

---

## STEP 4 — Package & ship

Claude organizes `ads/` (`static/`, `video/`, `copy-bank.md`, `ad-concepts.md`) with consistent naming, and writes a one-page `ads/launch-sheet.md` pairing each creative with its primary text + headline + CTA + target belief — ready to upload. **Optional:** if the Meta Ads MCP is connected, Claude can draft the campaign/ad-set structure (don't publish without your OK).

> **ACTION:** Confirm the `ads/` package looks right. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Ad set ready to launch 🔥 │
└─────────────────────────────────────────────────┘
```

---

## DONE

You have a full ad set — static + video, 3 hooks each, a Meta-ready copy bank, and a launch sheet — all in your brand voice and grounded in real customer language. Test the hooks, scale the winners, re-cut new hooks on the same bodies.
