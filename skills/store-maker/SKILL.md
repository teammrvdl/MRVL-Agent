---
name: store-maker
description: Build a brand-new Shopify store from zero — new brand, new market/language/currency, catalogue cloned from a supplier site, theme, policies, pages, nav, channels, marketing stack, launch checklist and handoff into the listing/CS skills. Use whenever the owner says "maak een nieuwe store voor [niche/land]", "bouw een shop", "zet [merk] op in Shopify" or "store maker". For turning an EXISTING store into a new market use `store-relaunch` instead.
---

# Store maker (new Shopify store from zero)

Counterpart of `store-relaunch`: that one strips an old brand out of an existing store; this one builds a store that has nothing in it yet. Same subsystems, different order — here the risk is not "old stuff hiding somewhere" but "something never got created at all". Every phase ends with a verification query, never with "I called the mutation".

Sibling skills to load when you reach them (do not duplicate their rules here):
`trend-radar` / `googletrends` (what to sell) · `product-listing` + `listing-onmodel-photos` (photos) · `listing-copy` (copy + every product field) · `listing-qc` (before DRAFT-ready) · `store-relaunch` §1–§3 (supplier scrape, classify() bug, collection/metaobject gotchas) · `cs-draft-reply` (CS agent onboarding at the end).

## 0. Intake — get these before touching anything
Ask in ONE message, then wait. Never fill a gap with a guess.
1. **Niche + category** (e.g. womenswear maxi dresses, menswear, cosmetics). If undecided: run `trend-radar` / `brand-radar` first and propose 2–3 options with data.
2. **Market**: country, language, currency, timezone. One market at launch; more markets later via Shopify Markets.
3. **Brand name** + whether a **domain** exists. Trademark + domain availability must be checked BEFORE building (open finding from the Sep 2026 cosmetics prep: name and domain were never checked). Report the check, don't decide it.
4. **Supplier source** (Shopify site, Temu/1688, sheet) and price band / target margin.
5. **Legal entity** for policies (company name, number, registered address, business email, phone). Real documents only — see §6. If they don't exist yet, build everything else and leave the policy placeholders flagged as `[[OWNER: ...]]`.
6. **Who creates the store**: the owner creates the Shopify account/store and installs the custom app himself (the Sep 2026 handoff note: "nieuwe store moet de eigenaar zelf aanmaken"). You get the domain + app credentials afterwards.
7. **Category compliance**: fashion = nothing extra. Cosmetics/food/supplements/toys = regulated (EU cosmetics need a CPNP notification + Responsible Person, GTIN/EAN per SKU, ingredient lists). Flag as a launch blocker; don't build a compliant-looking store around a non-compliant catalogue.

## 1. Store connection + settings (day 0)
- Owner creates the store + a **custom app**. Scopes to request in one go, so you don't re-auth mid-build: `write_products, write_inventory, write_publications, write_content, write_online_store_navigation, write_themes, read_markets, write_metaobjects, write_metaobject_definitions, read_locations, write_shipping, read_orders`. Missing `write_content` = pages queries return nothing (not "no pages"); missing `write_publications` = products stay invisible on channels.
- Credentials go into an env file via the getpass pattern (`/home/mrvl/set_shopify_cleonoire.sh` style → `/home/mrvl/.<brand>_shopify.env`, readable by user mrvl). Client-credentials → `POST /admin/oauth/access_token` → Admin GraphQL `2025-01`. Never paste secrets in chat, logs or git.
- Set shop basics through admin (owner) or `shopUpdate`: store name, contact email on the **brand domain** (not gmail — GMC rejects it), sender email, currency, timezone, unit system, store address (full format: street+number, city, province, postal code, country).
- Verify: `shop{ name currencyCode ianaTimezone contactEmail billingAddress{...} }`.

## 2. Brand + design tokens
- Write a short `design.md` for the store BEFORE any theme or image work: 3-word aesthetic, palette (bg / surface / text / accent / sale colour), one type family + scale, button style, image ratios (product 9:11 = 1080×1320 per house rule; hero desktop 16:9 + mobile 4:5), tone of voice in the market language.
- Logo + hero via Higgsfield: generate the still (`gpt_image_2_5`/`flare` follow "no text, no logo, no wordmark, no typography anywhere" far more reliably than `soul_2`), view it before use, never ship an image with baked-in garbled text. Store assets in `/home/mrvl/<brand>-theme/assets-generated/`.
- Structural reference for a fashion store: `/home/mrvl/heyylola-theme/princesspolly-rebuild-prompt.md` (layout/behaviour only — the brand's own name, copy and photos).

## 3. Theme
- Start from Shopify **Horizon** (`git clone https://github.com/Shopify/horizon.git /home/mrvl/<brand>-theme`) or Dawn; push with Shopify CLI (`shopify theme push --unpublished`, then publish after §9). Keep the repo — every later fix is a diff, not an admin click.
- Apply `design.md` through `config/settings_data.json` (colour schemes, fonts) — not by editing individual sections. One rogue `background_color`/`color_scheme` override in a section JSON is the usual cause of a mismatched block later.
- Homepage minimum: announcement bar · hero (desktop + mobile image, whole banner one link) · featured collection slider fed by the **New in** collection (§4) · category grid (one tile per top-level collection) · trust strip (shipping / returns / payment) · about block · footer with ALL policies + contact + about + track-order + company name.
- Hero sections have no focal-point setting: if a model's head crops on mobile, reduce the section `height`, don't rebuild.
- Locale: set the theme's default locale to the market language and remove other published locales; check `locales/<lang>.default.json` exists.

## 4. Catalogue structure FIRST, products second
Order matters — products created before the metaobjects/collections exist need a second pass.
1. **Metaobjects**: check `metaobjectDefinitionByType(type:"shopify--size")`, `shopify--color-pattern`, `shopify--shoe-size` exist (new stores usually have the definitions, not the entries). Create colour entries with ALL required fields (`color_taxonomy_reference` list + `pattern_taxonomy_reference` single) or you get "Base color/pattern can't be blank". Sizes S–XL (+ shoe sizes if footwear); non-standard sizes (6XL) → "Other" taxonomy value.
2. **Collections**: a NEW store has none, so creating them is part of this job — this is the one place where the "never auto-create collections" rule for Cléo/Maison does NOT apply. Propose the set (typically 5 category collections + **New in**), get a yes, create once, record the GIDs. Curated "New in" is a slider source, not a category — every product goes in its category AND in New in.
3. **Nav**: `menuUpdate` on `main-menu` and `footer` — titles in the market language, items pointing at the new collection/page handles. No item may point at a supplier domain or an absolute URL.
4. **Products**: clone from the supplier (`store-relaunch` §1 — `/products/<handle>.json` + sitemap for full discovery; strip `?` query strings from image URLs or Shopify silently drops them). Classify with the ensemble/veste-before-jean ordering fix (`store-relaunch` §2). Build every field per `listing-copy` (titles ≤75, SEO title ≤65, handle ≤65, meta ≤115, Colour option before Size, linked metafields with GIDs fetched live, taxonomy category, target-gender/age-group). Supplier brand name never leaks into title/SEO/body/alt text.
5. **Photos**: source photos cleaned via `listing-scrape-photos`, on-model sets via `product-listing` (9:11, colour 1 = front·side·back, extra colours front only, whole product visible). Variant hero = that colour's front shot (`productVariantAppendMedia`).
6. Status stays **DRAFT** until §9. Inventory `tracked=true`, 200/SKU, price ≈ market comparables (check 3 competitors in the market, not the supplier's price × a guess).
7. Audit after the batch: every product → title vs collection membership, image count > 0, both options present, category set. Fix mismatches before moving on.

## 5. Commerce settings (owner in admin, you verify)
- **Payments**: Shopify Payments (+ PayPal, Klarna/Afterpay where the market expects it). List the same methods on the payment/FAQ page as checkout actually shows.
- **Shipping**: one general profile, rates for the market, free-shipping threshold matching the announcement bar. Delivery-time promise = what the supplier really does + 2 days, stated the same everywhere (announcement bar, shipping policy, FAQ, product page).
- **Taxes**: VAT included in prices for EU/UK; check `shop.taxesIncluded`.
- **Markets**: one primary market; don't enable extra countries with wrong currencies at launch.
- **Checkout**: phone optional, marketing consent opt-in per market law, order status page = the branded one.

## 6. Legal + business identity — never invent
- Brand name (customer-facing) ≠ legal entity (Terms/Privacy/Legal notice) ≠ governing law (the target market's consumer law, even if the entity is elsewhere). Keep the three straight in every policy.
- Company number, address, phone, email: from documents the owner gives (Companies House/KvK PDFs in a Drive folder are a legitimate source). Missing postal code/province = look it up, don't omit. No documents yet → `[[OWNER: company name]]` placeholders and a blocker line in the handoff.
- The **6 native policies** (`shopPolicyUpdate(shopPolicy:{type, body})` — takes `type`, not `id`): refund, privacy, terms, shipping, contact info, legal notice. Draft in the market language, publish, then verify `shop.shopPolicies{ type body }` actually changed.
- **Custom pages** (`pageCreate`, needs `write_content`): Contact (form + email + hours), FAQ, About, Track order, Size guide. Every legal page links to Contact.
- Cosmetics/regulated categories: policies don't fix compliance — see §0.7.

## 7. GMC-readiness (do it now, not after the first disapproval)
Business email on brand domain · full address format · local phone recommended (not required) · customer-service hours stated · payment methods listed = checkout · footer has all 6 policies + contact + about + track-order + company name · no fake trust badges, no hard-coded review counts (competitor finding: 8,078 fake reviews in a theme = instant GMC risk) · every product has GTIN if the category requires it, otherwise `identifier_exists=false` in the feed · product images without text overlays.

## 8. Marketing + tracking stack
- **Domain**: connect the brand domain, primary domain = `www.` or apex (pick one), SSL active, old preview domain redirects. Sender domain authenticated (SPF/DKIM) for Shopify Email and Klaviyo.
- **Klaviyo**: create the account/list, connect the Shopify integration, one signup form (welcome discount), welcome flow + abandoned checkout flow, sending domain verified. Klaviyo's customer agent is NOT available on the current account — don't plan around it.
- **Pixels**: Meta pixel + CAPI via the Facebook & Instagram channel, GA4 via Google & YouTube channel, GMC feed via the same channel. Verify events fire on a test add-to-cart before launch.
- **Channels**: `publications{ nodes{ id name } }` → Online Store, Shop, POS; every ACTIVE product published to all with `publishablePublish` (or REST `published_scope:"global"` when the scope is missing).

## 9. Launch checklist (all must pass — then ACTIVE + theme publish)
- [ ] Test order end-to-end with a 100% discount code, then cancel/refund it; order confirmation mail arrives from the brand sender.
- [ ] Every product: ≥1 image per colour, variant image colour-matched, price + compare-at sane, inventory > 0, category + collections set, DRAFT→ACTIVE only for the launch set (list 5–7 weeks ahead per house rule).
- [ ] Grep the whole theme (all themes, `.json` + `.liquid`, skip `locales/`), products, collections, pages, policies, menus and redirects for: supplier brand name, supplier domain, `lorem`, `TODO`, `[[OWNER`, the wrong language's common words. **0 hits is the completion signal.**
- [ ] Policies live (query them), pages linked in footer, nav has no dead links, 404 page branded, favicon set, social share image set.
- [ ] Mobile pass on homepage / collection / product / cart / checkout — head not cropped in hero, whole product visible in cards.
- [ ] Payments + shipping rates show correctly for a test address in the market.
- [ ] Pixels/GA4/Klaviyo events verified; GMC feed submitted; domain + SSL live.

## 10. Handoff — make the other skills work for this store
Without this, the next listing or CS session starts from zero.
1. Add the store to `listing-copy`'s per-store section: language rules for titles/handles, app client id, env file name, collection GIDs (category + New in), colour/size metaobject GIDs, "New in" handle.
2. Add the store to `mrvl-listing.md` (store list) and `trend-radar` (market).
3. Save the theme repo path and `design.md` location; commit the theme repo.
4. CS: onboard the store into the CS pipeline per the CS-agent setup (mailbox, policies as knowledge, returns flow, Slack triage channel). Human-in-the-loop stays: never auto-send customer mail.
5. Write the owner a one-screen summary: what's live, what's DRAFT, open blockers (legal docs, compliance, credits), and the three admin actions only they can do (payments, domain DNS, app installs).
