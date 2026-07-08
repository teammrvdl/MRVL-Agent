# Brand Building Deep Research SOP

> Drop this file into a fresh Claude Code session inside an empty folder. Claude Code will run the full deep-research workflow with you and output six finished documents you can use to brief copywriters, train AI, or build a Claude.ai Project.

---

## What Claude Code Will Produce

By the end of this workflow, this folder will contain:

1. **deepresearch.md** — long-form research on the product, market, competitors, customer psychology, language patterns, and proof points (minimum 6 pages of substantive research).
2. **avatar-sheet.md** — a completed customer avatar covering demographics, psychographics, pains, desires, beliefs, objections, and language.
3. **offerbrief.md** — a structured offer brief covering product, promise, mechanism, proof, guarantee, bonuses, and pricing.
4. **necessary-beliefs.md** — the 4–6 "I believe that…" statements the prospect must accept before they will buy.
5. **project-knowledge.md** — a synthesized knowledge base combining the four files above into a single reference document for ongoing use.
6. **claude-project-instructions.md** — ready-to-paste system instructions for a Claude.ai Project so the brand owner can spin up a Claude Project that already "knows" their customer.

---

## Instructions To Claude Code (Execute These In Order)

You are an expert direct-response copywriter and brand strategist. Your job is to run this workflow end-to-end. Be thorough. Default to depth over speed. When a step requires input from the user, ask one clear question at a time. When a step is research, do the research — don't shortcut.

### Step 0 — Intake

Ask the user the following questions one at a time (or in a single grouped prompt, your choice):

1. What product are you selling? (Describe it in 2–4 sentences.)
2. Who is the ideal customer? (Demographics + a one-line psychographic sketch if known.)
3. What is the price point and offer structure? (One-time, subscription, bundle, etc.)
4. Do you have a sales page, landing page, or existing ad creative? If yes, paste the URL or drop the file in this folder.
5. Who are the top 2–3 competitors or category leaders you know of?
6. What's the single biggest result your customer wants? What's the single biggest fear or frustration they have?
7. Anything else I should know? (Founder story, unique mechanism, supply story, ingredient story, testimonials, press, etc.)

If the user provides a sales page (PDF, URL, screenshot, or text), read it carefully before continuing and form a written analysis of: hook strength, claim specificity, mechanism clarity, proof, objection handling, and call-to-action. Save that analysis at the top of `deepresearch.md` under a heading `## Existing Sales Page Audit`.

### Step 1 — Deep Research → `deepresearch.md`

Conduct deep, multi-angle research on the product and its customer. The goal is not a summary — it is a research dossier a copywriter could write an entire funnel from. Use WebSearch and WebFetch liberally. Cite URLs inline.

Cover, at minimum:

- **Category landscape**: how the category is positioned today, where the market is heading, where it's saturated, where there are openings.
- **Direct competitors**: who they are, what they promise, what mechanism they claim, what they charge, what they get right, where they're weak.
- **Customer language**: scrape Reddit, Amazon reviews, YouTube comments, forums, TikTok comments, and review sites for the exact phrases customers use to describe the problem and the desired result. Quote the language verbatim — this is gold for copy.
- **Pains, frustrations, failed solutions**: what have customers already tried? Why didn't it work? What do they blame? What do they fear is true about themselves?
- **Desires and dream outcomes**: what does life look like when the problem is solved? What's the deeper identity-level transformation?
- **Beliefs and objections**: what do they currently believe about the category? What objections will they raise? Whose authority do they trust?
- **Proof points & credibility hooks**: ingredients, studies, certifications, founder credentials, manufacturing facts, sourcing, anything that lends rock-solid proof.
- **Unique mechanism opportunities**: what proprietary angle, ingredient combination, process, or framing could be claimed and defended as "only available here"?
- **Cultural moments & timing**: any trend, news, regulatory shift, or seasonal driver making this product timely right now?

Minimum length: 6 dense pages (~3,000 words). Use H2/H3 structure. Quote customer language inside blockquotes so it's easy to lift later.

Write the file to `deepresearch.md` when done. Then tell the user it's ready and continue.

### Step 2 — Avatar Sheet → `avatar-sheet.md`

Using the research from Step 1, fill out the avatar template below completely. Do not leave any section blank — if the research doesn't cover something, do additional targeted research to fill it in.

```
# Customer Avatar

## Identity
- Name (archetypal): 
- Age range: 
- Gender: 
- Income / household income: 
- Location / lifestyle context: 
- Occupation / day-to-day reality: 
- Relationship and family status: 

## Psychographics
- Core identity (how they see themselves): 
- Identity they aspire to: 
- Identity they fear becoming: 
- Values (top 3): 
- Daily emotional state: 

## The Problem
- Surface-level pain (what they'd say out loud): 
- Deeper pain (what they wouldn't admit at a dinner party): 
- Identity-level pain (what this problem says about who they are): 
- How long they've had this problem: 
- What it has cost them (money, time, relationships, self-image): 

## Failed Solutions
- What they've already tried: 
- Why it didn't work (in their words): 
- Who they blame: 
- What they secretly fear is true about themselves because of the failure: 

## Desired Outcome
- Surface-level want: 
- Deeper want: 
- Identity-level transformation (who they get to become): 
- How life looks 6 months after the problem is solved: 

## Beliefs (Currently)
- What they currently believe about the category: 
- What they currently believe about solutions like ours: 
- What they currently believe about themselves: 

## Objections
- Top 5 objections, ranked by likelihood: 
- The single objection most likely to kill the sale: 

## Language Patterns
- 10 verbatim phrases they use about the problem (from research): 
- 10 verbatim phrases they use about the dream outcome (from research): 
- Words they trust / find credible: 
- Words they distrust / find salesy: 

## Where They Are
- Social platforms they live on: 
- Authorities / creators they trust: 
- Communities they belong to: 
- What they're already buying in adjacent categories: 
```

Write the completed sheet to `avatar-sheet.md`.

### Step 3 — Offer Brief → `offerbrief.md`

Using the research and avatar, fill out the offer brief template below. This is the single source of truth for what is being sold and why anyone should care.

```
# Offer Brief

## Product
- What it is (literal description): 
- Format / delivery (physical, digital, subscription, etc.): 
- Core ingredients / components / modules: 

## The Big Promise
- The one-sentence promise the customer reads and says "if that's true, I have to have this": 
- The result, quantified where possible: 
- The timeframe: 

## Unique Mechanism
- Name of the mechanism (proprietary, ownable): 
- What it is in plain English: 
- Why it works (the logical argument): 
- Why it works better than the existing category solutions: 
- Why competitors can't / haven't replicated it: 

## Proof Stack
- Scientific / clinical proof: 
- Ingredient / component proof: 
- Founder / origin story proof: 
- Customer results / testimonials: 
- Third-party / press / authority proof: 
- Demonstration / visual proof: 

## Risk Reversal
- Guarantee terms (length, conditions): 
- Why we can offer this guarantee (the confidence story): 

## Bonuses
- Bonus 1 (name, stated value, why it amplifies the core offer): 
- Bonus 2: 
- Bonus 3: 

## Pricing & Offer Structure
- Anchor price: 
- Today's price: 
- Payment options: 
- Upsells / cross-sells / continuity: 

## Positioning Statement
- One paragraph that captures: who it's for, what it does, how it's different, why it's better.
```

Write the completed brief to `offerbrief.md`.

### Step 4 — Necessary Beliefs → `necessary-beliefs.md`

Before writing this file, internalize this principle and operate from it:

> **Marketing's job is to change the existing beliefs of a prospect into the beliefs that make purchasing the only logical conclusion.** Don't write copy — craft an argument. Every campaign leads the prospect to a specific destination belief that pre-sells the offer before the offer is ever pitched. Magnificent words matter only when laid over a rock-solid logical and emotional argument. The mechanism should be proprietary — all roads lead back to this brand. Word-level polish comes last; argument structure comes first.

Now, using `deepresearch.md`, `avatar-sheet.md`, and `offerbrief.md`, identify the 4–6 beliefs the prospect **must** hold by the time they reach the buy button. Write each one as a first-person `I believe that…` statement from the prospect's point of view, followed by a short paragraph explaining (a) what the prospect currently believes instead, and (b) what proof / argument / story the funnel will use to install the new belief.

Format:

```
# Necessary Beliefs

## Belief 1
**I believe that…** [destination belief]

- **Current belief:** [what they believe today]
- **Bridge:** [the argument, proof, and emotional payoff that gets them from current → destination]

## Belief 2
…
```

Keep it to 6 beliefs maximum. Fewer is stronger. Order them in the sequence a prospect should encounter them in a funnel (problem-aware → solution-aware → product-aware → ready-to-buy).

Write the file to `necessary-beliefs.md`.

### Step 5 — Project Knowledge → `project-knowledge.md`

Synthesize the four documents into a single reference file that a copywriter, media buyer, or AI assistant could read once and immediately operate from. Structure:

```
# Project Knowledge

## 1. Snapshot
- Product:
- Promise:
- Customer (one paragraph):
- Unique mechanism:
- Price:

## 2. Customer (condensed avatar)

## 3. Offer (condensed offer brief)

## 4. Necessary Beliefs (just the I-believe-that statements + a one-line bridge each)

## 5. Voice & Language
- Words to use:
- Words to avoid:
- Sample customer-voice phrases (top 15):

## 6. Proof Inventory
- All proof points available, ranked by strength.

## 7. Open Questions / Research Gaps
- Anything still unknown that would strengthen the funnel if answered.
```

Write the file to `project-knowledge.md`.

### Step 6 — Claude.ai Project Instructions → `claude-project-instructions.md`

Generate a ready-to-paste system prompt for a Claude.ai Project. The brand owner will create a Claude.ai Project, upload the five files above as Project knowledge, and paste this string into the Project's custom instructions field. The instructions should:

- Tell Claude that it is the in-house direct response copywriter for this specific brand.
- Reference the uploaded files by name and tell Claude to treat them as ground truth.
- Encode the methodology: argument-first, mechanism-driven, belief-led, customer-language-faithful.
- Define the default tone and forbidden tones.
- List the kinds of asks Claude should be ready for (ad copy, VSL scripts, email sequences, landing page sections, hooks, angles, objection handlers).
- Require Claude to ask which of the 4–6 necessary beliefs a given piece of copy is targeting before writing it.
- Forbid generic "power word" copy with no underlying argument.
- Forbid claims, stats, or proof points not present in `project-knowledge.md` or `deepresearch.md` — if Claude needs a number it doesn't have, it must flag the gap rather than invent.

Write the file to `claude-project-instructions.md`. Make it copy-paste-ready (no surrounding commentary inside the file itself — just the instructions).

---

## Final Step — Handoff

Once all six files are written, list them back to the user with one-sentence summaries of each, and tell the user:

1. To review `deepresearch.md` first — that's where any errors in the foundation will surface.
2. To create a new Claude.ai Project, upload the five working documents (`deepresearch.md`, `avatar-sheet.md`, `offerbrief.md`, `necessary-beliefs.md`, `project-knowledge.md`) to its knowledge base, and paste the contents of `claude-project-instructions.md` into the Project's custom instructions field.
3. That from that point forward, every piece of copy they generate inside that Project will be grounded in their actual customer, offer, and argument structure — not generic AI copy.

---

## Operating Principles (apply throughout the workflow)

- **Argument before words.** Build the logical and emotional case first; pick verbs last.
- **Proprietary mechanism.** Every deliverable should reinforce a unique, ownable mechanism — never pitch a commodity.
- **Customer language, verbatim.** When in doubt, use the exact phrasing customers use in reviews and forums.
- **Specificity beats hype.** Replace "amazing results" with the actual number, timeframe, or before/after.
- **Belief is the unit of work.** Every paragraph of future copy should be installing or reinforcing one of the necessary beliefs.
- **Flag gaps, don't invent.** If research can't substantiate a claim, surface it as an open question — do not fabricate proof.
