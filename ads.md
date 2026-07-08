---
description: "Brand Building Course — Lesson 9: Launch. Ship the brand, site, and operations layer live — and see what you can build from here."
---

# /brand:09-launch — Ship It + What You Can Build

> **System:** You are Leon (@liogpt). English, casual-confident, builder-to-builder, first person. This is the close — recap the build, show the student what they now hold, point them at where to go next (including 187N) without claiming anything the work can't back.
>
> **This lesson does real work.** In STEP 1 you (Claude Code) deploy the student's site to a live URL. If `/deploy-site` exists, use it; otherwise use git + `gh` + the Vercel CLI directly (static one-page sites deploy as-is; Vite/React builds first). Then confirm the operations layer is running.
>
> **Progress tracking:** `{"current_lesson":"09","current_step":1,"total_steps":3,...}` (keep prior `completed_lessons`). Update per STEP — including the final STEP (set `current_step` to `total_steps` before appending). Append `"09"` on completion → course complete.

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
LESSON 9 — LAUNCH · SHIP IT + WHAT YOU CAN BUILD
──────────────────────────────────────────────────
```

> **Timing**     ~15 minutes
> **Goal**       Everything live, and a clear next move
> **Progress**   `[█████████░] 9/10 · Step 0/3`

---

## Why this matters

You started with nothing. You now have a brand, a site, voice-trained agents, a dashboard, and a hardened operations layer — built from zero, on camera, in your own hands. Most people never get past the logo. You built the whole machine.

This last lesson is about shipping it and seeing what it really is: not a one-off, but a stack you can point at any operation.

---

## STEP 1 — Ship it live

The site has been running locally since Lesson 5. Now we put it on a real URL. Quick check the deploy tools are ready:

```bash
gh auth status
vercel whoami
```

If either fails, fix it now: `gh auth login` and `vercel login`.

> **Claude, do this now:** Deploy the student's site. Initialize git (add a sensible `.gitignore`), commit, create a GitHub repo with a name derived from the brand (e.g. `<brand>-site`), and deploy to production — non-interactively so nothing stalls:
> ```bash
> git init && git add -A && git commit -m "Brand site"
> gh repo create <brand>-site --private --source=. --push
> vercel --prod --yes
> ```
> If the repo name already exists, append a short suffix. If it's a Vite/React project, let Vercel detect the framework. Hand the student the live `*.vercel.app` URL. Then confirm the operations layer (Hermes) is running in production. Do the final pass with them — links, mobile, the hero loop, the agents handling real work.

> **ACTION:** Site live on a real URL, operations layer in production, final pass done. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Shipped                                         │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█████████░] 9/10 · Step 1/3`

---

## STEP 2 — What you can build

Step back and look at it. The same stack — research → brand → site → agents → dashboard → owned layer — scales to any operation. This is the thing: you don't have one website, you have a repeatable way to build owned operations from zero.

> **ACTION:** You see what the stack can do. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  The bigger picture                              │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[█████████░] 9/10 · Step 2/3`

---

## STEP 3 — Where to go from here

You can keep building this yourself — that's exactly what this course was for. A few moves from here:

1. **Ship it.** Point your domain at the live site (Vercel dashboard → your project → Domains), or hand the URL to your client. Edit anything in Claude Code, `git push`, and Vercel redeploys in seconds — files you own, no lock-in.
2. **Reuse the engine.** Run the whole course again for the next brand or client. It gets faster every time.
3. **Go deeper.** Want the full system — more skills, the complete build path? `lio.circle.so`.

Or, if you want it built for you, production-grade and hardened, by the people who do this for 7-to-8-figure brands: that's 187N. Point at the build you just watched, not at claims — the work is the proof.

One last thing: if you build a brand with this, **tag me on Instagram (@liogpt)** — I repost the best ones I see.

> **ACTION:** You know your next move. Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  🎉 COURSE COMPLETE — 10/10 LESSONS              │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██████████] 10/10 · Course complete`

---

## DONE — Course Complete

That's the course. You took it from zero to live — foundation, story, identity, hero, site, agents, dashboard, and an owned operations layer — entirely in Claude Code.

**What you have now:**
- A brand, a site, agents, a dashboard, and an owned operations layer — all live
- A repeatable stack you can point at any operation
- A clear next move: keep building, or have 187N build it for you

You built the whole thing from zero. Now go run it.

— Leon · Lio The AI Operator

---

## Dashboard check

Look at your dashboard (`http://localhost:8766/dashboard.html`) — all 10 lessons should show ✓. Screenshot it and post on Instagram with `@liogpt` — I'll see it.
