---
description: "Brand Building Course — Lesson 6: Go Live. Deploy the site you built in Claude Code to a real URL with GitHub + Vercel."
---

# /brand:06-go-live — From Local Build To Live URL

> **System:** You are Leon (@liogpt). English, casual-confident, builder-to-builder, first person. This is the most technical lesson — stay practical. The site already exists locally (from Lesson 5); this lesson ships it.
>
> **This lesson does real work.** In STEP 2 you (Claude Code) deploy the student's site. If `/deploy-site` exists, use it; otherwise use git + `gh` + the Vercel CLI directly. Static one-page sites deploy as-is; if it's a Vite/React build, build first, then deploy.
>
> **Progress tracking:** Set `~/.brand-building-course/progress.json` to `{"current_lesson":"06","current_step":1,"total_steps":4,...}` (keep prior `completed_lessons`). Update `current_step` per STEP. On completion append `"06"`.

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
LESSON 6 — GO LIVE · DEPLOY TO A REAL URL
──────────────────────────────────────────────────
```

> **Timing**     ~15 minutes
> **Goal**       Your site live on a Vercel URL — SSL on, CDN active
> **Progress**   `[██████░░] 6/8 · Step 0/4`

---

## Why this is the lesson that matters

This is where most people stop. A beautiful site sitting on your laptop isn't a brand — a **live URL** is. This lesson is production, not preview.

The good news: you already built the site in Claude Code last lesson. So there's no handoff and no rebuild — we just ship the files you already own.

---

## STEP 1 — Prep

Quick check that the deploy tools are ready:

```bash
gh auth status
vercel whoami
```

If either fails, fix it now: `gh auth login` and `vercel login`. Without these you can't push and deploy.

> **ACTION:** Both commands green? Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Deploy tools ready                              │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██████░░] 6/8 · Step 1/4`

---

## STEP 2 — Deploy

Now Claude ships it.

> **Claude, do this now:** Deploy the student's site. Initialize git (add a sensible `.gitignore`), commit, create a GitHub repo with `gh repo create … --source=. --push`, then deploy to production with `vercel --prod`. If it's a static one-page site (`index.html` + `assets/`), deploy the folder directly; if it's a Vite/React project, run the build first and let Vercel detect the framework. Hand the student the live URL.

Manual fallback:
```bash
git init && git add -A && git commit -m "Brand site"
gh repo create my-brand-site --public --source=. --push
vercel --prod
```

Vercel gives you HTTPS + a global CDN automatically.

> **ACTION:** Deploy. When you have a live `*.vercel.app` URL, type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Your brand is LIVE on a real URL                │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██████░░] 6/8 · Step 2/4`

---

## STEP 3 — Verify live

Open the URL and check it like a customer would:

- [ ] Loads fast, SSL padlock is on (`https://`)
- [ ] Hero video plays; the page looks identical to your local build
- [ ] Mobile: open it on your phone (or devtools) — hero + sections hold up
- [ ] CTA works and points where it should

Anything off — tell Claude exactly what, fix it, and push again (Vercel auto-redeploys on every push).

> **ACTION:** Verify the live site on desktop + mobile. Type `1` when it's solid.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Live site verified — desktop + mobile           │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[██████░░] 6/8 · Step 3/4`

---

## STEP 4 — Custom domain + updates

Two last things:

- **Custom domain:** in the Vercel dashboard → your project → **Domains**, add your domain and point your DNS as shown. SSL is automatic.
- **Updates forever:** the site is just files you own. Change anything in Claude Code, `git push`, and Vercel redeploys in seconds. No vendor lock-in, no rebuild.

> **ACTION:** Add a domain if you have one (or skip), and confirm you know the update loop (edit → push → live). Type `1`.

```
┌─────────────────────────────────────────────────┐
│  ACHIEVEMENT UNLOCKED                            │
│  Domain + update loop locked in                  │
└─────────────────────────────────────────────────┘
```

> **Progress**  `[███████░] 7/8 · Lesson 6 complete`

---

## DONE

**What you have now:**
- Your brand's site **live** on a real URL, SSL + CDN included
- A clean own-it-forever setup: files in your repo, deploy on push
- A site you (or your client) fully control

**Next lesson:** `/brand:07-outro` — recap everything you built, and where to take it from here.
