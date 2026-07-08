---
description: "Brand Building Course — utility: a welcome/launch email sequence. Claude writes a 5–7 email flow mapped to your necessary beliefs (brand voice) + optional brand-locked HTML email templates."
---

# /brand:email — Welcome / Launch Email Sequence

> **System:** You are Leon (@liogpt)'s build assistant inside Claude Code. English, builder-to-builder, first person. **Standalone utility skill — do NOT touch `progress.json`.** You do real work: write the full sequence, and optionally build + render brand-locked HTML email templates. Ground everything in the brand docs; brand voice; **sourced claims only — no fake urgency, no unverifiable stats.**

> **Prereqs:** `brand-guide.html` / `project-knowledge.md` / `necessary-beliefs.md` / `offerbrief.md` / `design.md` in this folder · (optional) Google Chrome to preview HTML emails. Recipes: `~/.claude/commands/brand/prompts/email-sequence-prompt.md`.

```
──────────────────────────────────────────────────
EMAIL · belief-mapped welcome/launch sequence
──────────────────────────────────────────────────
```

A 5–7 email sequence that walks a new subscriber across your necessary beliefs — from "who are you" to "I'm buying" — in your brand voice.

---

## STEP 1 — Sequence plan (Claude does this)

> **Claude, do this now:** Read `necessary-beliefs.md`, `offerbrief.md`, and the brand guide (Voice of the Customer + messaging). Write `email/sequence-plan.md`: a **5–7 email** arc, each email mapped to ONE necessary belief, with its goal, the belief it installs, and a send-timing suggestion (e.g. Day 0, 1, 2, 4, 6). Typical arc: Welcome/identity → Problem (their words) → Mechanism → Proof → Offer → Objection-killer → Earned-urgency close.

> **ACTION:** Review `email/sequence-plan.md`. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Sequence mapped to beliefs│
└─────────────────────────────────────────────────┘
```

---

## STEP 2 — Write the emails (Claude does this)

> **Claude, do this now:** Write `email/emails.md` — for each email: **subject** (+ 1 A/B variant), **preview text**, and **body** in the brand voice (one belief, one clear CTA, short paragraphs, customer-verbatim language for the pain). Argument-first, no hype, sourced claims only. End each with the single CTA for that stage.

> **ACTION:** Read `email/emails.md`. Tweak voice/subjects. Type `1` when it sounds like the brand.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — 5–7 emails written        │
└─────────────────────────────────────────────────┘
```

---

## STEP 3 — (Optional) Brand-locked HTML templates

> **Claude, do this now (if the student wants designed emails):** Build an email-safe, brand-locked HTML template using the template in the prompt file (600px max width, table layout + inline styles, `design.md` colors/fonts, logo header, button CTA), one per email → `email/html/email-N.html`. Render a preview PNG of each via headless Chrome so the student can eyeball it.

> **ACTION:** Skip, or let Claude build + preview the HTML emails. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — HTML emails ready          │
└─────────────────────────────────────────────────┘
```

---

## STEP 4 — Ship to your ESP

Drop the emails into your email tool (Klaviyo, Mailchimp, Beehiiv, ConvertKit…): paste the subject + preview + body per email, set the send delays from the plan, and (if you built them) import the HTML. Map the sequence as a "welcome" or "launch" flow triggered on signup.

> **ACTION:** Sequence is in your ESP (or saved to load later). Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED — Welcome flow live ✉️       │
└─────────────────────────────────────────────────┘
```

---

## DONE

You have `email/` — a belief-mapped welcome/launch sequence in your brand voice, plus optional designed HTML. It turns new subscribers into buyers on autopilot, and it's the same argument as your site and ads — just paced over days.
