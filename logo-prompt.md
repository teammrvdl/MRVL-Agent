# Email Sequence — recipes (arc · subjects · body · HTML)

Everything `/brand:email` needs. Replace `[BRACKETS]`. Paths relative to the brand folder.

---

## 1. The belief-mapped arc (5–7 emails)
| # | Day | Email | Belief it installs | CTA |
|---|-----|-------|--------------------|-----|
| 1 | 0 | Welcome / who we are + the one promise | sets the frame | soft (read the story) |
| 2 | 1 | The problem (in their words) | Belief 1 (the real ceiling) | low |
| 3 | 2 | Why the usual fixes fail + our mechanism | Belief 2 + 3 | medium |
| 4 | 4 | Proof (sourced) / how it works | Belief 3/5 | medium |
| 5 | 5 | The offer + the value anchor | Belief 4 | strong |
| 6 | 6 | Objection-killer (the #1 objection) | Belief 5 | strong |
| 7 | 7 | Earned-urgency close (real scarcity only) | Belief 6 | hard |
Collapse to 5 if the offer is simple. One belief, one CTA per email.

## 2. Subject lines
Patterns: curiosity gap · the customer's pain verbatim · a bold/contrarian claim · a number (sourced) · "the real reason [pain]". Keep ≤45 chars where possible. Write **2 per email** (A/B). Preview text extends the subject, never repeats it.

## 3. Body template (`email/emails.md`)
```
## Email N — [purpose] (Belief #X, Day Y)
Subject A: [...]
Subject B: [...]
Preview: [...]
---
[Hook line — their words.]
[2–4 short paragraphs: name the problem → the mechanism/proof → the turn. Brand voice, argument-first, no hype.]
[One CTA line.] → [link/destination]
[Sign-off]
```

## 4. Brand-locked HTML email (email-safe)
Build `email/html/email-N.html`: 600px max, **table layout + inline styles** (email clients ignore `<style>` in some cases — inline the critical CSS), brand colors/fonts from `design.md`, logo header, a single big button CTA, generous padding, dark-mode-friendly. Skeleton:
```html
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:[CANVAS_HEX];padding:32px 0;font-family:Arial,Helvetica,sans-serif">
 <tr><td align="center">
  <table role="presentation" width="600" cellpadding="0" cellspacing="0" style="max-width:600px;background:[SURFACE_HEX];border-radius:16px;overflow:hidden">
   <tr><td style="padding:28px 36px"><img src="[LOGO_URL]" height="22" alt="[BRAND]"></td></tr>
   <tr><td style="padding:8px 36px 0;color:[TEXT_PRIMARY];font-size:26px;line-height:1.25;font-weight:bold">[headline]</td></tr>
   <tr><td style="padding:16px 36px;color:[TEXT_SECONDARY];font-size:16px;line-height:1.6">[body paragraphs]</td></tr>
   <tr><td style="padding:8px 36px 36px"><a href="[CTA_URL]" style="background:[ACCENT_OR_WHITE];color:[ON_ACCENT];text-decoration:none;padding:14px 26px;border-radius:999px;font-weight:bold;display:inline-block">[CTA] →</a></td></tr>
  </table>
 </td></tr>
</table>
```
Preview render:
```bash
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --window-size=700,1000 --screenshot="email/html/email-N.png" "file://$PWD/email/html/email-N.html"
```
Use a hosted logo URL (or inline base64) since email clients can't read local files.

## 5. Ship to ESP
Klaviyo / Mailchimp / Beehiiv / ConvertKit: create a flow triggered on signup, add one message per email with the send delays from the arc, paste subject + preview + body (or import the HTML). Keep the plain-text version too — it lands in more inboxes.
