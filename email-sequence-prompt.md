# Brand Film — recipes (script · ElevenLabs · Seedance · ffmpeg)

Everything `/brand:brand-film` needs. All paths relative to the brand folder.

---

## 1. Script schema (`brand-film/script.json`)

```json
{
  "brand": "187N",
  "aspect": "16:9",
  "scenes": [
    {
      "scene": 1, "label": "cold-open",
      "vo": "You built it yourself. Every order, every fix, every 1 AM decision. That's why it works. And that's why it stalls.",
      "onscreen": "You built it.",
      "visual": "Cinematic dark control-room desk at night, faint teal light bars, volumetric haze, void-black palette #000000 with one emerald glow, lots of negative space, 16:9."
    }
  ],
  "endcard": { "logo": "assets/logo.png", "tagline": "No chatbot. An operations layer.", "cta": "Book a discovery call" }
}
```
Arc (6–9 scenes): cold-open tension → enemy/failed solutions → the turn/belief → mechanism (named) → promise/transformation → line-in-the-sand → CTA end-card. VO total ≈150–230 words. Brand voice, sourced claims only.

---

## 2. ElevenLabs voiceover

**Text cleaning (before TTS):** strip em-dashes → commas · expand numbers ("$65,000" → "sixty-five thousand dollars") · spell acronyms ("API" → "A-P-I") · drop emojis.

**Web app (default):** pick a voice, paste each cleaned `vo`, download → `brand-film/vo/scene-N.mp3`.

**API (power path, needs `ELEVENLABS_API_KEY`):**
```bash
curl -sS -X POST "https://api.elevenlabs.io/v1/text-to-speech/$VOICE_ID?output_format=mp3_44100_128" \
  -H "xi-api-key: $ELEVENLABS_API_KEY" -H "Content-Type: application/json" \
  -d "$(jq -n --arg t "$VO" '{text:$t, model_id:"eleven_turbo_v2_5",
        voice_settings:{stability:0.5, similarity_boost:0.75, style:0.3, use_speaker_boost:true}}')" \
  -o "brand-film/vo/scene-$N.mp3"
```
Settings: confident/premium → stability 0.5, style 0.3; warm → stability 0.6, style 0.2. Measure durations:
```bash
ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "brand-film/vo/scene-$N.mp3"
```
Write cumulative `start_sec`/`duration_sec` per scene to `brand-film/vo/timing.json`.

---

## 3. Seedance motion (per still)

Image-to-video, **Enhance Prompt OFF**, match VO duration (≈6–8s), keep colors locked to the still:
```
Animate this image into a [N]-second cinematic shot. Subtle motion only: slow push-in, gentle ambient drift, faint light movement. No new objects, no camera shake. Keep the exact colors and composition. Seamless, premium, [16:9 or 9:16].
```
Download → `brand-film/clips/scene-N.mp4`.

---

## 4. ffmpeg assembly → `brand-film/film.mp4`

```bash
cd brand-film
mkdir -p work final
# 4a. Trim each clip to its VO duration (pad if short)
for N in $(seq 1 $SCENES); do
  TARGET=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 vo/scene-$N.mp3)
  VID=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 clips/scene-$N.mp4)
  if (( $(echo "$VID >= $TARGET" | bc -l) )); then
    ffmpeg -y -i clips/scene-$N.mp4 -t "$TARGET" -c copy work/s$N.mp4
  else
    PAD=$(echo "$TARGET - $VID" | bc -l)
    ffmpeg -y -i clips/scene-$N.mp4 -vf "tpad=stop_mode=clone:stop_duration=$PAD" -an work/s$N.mp4
  fi
  echo "file 's$N.mp4'" >> work/vlist.txt
  echo "file '../vo/scene-$N.mp3'" >> work/alist.txt
done
# 4b. Concat video + concat VO
ffmpeg -y -f concat -safe 0 -i work/vlist.txt -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -r 24 -s 1920x1080 work/video.mp4
ffmpeg -y -f concat -safe 0 -i work/alist.txt -c copy work/vo.mp3
# 4c. Mux video + VO (+ optional ducked music bed: add -i music.mp3 and an amix/sidechaincompress filter)
ffmpeg -y -i work/video.mp4 -i work/vo.mp3 -c:v copy -c:a aac -b:a 192k -shortest work/muxed.mp4
# 4d. On-screen text per scene (drawtext, brand font+colors from design.md; repeat enable= per scene window)
ffmpeg -y -i work/muxed.mp4 -vf "drawtext=fontfile=$FONT:text='You built it.':fontsize=64:fontcolor=white:x=(w-text_w)/2:y=h*0.8:enable='between(t,0,4)'" -c:a copy work/text.mp4
# 4e. Logo lower-corner throughout + end-card is appended as a still scene (logo + tagline + CTA)
ffmpeg -y -i work/text.mp4 -i assets/logo.png -filter_complex "[1:v]scale=iw*0.10:-1[lg];[0:v][lg]overlay=W-w-40:H-h-40" -c:a copy final/film.mp4
```
Notes: 16:9 `1920x1080` default; for the social cut use `-s 1080x1920` and re-place text/logo in the 9:16 safe zones. **Pro option:** do 4a–4e in **DaVinci Resolve via its MCP** (`detect_scene_cuts`, `transcribe_and_add_subtitles`, `smart_reframe`, render) for finer control. Log commands to `brand-film/assembly.log`.
