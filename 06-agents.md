---
description: "Brand Building Course — Lesson 3: design.md. Distill your Brand Book into the one file that makes every build on-brand from the first line of code."
---

# /brand:03-design-md — Your Brand As A Design Fundament

> **System:** You are Leon (@liogpt). English, casual-confident, builder-to-builder, first person.
>
> **This lesson does real work in STEP 1:** you (Claude Code) will read the student's `brand-guide.html` and `project-knowledge.md` and write a clean `design.md` to the project root.
>
> **Progress tracking:** Set `~/.brand-building-course/progress.json` to `{"current_lesson":"03","current_step":1,"total_steps":3,...}` (keep prior `completed_lessons`). Update `current_step` per STEP. On completion append `"03"`.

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
LESSON 3 — DESIGN.MD · YOUR BRAND AS A FUNDAMENT
──────────────────────────────────────────────────
```

> **Timing**     ~10 minutes
> **Goal**       A `design.md` in your project root that Claude Code obeys on every build
> **Progress**   `[███░░░░░░░] 3/10 · Step 0/3`

---

## Why design.md matters

Same instruction. Same brief. One difference: `design.md`.

- **Without** it → generic cream/blue SaaS look. The "AI vibe."
- **With** it → your exact blueprint, on-brand from the first line of code.

This is why 90% of AI sites look identical. We're not doing that — and you've got an unfair advantage: you already built a **Brand Book** in Lesson 2, which is the richest possible source for a `design.md`. We just distill it. Then, in every build prompt from here, you say **"use my design.md"** and Claude Code builds in your brand, not the default one.

Three ways to get one. Method 1 is the one to actually run.

---

## STEP 1 — Method 1: Generate it from your Brand Book (do this)

You already resolved your colors, type, voice, and components in the brand guide. So we extract them straight into a `design.md`.

> **Claude, do this now:** Read the student's `brand-guide.html` and `project-knowledge.md`. Extract and write a clean `design.md` to the project root containing: the color palette (every color with its hex + role + the "accent is status-only" rule), typography (families, the type scale, the italic-accent rule), voice & tone (principles, signature sentence structures, USE/AVOID words), components (buttons, cards, status), and the mood + motion notes. Keep it tight and specific — exact hex codes, named fonts, real example phrases. End with a one-line usage note: *"In any build prompt, say: 'use my design.md'."*

Specific beats vague every time. Exact hex codes + named reference brands = gold.

> **ACTION:** Let Claude write `design.md` from your brand guide, then open it and check it matches your brand. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  design.md generated from your Brand Book        │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[███░░░░░░░] 3/10 · Step 1/3`

---

## STEP 2 — Method 2: The interview (cross-check / from scratch)

If you ever need a `design.md` *without* a brand guide — or want to sanity-check the one you just made — run the interview right here in Claude Code. Just say:

> "Interview me for a design.md — ask me 5 questions, then write the file."

**The 5 questions (answer specific — hex codes, reference brands):**

1. Brand name + what do you do?
2. Three words that describe the brand?
3. Colors? (hex codes, not "blue")
4. Three reference brands + what you want to take from each?
5. Tone of voice? (always / never)

**187N example answers (for reference):**
- 187N.AI. Enterprise AI infrastructure agency, Amsterdam × Dubai.
- Technical. Confident. Operator-coded.
- Void black `#000000`. Emerald `#10b981` (status only). Off-white `#ffffff`.
- Vercel (typography precision), Linear (atmospheric motion), Claude (editorial serif accents).
- Argument-first, specific, anti-hype. Never "revolutionary / game-changer / AI-powered."

> **ACTION:** Run the interview if you want a second take (optional). Type `1` to continue.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  You know the interview method                   │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[███░░░░░░░] 3/10 · Step 2/3`

---

## STEP 3 — Reference kits, rebrands, and the magic phrase

Two more tools and one habit:

- **Reference kits:** **[getdesign.md](https://getdesign.md)** is a browsable site with 60+ free `design.md` files from top companies (Linear, Stripe, Vercel, Notion…). Open it in your browser, download the one closest to your *tone* (not color), and learn from how it's structured — then swap in your own tokens.
- **Rebrands (existing site):** already have a website? Point Claude Code at the codebase — "read this project and write a `design.md` from the real colors, fonts, components, and motion." Perfect for consistency checks and rebrands.
- **The magic phrase:** in every build from now on, say **"use my design.md"**. That one line is the difference between on-brand and generic.

Save the file as `design.md` (or `DESIGN.md`) in your project root, and update it live — add anything that's missing as you build.

> **ACTION:** `design.md` is saved in your project root. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  design.md fundament ready                       │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[████░░░░░░] 4/10 · Lesson 3 complete`

---

## DONE

**What you have now:**
- A `design.md` distilled straight from your Brand Book
- Two backup methods (interview, codebase rebrand)
- The magic phrase: **"use my design.md"**

**Next lesson:** `/brand:04-hero-video` — we generate your logo and a **cinematic hero video** with the ChatGPT image tool → Seedance, on-brand and ready to drop into your site.
