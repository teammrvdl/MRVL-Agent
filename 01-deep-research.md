# One-Pager Website Prompt — Master Template

This is the skeleton `/brand:website-prompt` fills from your `design.md` + Brand Book into a `website-brief.md`. You can also fill it by hand: replace every `{{SLOT}}`, delete the guidance in (parentheses), and hand the result to Claude Code — *"build this site from this brief, using my design.md and the assets in /assets."*

---

```
Use my design.md.

Build a single-page (one-scroll) marketing website for {{BRAND_NAME}} — {{ONE_LINE_WHAT_IT_IS}}.

DESIGN SYSTEM (obey exactly):
- Background: {{CANVAS_HEX}}. Surfaces: {{SURFACE_1_HEX}} / {{SURFACE_2_HEX}}.
- Text: {{TEXT_PRIMARY_HEX}} primary, {{TEXT_SECONDARY}} secondary.
- Accent: {{ACCENT_HEX}} — use SPARINGLY (status dots, one emphasis, the primary button). Never as a body color.
- Fonts: {{DISPLAY_FONT}} for headlines/UI, {{ACCENT_FONT}} italic for ONE emphasis word per heading + big numbers, {{MONO_FONT}} for eyebrows/labels.
- Mood: {{MOOD}}. Depth on every section (subtle gradient/glow/texture) — never flat. Subtle scroll fade-up on headlines. The accent stays rare.

STRUCTURE (follow this reference for layout only, not styling: {{REFERENCE_NOTE}}):

1. HERO
   - Eyebrow: {{HERO_EYEBROW}}
   - Headline: {{HERO_HOOK}}   (italicize the key emphasis word in the accent font)
   - Subhead: {{HERO_SUBHOOK}}
   - Primary CTA: "{{CTA_LABEL}}" → {{CTA_DESTINATION}}.  Secondary CTA: "{{SECONDARY_CTA}}".
   - Hero background: assets/hero.mp4 (autoplay, muted, looping; poster assets/hero-poster.jpg). Logo top-left. Headline + sub-hook overlaid and readable on top.

2. PROBLEM  (use the customer's own words)
   - Headline: {{PROBLEM_HEADLINE}}
   - {{PROBLEM_BODY_OR_CARDS}}   (stack the real pains, verbatim from the research)

3. MECHANISM  (the "how it works")
   - Headline: {{MECHANISM_HEADLINE}}
   - Name the unique mechanism: {{MECHANISM_NAME}}. Explain why it works in {{MECHANISM_STEPS}}.

4. PROOF  (only sourced claims — never the unverified ones)
   - {{PROOF_BLOCK}}   (real numbers/specs/quotes from the brand guide; if none, a credibility strip + honest line)

5. OFFER / PRICING
   - Headline: {{OFFER_HEADLINE}}
   - {{OFFER_DETAIL}} with the value anchor: {{PRICE_ANCHOR}}.

6. CTA  (earned urgency)
   - Headline: {{CTA_HEADLINE}}
   - {{CTA_CLOSER}}   Primary button "{{CTA_LABEL}}" → {{CTA_DESTINATION}}.

QUALITY BAR:
- Fully responsive: hero + any grids collapse cleanly to one column on mobile; 44px min tap targets.
- Consistent spacing scale and one max content width (~1100–1200px).
- Real copy in every section — no lorem ipsum, no placeholder text.
- Tone: {{VOICE_ONE_LINER}}. No hype adjectives ({{AVOID_WORDS}}).

BUILD TARGET: a single self-contained index.html + the /assets folder (switch to Vite/React only if I ask). Build the full page, then open it locally so I can preview.
```

---

### Slot guide

| Slot | Pull from |
|------|-----------|
| `BRAND_NAME`, `ONE_LINE_WHAT_IT_IS` | `offerbrief.md` positioning |
| `*_HEX`, fonts, `MOOD`, `VOICE_ONE_LINER`, `AVOID_WORDS` | `design.md` |
| `HERO_HOOK`, `HERO_SUBHOOK`, `MECHANISM_NAME`, `CTA_*` | Brand Book → Messaging Library |
| `PROBLEM_*` | Brand Book → Voice of the Customer (verbatim) |
| `PROOF_BLOCK` | Brand Book → Proof & Honesty ("what we claim", sourced only) |
| `PRICE_ANCHOR`, `OFFER_*` | `offerbrief.md` pricing / anchor |
| `REFERENCE_NOTE` | your Dribbble structure screenshot |
