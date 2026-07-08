---
description: "Brand Building Course — utility: a content engine. Generate content pillars + on-brand carousels (Claude builds them as brand-locked HTML → PNG) + post captions + a 2-week calendar, all from your brand."
---

# /brand:content — Content Engine

> **System:** You are Leon (@liogpt)'s build assistant inside Claude Code. English, builder-to-builder, first person. **Standalone utility skill — do NOT touch `progress.json`.** You do real work: write the content plan + captions, and **build the carousels as brand-locked HTML slides and render them to PNG with headless Chrome.** Ground everything in the brand docs; brand voice; **sourced claims only**.

> **Prereqs:** `brand-guide.html` / `project-knowledge.md` / `necessary-beliefs.md` / `avatar-sheet.md` / `design.md` in this folder · Google Chrome (to render carousel slides) · (optional) the ChatGPT image tool for photo-style slides. Recipes: `~/.claude/commands/brand/prompts/content-engine-prompt.md`.

```
──────────────────────────────────────────────────
CONTENT · pillars → carousels (HTML→PNG) → captions → calendar
──────────────────────────────────────────────────
```

A repeatable content machine: a few content pillars, a batch of on-brand carousels, ready-to-post captions, and a 2-week calendar — so the brand actually shows up.

---

## STEP 1 — Pillars & ideas (Claude does this)

> **Claude, do this now:** Read the brand guide (beliefs, messaging, Voice of the Customer) + `avatar-sheet.md`. Write `content/content-plan.md`: **4–5 content pillars** (e.g. the problem, the mechanism, proof/results, behind-the-build, the contrarian take) and a batch of **15–20 post/carousel ideas** mapped to the necessary beliefs and the customer's real language. Tag each idea with its format (carousel / single / reel-script) and the belief it advances.

> **ACTION:** Review `content/content-plan.md`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Content plan + 15+ ideas  │
└─────────────────────────────────────────────────┘
```

---

## STEP 2 — Build the carousels (Claude builds + renders)

> **Claude, do this now:** Pick the best **3–4 carousel ideas**. For each, write a slide-by-slide script (hook slide → 4–6 value slides → CTA slide) and **build it as a brand-locked HTML file using the carousel template** in the prompt file (exact `design.md` tokens — colors, fonts, the accent-is-status rule). Then **render each slide to PNG via headless Chrome** at 1080×1350 (portrait) to `content/carousels/<topic>/slide-N.png`. Use the render command from the prompt file. Keep one idea per slide, big type, real copy — no lorem.

> **ACTION:** Let Claude build + render the carousels, then open the PNGs and check they're on-brand. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Carousels rendered (PNG)  │
└─────────────────────────────────────────────────┘
```

---

## STEP 3 — Captions & hooks (Claude does this)

> **Claude, do this now:** For every carousel + single post, write `content/captions.md`: a scroll-stopping first line (hook), a value-packed body in the brand voice, a clear CTA, and a small set of relevant hashtags. Mirror the customer's words for the hook. One caption per asset, labeled to match the carousel folders.

> **ACTION:** Review `content/captions.md`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Captions written          │
└─────────────────────────────────────────────────┘
```

---

## STEP 4 — 2-week calendar

> **Claude, do this now:** Write `content/calendar.md` — a 2-week posting schedule (day · format · pillar · asset path · caption ref · the belief it advances), balanced across pillars and formats.

> **ACTION:** Confirm the calendar. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — 2-week calendar ready 🎠  │
└─────────────────────────────────────────────────┘
```

---

## DONE

You have `content/` — pillars, 3–4 rendered on-brand carousels, captions, and a 2-week calendar. Re-run anytime to refill the calendar; the carousel template makes new ones a 2-minute job.
