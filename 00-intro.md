# Pitch Deck — recipes (10-slide arc · guardrail · HTML · PDF)

Everything `/brand:deck` needs. Replace `[BRACKETS]`. Paths relative to the brand folder.

---

## 1. The 10-slide arc
1. **Title** — brand + one-line positioning + the tagline.
2. **Problem** — the pain, in the customer's words (verbatim from research).
3. **The Shift / Why now** — the market move that makes this urgent (sourced stats from `deepresearch.md`).
4. **Mechanism** — your solution, named; why it works (the unique mechanism).
5. **Market** — size/segment (sourced; cite). Avoid invented TAM.
6. **Product** — what it actually is (the spec, concrete).
7. **Proof / Traction** — results, named customers, numbers — **sourced only**; else `[FILL: founder to supply]`.
8. **Offer / Business model** — pricing + the value anchor.
9. **Team** — who's building it (+ photos if available).
10. **The Ask / CTA** — what you want + next step.

## 2. Guardrail (non-negotiable)
Only verifiable claims. Market stats come from `deepresearch.md` **with their source noted**. Never present an UNVERIFIED item (per `project-knowledge.md`) as fact. If a slide needs a number you don't have, write `[FILL: founder to supply]` — don't invent traction.

## 3. Brand-locked HTML deck template (`deck/deck.html`)
Reuse the brand's `design.md` tokens. One `<section class="slide">` per slide.
```html
<!doctype html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Instrument+Serif:ital@1&family=JetBrains+Mono:wght@500&display=swap" rel="stylesheet">
<style>
  :root{--bg:[CANVAS_HEX];--t1:[TEXT_PRIMARY];--t2:[TEXT_SECONDARY];--t3:[TEXT_TERTIARY];--acc:[ACCENT_HEX];--atmo:[ATMO_HEX]}
  *{margin:0;box-sizing:border-box} html,body{background:#000}
  .slide{width:100vw;height:100vh;background:var(--bg);color:var(--t1);
    font-family:[DISPLAY_FONT],system-ui,sans-serif;padding:8vh 9vw;display:flex;flex-direction:column;
    justify-content:center;gap:24px;position:relative;overflow:hidden}
  .glow{position:absolute;filter:blur(130px);border-radius:50%;width:50vw;height:50vw;background:var(--atmo);opacity:.2;top:-15vh;right:-10vw}
  .eyebrow{font-family:[MONO_FONT],monospace;font-size:14px;letter-spacing:.24em;text-transform:uppercase;color:var(--t3);z-index:2}
  h2{font-size:clamp(40px,6vw,84px);line-height:1.04;letter-spacing:-.02em;font-weight:600;z-index:2}
  h2 em{font-family:[ACCENT_FONT],serif;font-style:italic;font-weight:400}
  li,p{font-size:clamp(18px,2vw,26px);line-height:1.5;color:var(--t2);z-index:2}
  ul{padding-left:1.2em;display:flex;flex-direction:column;gap:10px}
  .stat{font-family:[ACCENT_FONT],serif;font-style:italic;font-size:clamp(64px,10vw,160px);line-height:1;color:var(--t1)}
  .src{font-family:[MONO_FONT],monospace;font-size:12px;color:var(--t3)}
  /* logo on a slide: the .slide is a column flex (align-items:stretch) — so a logo <img> MUST set width + height:auto + align-self:flex-start, or it stretches to full width and distorts */
  .logo{width:96px;height:auto;align-self:flex-start}
  @media print{ @page{size:1280px 720px;margin:0} .slide{page-break-after:always} html,body{-webkit-print-color-adjust:exact;print-color-adjust:exact} }
</style></head>
<body>
  <section class="slide"><div class="glow"></div><div class="eyebrow">[BRAND]</div><h2>[positioning with one <em>word</em>]</h2><p>[tagline]</p></section>
  <!-- repeat <section class="slide"> for slides 2–10 -->
</body></html>
```

## 4. Export to PDF (one slide per page) + cover
```bash
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"   # adjust per OS
ABS="file://$PWD/deck/deck.html"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=15000 --print-to-pdf="deck/deck.pdf" "$ABS"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --window-size=1280,720 --virtual-time-budget=6000 --screenshot="deck/deck-cover.png" "$ABS"
```
The `@page{size:1280px 720px}` + `page-break-after` gives one 16:9 slide per PDF page. To verify interior slides on screen (headless screenshots only capture slide 1), rely on the PDF.

## 5. Editable formats
For `.pptx`/Canva/Slides: hand `deck/deck-content.md` to the tool and apply the brand colors + fonts. Most investors accept (often prefer) the PDF.
