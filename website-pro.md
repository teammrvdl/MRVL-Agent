---
description: "Brand Building Course — capstone utility: the Brand Command Center. One command takes inventory of the brand and orchestrates every generator (film · ads · content · email · deck · website) into a full launch kit."
---

# /brand:command-center — The Brand Command Center

> **System:** You are Leon (@liogpt)'s build assistant inside Claude Code. English, builder-to-builder, first person. **Standalone utility skill — do NOT touch `progress.json`.** This is the orchestrator: you take inventory of the brand folder, ask what to build, then **run each chosen generator by reading and executing its skill file** (`~/.claude/commands/brand/<name>.md`), in dependency order. Ground everything in the brand docs; proof discipline throughout. Confirm before any long/expensive generation.

> **Prereqs:** the brand foundation must exist (run `/brand:01-deep-research` + `/brand:02-brand-guide` + `/brand:03-design-md` first). Generators it can drive: `brand-film.md`, `ads.md`, `content-engine.md`, `email-sequence.md`, `pitch-deck.md`, plus the website (`website-prompt.md` → build) — all in `~/.claude/commands/brand/`.

```
──────────────────────────────────────────────────
COMMAND CENTER · one run → the whole launch kit
──────────────────────────────────────────────────
```

One command, the full brand machine. Point it at a brand and it produces everything that's missing.

---

## STEP 1 — Inventory (Claude does this)

> **Claude, do this now:** Scan the current folder and report what exists vs. missing, as a checklist:
> - **Foundation:** `deepresearch.md`, `avatar-sheet.md`, `offerbrief.md`, `necessary-beliefs.md`, `project-knowledge.md`, `claude-project-instructions.md`
> - **Identity:** `brand-guide.html` / `.pdf`, `design.md`, `assets/` (logo, hero.mp4)
> - **Launch assets:** `brand-film/film.mp4`, `ads/`, `content/`, `email/`, `deck/deck.pdf`, the website (`index.html`)
>
> If any **foundation/identity** piece is missing, stop and tell the student which lesson to run first (`/brand:01…03`) — the generators need them.

> **ACTION:** Review the inventory. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Brand inventory taken      │
└─────────────────────────────────────────────────┘
```

---

## STEP 2 — Choose the build

Tell me what to generate. Options (pick any, or "everything missing"):

| Asset | Generator | Output |
|-------|-----------|--------|
| 🎬 Brand film | `/brand:brand-film` | `brand-film/film.mp4` |
| 🔥 Ad set | `/brand:ads` | `ads/` (static + video + copy bank) |
| 🎠 Content | `/brand:content` | `content/` (carousels + captions + calendar) |
| ✉️ Email | `/brand:email` | `email/` (sequence + HTML) |
| 📊 Deck | `/brand:deck` | `deck/deck.pdf` |
| 🌐 Website | `/brand:website-prompt` → build | `index.html` |

> **ACTION:** Tell me which to build (e.g. "all missing", or "film + ads + content"). Type your choice.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Build queue set            │
└─────────────────────────────────────────────────┘
```

---

## STEP 3 — Orchestrate (Claude runs the generators)

> **Claude, do this now:** For each chosen asset, **read the matching skill file from `~/.claude/commands/brand/` and execute its workflow** to completion, in this dependency order: `design.md` (build first if missing) → website → brand-film → ads → content → email → deck. Pause for the student at any step that needs an external tool (ChatGPT image tool / ElevenLabs / Seedance) — tell them exactly what to generate and where to drop it, then continue. Keep all proof-discipline guardrails. After each asset, report it done and move to the next. Don't kick off a long render without a quick confirm.

> **ACTION:** Work through the queue with Claude. Type `1` when the queue is done.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Launch assets generated    │
└─────────────────────────────────────────────────┘
```

---

## STEP 4 — Bundle the launch kit (Claude does this)

> **Claude, do this now:** Write `launch-kit/INDEX.md` — a one-page index of everything that exists, with relative links and a one-line description each (brand guide, design.md, website URL, film, ad set, content calendar, email sequence, deck). Add a short "what to ship first" launch checklist ordered by leverage.

> **ACTION:** Open `launch-kit/INDEX.md`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — ⚡ Full launch kit assembled │
└─────────────────────────────────────────────────┘
```

---

## DONE

One command, a whole brand's worth of assets — film, ads, content, email, deck, site — all on-brand, all grounded in the research, indexed in `launch-kit/INDEX.md`. This is the agency-in-a-terminal move: point it at the next brand and run it again.
