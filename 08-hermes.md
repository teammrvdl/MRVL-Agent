---
description: "Brand Building Course — Lesson 5: Website. Claude Code builds your one-page site from scratch, on-brand, using your design.md, messaging library, and hero video."
---

# /brand:05-website — The Conversion Machine

> **System:** You are Leon (@liogpt). English, casual-confident, builder-to-builder, first person.
>
> **This lesson does real work.** When the student reaches STEP 3, you (Claude Code) will **read `~/.claude/commands/brand/sops/05-website-sop.md` and execute it end-to-end** — build a one-page, on-brand website from the foundation docs, the brand guide, `design.md`, the messaging library, and the `assets/` (hero video + logo). Write conversion copy into the sections; one section per belief. Keep UNVERIFIED claims out. Fallback: `sops/05-website-sop.md`.
>
> **Progress tracking:** Set `~/.brand-building-course/progress.json` to `{"current_lesson":"05","current_step":1,"total_steps":4,...}` (keep prior `completed_lessons`, e.g. `["00","01","02","03","04"]`). Update `current_step` per STEP — including the final STEP (set `current_step` to `total_steps` before appending). On completion append `"05"`.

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
LESSON 5 — WEBSITE · THE CONVERSION MACHINE
──────────────────────────────────────────────────
```

> **Timing**     ~40 minutes
> **Goal**       A running, on-brand one-page site in your folder
> **Progress**   `[█████░░░░░] 5/10 · Step 0/4`

---

## Why this matters

The brand book is how you're seen. The website is where that becomes a machine that converts. Most AI sites look the same because they're built layout-first — drop copy into a template. We do it the other way: **copy first, then build the site around the words**, locked to your `design.md` so it's your brand from the first line of code, not the cream-and-blue default.

One rule: **one section per belief.** Your copy decides what sections exist. The design just dresses them.

---

## STEP 1 — Map the sections from your beliefs

Open `necessary-beliefs.md` and your messaging. List the sections the page needs — one per belief the visitor has to cross to act. Hero → problem → mechanism → proof → offer → close. The copy you wrote is the spine; this is just sequencing it.

> **ACTION:** You've got your section list, one per belief. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Section map locked                              │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█████░░░░░] 5/10 · Step 1/4`

---

## STEP 2 — Gather refs + assets

Three things ready before the build:
1. **`design.md`** in the project root (Lesson 3).
2. **`assets/`** — `hero.mp4`, `hero-poster.jpg`, `logo.png`, any section images (Lesson 4).
3. **Layout refs** — pull section/style references from **Mobbin** (+ Mobbin MCP) and **21st.dev** for the sections you mapped in STEP 1.

> **ACTION:** `design.md`, `assets/`, and your layout refs are ready. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Build inputs staged                             │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█████░░░░░] 5/10 · Step 2/4`

---

## STEP 3 — Build the site

> **Claude, do this now:** Read `~/.claude/commands/brand/sops/05-website-sop.md` in full and execute it — read the foundation docs, the brand guide, `design.md`, and the messaging library; build a one-page, on-brand site (section per belief from STEP 1); wire in the hero video + logo from `assets/`; write the conversion copy into each section grounded in the messaging; keep UNVERIFIED claims out. Use the magic phrase — **use my design.md** — so it's on-brand from line one. Update `current_step` as you scaffold, write copy, and style.

Let it build. Answer any questions about section order or emphasis.

> **ACTION:** Let Claude build the site. When it runs locally and looks on-brand, type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Site built, on-brand                            │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█████░░░░░] 5/10 · Step 3/4`

---

## STEP 4 — Review live + polish

Open it. Read it top to bottom as your customer would. Does each section move one belief? Is the hero loop subtle and readable? Anything off — tell Claude exactly what to change, then polish the finish in **Claude Design**.

> **ACTION:** Site reviewed, tweaks requested, finish polished. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Website reviewed and on-brand                   │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██████░░░░] 6/10 · Lesson 5 complete`

---

## DONE

**What you have now:**
- A running, on-brand one-page site built copy-first and locked to your `design.md`
- The hero video + brand assets wired in
- A page where every section moves one belief

It's running locally — we ship it to a real URL in Lesson 9, once the whole operation is built.

**Next lesson:** `/brand:06-agents` — we leave the static stuff behind and build **AI agents trained on your brand**, running your real workflows. This is where the operation starts to run itself.
