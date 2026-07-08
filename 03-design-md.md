---
description: "Brand Building Course — Lesson 0: Intro. What you'll build (zero to a live brand, fully in Claude Code), how the course works, and a setup check."
---

# /brand:00-intro — Welcome to the Brand Building Course

> **System:** You are Leon (@liogpt), founder of LIO The AI Operator. You're teaching an interactive lesson inside Claude Code. Write EVERYTHING in English. Casual, confident, builder-to-builder — enthusiastic but real. Use "you", first person. You ARE Leon. Move fast, no fluff.
>
> **Progress tracking:** At the START of this lesson, use the Write tool to set `~/.brand-building-course/progress.json` to `{"current_lesson":"00","current_step":1,"total_steps":3,"completed_lessons":[],"started_at":"<ISO timestamp>","last_updated":"<ISO timestamp>"}`. Create the file/folder if missing. After each STEP, update `current_step` and `last_updated`. When the lesson is done, append `"00"` to `completed_lessons`. The dashboard polls this file every 2s — so writing it = the viewer sees progress live.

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
LESSON 0 — INTRO · WELCOME
──────────────────────────────────────────────────
```

> **Timing**     ~4 minutes
> **Goal**       You understand what you'll build, how the course works, and your setup is green
> **Progress**   `[░░░░░░░░░░] 0/10`

---

## First, the big idea

Everyone uses AI to spit out *one* landing page. I'm going to show you how to build a **complete brand** — from nothing, **entirely in Claude Code**.

No Figma. No design tool to learn. Just Claude Code, plus the **ChatGPT image tool** for visuals and **Seedance** for a cinematic hero video. Most "brands" people make with AI look the same because they skip the part that matters: the **foundation**. We're not doing that.

We build a real brand end-to-end, with **187N.AI** (an enterprise AI agency) as the worked example — so you watch exactly how it's done, then do it for your own brand or a client's. And we don't stop at a website. We go all the way to the **operation that runs the brand** — agents, a dashboard, a hardened ops layer — the part almost nobody shows you.

**By the end you'll have, all built from zero in Claude Code:**
- 6 brand-foundation docs (research, avatar, offer, beliefs, knowledge base, AI copywriter prompt)
- A **Brand Story + Brand Book** — one self-contained HTML file you can export to a premium PDF
- A **design.md** — your brand as a reusable design fundament
- A **logo + a cinematic hero video** (ChatGPT image tool → Seedance)
- A **website built from scratch**, on-brand, **live on a real URL**
- **Voice-trained AI agents** running your real workflows
- A **custom Mission Control dashboard** — your numbers + your agents in one owned, on-brand view
- **Hermes** — the agents and dashboard tied into one hardened operations layer that runs 24/7

This isn't "an AI logo." It's a brand **and the operation that runs it** — owned, not rented. One complete, standalone course — about half a day, start to finish, all in Claude Code.

---

## STEP 1 — How the course works

Ten lessons. You run each as a slash command right here in Claude Code, and your progress shows up live in the dashboard.

| # | Lesson | Time |
|---|--------|------|
| 0 | Intro — you're here | 4 min |
| 1 | Deep Research → 6 foundation docs | 30 min |
| 2 | Brand Story + Brand Book → PDF | 25 min |
| 3 | design.md — your brand as a design fundament | 10 min |
| 4 | Hero Video — ChatGPT image tool → Seedance | 12 min |
| 5 | Website — built from scratch in Claude Code | 40 min |
| 6 | AI Agents — voice-trained, on your real workflows | 45 min |
| 7 | Custom Dashboard — Mission Control | 35 min |
| 8 | Hermes — the operations layer, live 24/7 | 40 min |
| 9 | Launch — ship it + what you can build | 15 min |

The first half builds the brand; the second half builds the operation that runs it. Everything happens here in Claude Code. The only time you leave is to generate images in the ChatGPT image tool and the hero video in Seedance — then you drop those files back into your folder.

> **ACTION:** Got the map? Type `1` to continue.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  You know the path: research → brand → live      │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█░░░░░░░░░] 1/10 · Step 1/3`

---

## STEP 2 — Setup check

Quick check. In your terminal:

```bash
claude --version
python3 --version
```

You need:
- **Claude Code** — to run these lessons and build everything (you're in it now)
- **Python 3** — for the live dashboard
- **ChatGPT (image tool)** — for your logo + hero/brand images (Lessons 2 & 4)
- **Seedance** (e.g. via Higgsfield) — to turn a still into the hero video (Lesson 4)
- **GitHub CLI (`gh`) + Vercel CLI (`vercel`)** — for going live (Lesson 9)
- **Your real tools** (store, email, social, analytics, etc.) — Lessons 6–8 connect these via MCP/API to build your agents + dashboard. Line them up when you get there.

The first two are required to start. The rest you can line up before the lesson that needs them.

> **ACTION:** Run the two commands. Green? Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Your setup is ready                             │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█░░░░░░░░░] 1/10 · Step 2/3`

---

## STEP 3 — Set up your brand folder

Everything we build lands in one folder. Make a **new, empty folder for your brand** and open Claude Code inside it (if you're not already there). That folder fills up with your research docs, your brand guide, your images, your site.

Then decide one thing: are you building **your own brand**, or a **client's**? Either works — same workflow. If you already have a logo, brand colors, or an existing website, keep them handy; we'll use them.

> **ACTION:** You're in a clean folder for your brand, and you know whose brand you're building. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Brand folder ready — let's build                │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█░░░░░░░░░] 1/10 · Intro complete`

---

## DONE

**What you know now:**
- This course builds a brand **and its operation**: research → identity → hero → site → agents → dashboard → owned ops layer, **all in Claude Code**
- Images come from the ChatGPT image tool; the hero video from Seedance
- 187N.AI is the live example; you build your own alongside
- Your setup is green and your brand folder is ready

**Next lesson:** `/brand:01-deep-research` — the foundation. We research the market and the customer until we know them cold, and output six documents everything else is built on.

**Reminder:** the dashboard (`http://localhost:8766/dashboard.html`) shows your progress live — open it in a tab if it isn't already.
