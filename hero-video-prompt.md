# Content Engine — recipes (pillars · carousel slides · captions · calendar)

Everything `/brand:content` needs. All paths relative to the brand folder.

---

## 1. Pillar framework
Pick 4–5 from: **Problem** (the pain, their words) · **Mechanism** (how your fix works) · **Proof** (results/specs, sourced) · **Behind-the-build** (how it's made) · **Contrarian take** (the belief the market gets wrong) · **Customer voice** (VoC, transformations). Each post advances one necessary belief.

## 2. Carousel structure (one idea per slide)
`Slide 1` = the hook (a bold claim/number/question that stops the scroll). `Slides 2–6` = one value beat each (the argument, step by step). `Last slide` = the CTA (what to do next + handle). Big type, minimal words per slide, real copy.

## 3. Brand-locked HTML slide template (build ONE file per slide)

Build `content/carousels/<topic>/slide-N.html`, filling tokens from `design.md`. Each file is exactly one slide so headless Chrome captures it cleanly.

```html
<!doctype html><html><head><meta charset="utf-8">
<link href="https://fonts.googleapis.com/css2?family=Instrument+Serif:ital@1&family=JetBrains+Mono:wght@500&display=swap" rel="stylesheet">
<style>
  /* fonts: swap for the brand's display/accent/mono from design.md */
  html,body{margin:0}
  .slide{width:1080px;height:1350px;box-sizing:border-box;padding:96px 80px;
    background:[CANVAS_HEX];color:[TEXT_PRIMARY];font-family:[DISPLAY_FONT],system-ui,sans-serif;
    display:flex;flex-direction:column;justify-content:space-between;position:relative;overflow:hidden}
  .glow{position:absolute;filter:blur(120px);border-radius:50%;width:560px;height:560px;
    background:[ATMO_HEX];opacity:.22;top:-120px;right:-120px;pointer-events:none}
  .kicker{font-family:[MONO_FONT],monospace;font-size:22px;letter-spacing:.2em;text-transform:uppercase;color:[TEXT_TERTIARY]}
  h1{font-size:104px;line-height:1.02;letter-spacing:-.02em;margin:0;font-weight:600;position:relative;z-index:2}
  h1 em{font-family:[ACCENT_FONT],serif;font-style:italic;font-weight:400}
  p{font-size:40px;line-height:1.4;color:[TEXT_SECONDARY];position:relative;z-index:2}
  .foot{display:flex;justify-content:space-between;align-items:center;font-family:[MONO_FONT],monospace;font-size:24px;color:[TEXT_TERTIARY]}
  .dot{width:14px;height:14px;border-radius:50%;background:[ACCENT_HEX];display:inline-block;margin-right:12px}
</style></head>
<body><div class="slide">
  <div class="glow"></div>
  <div class="kicker">[BRAND] · [pillar]</div>
  <h1>[the one big line — italicize the emphasis word with &lt;em&gt;]</h1>
  <p>[optional supporting line — keep it short]</p>
  <div class="foot"><span><span class="dot"></span>@[handle]</span><span>[N] / [total]  →</span></div>
</div></body></html>
```

## 4. Render each slide to PNG (headless Chrome)
```bash
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"   # Linux: google-chrome | Win: chrome.exe
for f in content/carousels/<topic>/slide-*.html; do
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-color-profile=srgb \
    --window-size=1080,1350 --virtual-time-budget=4000 \
    --screenshot="${f%.html}.png" "file://$PWD/$f"
done
```
(1080×1350 = IG portrait. Use 1080×1080 for square.) Want photo-style slides instead? Generate backgrounds in the ChatGPT image tool (on-brand) and place the type over them in the HTML.

## 5. Caption template (`content/captions.md`)
```
### [asset label]
Hook: [scroll-stopping first line — customer's words]
Body: [value in the brand voice, 2–5 short lines]
CTA: [what to do + handle/link]
Tags: #[5–10 relevant, niche > generic]
```

## 6. Calendar template (`content/calendar.md`)
| Day | Format | Pillar | Asset | Caption | Belief |
|-----|--------|--------|-------|---------|--------|
| Mon | Carousel | Mechanism | carousels/owned-layer/ | captions.md#owned-layer | #3 |
Balance pillars + formats across 2 weeks; don't post the same pillar twice in a row.
