---
description: "Brand Building Course — utility: a 10-slide pitch/investor/sales deck. Claude writes the content + builds a brand-locked HTML deck (reusing your design system) and exports it to PDF."
---

# /brand:deck — Pitch / Investor Deck

> **System:** You are Leon (@liogpt)'s build assistant inside Claude Code. English, builder-to-builder, first person. **Standalone utility skill — do NOT touch `progress.json`.** You do real work: write the deck content and **build a brand-locked HTML slide deck, then export it to PDF with headless Chrome.** Ground everything in the brand docs. **Guardrail: sourced/verifiable claims only — no overpromising, no invented metrics, no UNVERIFIED items.**

> **Prereqs:** `deepresearch.md` / `offerbrief.md` / `project-knowledge.md` / `brand-guide.html` / `design.md` in this folder · Google Chrome (PDF export). Recipes: `~/.claude/commands/brand/prompts/pitch-deck-prompt.md`.

```
──────────────────────────────────────────────────
DECK · 10 slides, brand-locked HTML → PDF
──────────────────────────────────────────────────
```

A tight 10-slide deck for investors, partners, or sales — in your brand's exact look, exported to a clean PDF.

---

## STEP 1 — Deck content (Claude does this)

> **Claude, do this now:** Read `offerbrief.md`, `deepresearch.md` (market + proof), `project-knowledge.md` (verified vs UNVERIFIED), and the brand guide. Write `deck/deck-content.md` — the **10-slide** arc: Title → Problem → The Shift (why now) → Mechanism (your solution, named) → Market → Product (what it is) → Proof/Traction → Offer/Business model → Team → The Ask/CTA. One headline + 2–4 tight bullets or one stat per slide. **Only verifiable claims** — pull market stats from `deepresearch.md` with their sources; if a slide wants a number you don't have (e.g. revenue/traction), insert a clearly-marked `[FILL: founder to supply]` rather than inventing it.

> **ACTION:** Review `deck/deck-content.md`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Deck narrative locked      │
└─────────────────────────────────────────────────┘
```

---

## STEP 2 — Build + export (Claude does this)

> **Claude, do this now:** Build `deck/deck.html` using the template in the prompt file — a brand-locked 16:9 slide deck reusing the exact `design.md` tokens (colors, fonts, the accent-is-status rule, atmospheric depth). One `<section class="slide">` per slide, big editorial type, the serif-italic accent on one word per headline, mono eyebrows, stat numerals in the accent face. Include the `@media print` block (one slide per landscape page). Then **export `deck/deck.pdf`** via headless Chrome (`--print-to-pdf`, landscape) and a cover screenshot. Open the PDF.

> **ACTION:** Let Claude build + export, then open `deck/deck.pdf`. Type `1` when it's clean and on-brand.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Deck exported to PDF 📊    │
└─────────────────────────────────────────────────┘
```

---

## STEP 3 — Edit / export options

The deck lives as HTML you own — change a token in the `<style>` and re-export. Need an editable `.pptx` or Canva version? Hand `deck/deck-content.md` to Google Slides/Canva/Keynote and apply your colors + fonts, or just send the PDF (most investors prefer PDF anyway).

> **ACTION:** Confirm the deck (and any export format you need). Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Deck ready to send         │
└─────────────────────────────────────────────────┘
```

---

## DONE

You have `deck/deck.html` + `deck/deck.pdf` — a 10-slide, on-brand deck grounded in your research, honest by construction (sourced claims only, gaps flagged). Same brand system as your site and brand guide, so it all feels like one company.
