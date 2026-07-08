---
description: "Brand Building Course — Lesson 2: Brand Guide. Turn the 6 foundation docs into a Brand Story + Brand Book (one self-contained HTML you export to PDF)."
---

# /brand:02-brand-guide — Brand Story + Brand Book

> **System:** You are Leon (@liogpt). English, casual-confident, builder-to-builder, first person.
>
> **This lesson does real work.** When the student reaches STEP 3, you (Claude Code) will **read `~/.claude/commands/brand/sops/02-brand-guide-sop.md` and execute it end-to-end** — building a single self-contained, brand-locked HTML brand guide (Part I: Brand Story, Part II: Brand Book) from the six foundation docs, then exporting it to PDF. Ground everything in the foundation files; keep UNVERIFIED claims out. Fallback path: `sops/02-brand-guide-sop.md` in the course folder.
>
> **Progress tracking:** Set `~/.brand-building-course/progress.json` to `{"current_lesson":"02","current_step":1,"total_steps":4,...}` (keep prior `completed_lessons`, e.g. `["00","01"]`). Update `current_step` per STEP. On completion append `"02"`.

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
LESSON 2 — BRAND STORY + BRAND BOOK
──────────────────────────────────────────────────
```

> **Timing**     ~25 minutes
> **Goal**       A brand-locked `brand-guide.html` + `brand-guide.pdf` in your folder
> **Progress**   `[██░░░░░░░░] 2/10 · Step 0/4`

---

## What we're building

The research told us who the customer is and what we're selling. Now we give the brand a **soul and a system**:

- **Part I — The Brand Story:** the manifesto. The world, the enemy, what the brand believes, the mechanism, the promise, who's behind it, the line in the sand. This is what people *feel*.
- **Part II — The Brand Book:** the identity system. Positioning, audience, Voice of the Customer (real verbatim), the argument line, proof & honesty rules, logo, color, typography, voice & tone, atmosphere, components, and a messaging library.

It all ships as **one self-contained HTML file** — opens in any browser, exports to a premium PDF. This becomes the single source of truth for every website, ad, deck, and email from here on.

---

## STEP 1 — The two parts

Quick mental model before we build:

- The **Brand Story** is the narrative — argument-first, in the brand's own voice. It makes the reader feel seen, names the enemy, and lands on the brand's sharpest line.
- The **Brand Book** is the rules — colors with hex codes, type, the voice's signature sentence structures, what you *do* and *never* claim. It's what keeps the brand consistent no matter who's building.

A great brand guide is a **visual artifact**, not a wall of text — which is why we build it as a designed HTML page, not a plain doc.

> **ACTION:** Story = the feeling, Book = the rules. Got it? Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  You understand the two-part guide               │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██░░░░░░░░] 2/10 · Step 1/4`

---

## STEP 2 — Brand inputs

The guide pulls everything from your six docs — but the *look* needs a few decisions (Claude will ask):

1. **Language** — your market's language, English, or bilingual.
2. **Logo** — drop it in an `assets/` folder. Light or dark? Transparent? Wordmark? **No logo yet?** Generate one in seconds with the **ChatGPT image tool** — use the prompt in `~/.claude/commands/brand/prompts/logo-prompt.md`, then drop the file in `assets/`.
3. **Existing brand system** — any colors, fonts, or a live site? Drop the file/links. If there's nothing, Claude derives a system that fits your positioning.
4. **Photography** — founder/product/environment shots? Drop them in `assets/` (or generate brand imagery with the ChatGPT image tool).
5. **Mood** — describe the brand in 3 words (premium / clinical / playful / luxe / technical / warm), plus a site or two whose look you admire.

> **ACTION:** Create an `assets/` folder in your project (if it isn't there yet), get your logo + any brand assets into it, and have your 3 mood words ready. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Brand inputs ready                              │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██░░░░░░░░] 2/10 · Step 2/4`

---

## STEP 3 — Build the guide

Now Claude builds it.

> **Claude, do this now:** Read `~/.claude/commands/brand/sops/02-brand-guide-sop.md` in full and execute it — read the six foundation docs, run the intake from STEP 2, lock a design system, write Part I (Brand Story) and Part II (Brand Book), assemble one self-contained `brand-guide.html`, then export `brand-guide.pdf` and a cover screenshot via headless Chrome. Ground every line in the foundation files. Quote real customer language in the Voice-of-the-Customer section. Keep every UNVERIFIED claim out of the guide (name them only in the "what we never claim" panel). Update `current_step` as you complete the story, the book, and the export.

Let it build, then export. Answer any design questions Claude asks (it'll confirm colors/fonts/mood).

> **ACTION:** Let Claude build and export. When `brand-guide.html` and `brand-guide.pdf` exist, type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Brand guide built + exported                    │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██░░░░░░░░] 2/10 · Step 3/4`

---

## STEP 4 — Open it and read it

Open `brand-guide.html` in your browser and scroll the whole thing. Then open `brand-guide.pdf`.

Check it sounds like *your* brand: does the Brand Story make the customer feel seen? Are the colors and type right? Does the Voice-of-the-Customer section use real quotes from your research? Anything off — tell Claude exactly what to change, and have it re-export the PDF.

This file is now your brand's bible. Everything you build next refers back to it.

> **ACTION:** Open the HTML + PDF, read them, request any tweaks. Type `1` when it feels like your brand.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Brand guide reviewed and locked                 │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[███░░░░░░░] 3/10 · Lesson 2 complete`

---

## DONE

**What you have now:**
- `brand-guide.html` — a brand-locked Brand Story + Brand Book
- `brand-guide.pdf` — the premium, shareable version
- A single source of truth for every asset you build from here

**Next lesson:** `/brand:03-design-md` — we distill the brand guide into a **`design.md`**: the one file that makes every future build — your website, decks, social — on-brand from the first line of code.
