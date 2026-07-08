# Ad Creatives — recipes (angles · hooks · static · video · copy)

Everything `/brand:ads` needs. Replace `[BRACKETS]`. All paths relative to the brand folder.

---

## 1. Proven angle types (pick the ones the research supports)

Map each to a real pain/belief from the brand docs — never force one that isn't sourced:
- **Cost/loss fear** — the price of NOT solving it (the FTE/agency/time bleed).
- **Mechanism reveal** — why the usual fix fails + your unique mechanism ("it doesn't X, it Y").
- **Enemy / anti-positioning** — "No [expected thing]. A [real thing]."
- **Before/after transformation** — the day-in-the-life shift.
- **Objection killer** — answer the #1 objection head-on (e.g. "I prefer a trial first").
- **Authority / proof** — a sourced number, a named result, a credibility strip.
- **Identity** — who the customer gets to become.
- **Us-vs-them** — your model vs. the category's broken default.

## 2. The 2-second hook (first frame earns the watch)

Hook patterns: pattern-interrupt visual + spoken line · "Stop scrolling if [you have this pain]" · a bold number on screen · before/after snap · direct callout of the avatar. **Three distinct hooks per body**, each a different pattern.

## 3. Copy bank schema (`ads/copy-bank.md`, Meta-ready)

```
## Concept N — [angle] (Belief #X)
- Hook A / B / C: [first-1.5s lines, distinct patterns]
- Primary text: [1–3 sentences, problem→mechanism→CTA, brand voice]
- Headline (≤40 chars): [...]
- Description: [...]
- CTA button: [Book a call / Shop now / Learn more]
```

## 4. Static ad image prompt (ChatGPT image tool)

```
A [1:1 / 9:16] static ad background for [BRAND] — [angle in a few words].
On-brand: palette [PALETTE_HEX from design.md], mood [3 MOOD WORDS], [light/dark].
Composition: clear focal area + generous negative space at [top/bottom] for a bold hook line and a CTA button. Premium, scroll-stopping, high contrast.
No text in the image (text is added in the edit). No watermarks.
```
For pixel-perfect on-brand type, generate text-free, then have Claude overlay the hook + CTA with ffmpeg `drawtext` (brand font/colors) or a small brand-locked HTML card screenshotted to PNG.

## 5. Video ad script (per concept)

```json
{ "concept": 1, "angle": "...", "aspect": "9:16", "beats": [
  {"t":"0–1.5s","label":"hook","vo":"[hook line]","onscreen":"[≤5 words]","visual":"[still prompt]"},
  {"t":"1.5–7s","label":"problem","vo":"[pain, customer words]","onscreen":"","visual":"[...]"},
  {"t":"7–12s","label":"mechanism","vo":"[your fix]","onscreen":"[proof, sourced]","visual":"[...]"},
  {"t":"12–15s","label":"cta","vo":"[CTA]","onscreen":"[offer]","visual":"end-card"} ] }
```
VO via ElevenLabs (see `brand-film-prompt.md` §2). Stills via ChatGPT image tool → Seedance motion (Enhance Prompt OFF, subtle).

## 6. ffmpeg video-ad assembly (9:16, captions, 3 hooks)

```bash
cd ads; mkdir -p work video
# concat the body beats (problem→mechanism→cta), 1080x1920
ffmpeg -y -f concat -safe 0 -i work/body_list.txt -c:v libx264 -crf 20 -pix_fmt yuv420p -r 30 -s 1080x1920 work/body.mp4
# per hook variant: prepend the hook beat, lay VO, burn captions, end-card + logo
for H in A B C; do
  ffmpeg -y -f concat -safe 0 -i work/hook_$H_list.txt -c:v libx264 -crf 20 -pix_fmt yuv420p -r 30 -s 1080x1920 work/v_$H.mp4
  ffmpeg -y -i work/v_$H.mp4 -i work/vo_$H.mp3 -c:v copy -c:a aac -b:a 128k -shortest work/va_$H.mp4
  # burn captions (Whisper SRT or script-timed SRT); bottom safe zone
  ffmpeg -y -i work/va_$H.mp4 -vf "subtitles=work/cap_$H.srt:force_style='FontName=[BRAND_FONT],Fontsize=14,PrimaryColour=&HFFFFFF&,BorderStyle=3,Outline=2,MarginV=120,Alignment=2'" -c:a copy work/vs_$H.mp4
  # logo top-right + hook text first 1.5s (drawtext) + final CTA end-card handled as last beat
  ffmpeg -y -i work/vs_$H.mp4 -i ../assets/logo.png -filter_complex "[1:v]scale=iw*0.12:-1[lg];[0:v][lg]overlay=W-w-40:40" -c:a copy "video/CONCEPT-1_[angle]_HOOK-$H.mp4"
done
```
Specs enforced: 1080×1920, captions burned-in, hook ≤1.5s, CTA last 3s. Log to `ads/assembly.log`.

## 7. Naming
`CONCEPT-{n}_{angle-short}_{HOOK-A|B|C}.mp4` · statics `concept-{n}_{1x1|9x16}.png`. Keeps the launch sheet clean.
