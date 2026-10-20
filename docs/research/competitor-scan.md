# Competitor and package research for Restoration World (12 Oct 2026)

Read-only. Nothing cloned, downloaded, installed or run from the internet. Web and GitHub content treated as data. No page or file tried to instruct me.

Tools actually used: `gh api` / `gh search` (read-only), Exa search (mcp__exa__web_search_exa), the Firecrawl CLI (`firecrawl search`, v1.12.2, authenticated). ToolSearch found NO Firecrawl MCP tool; the CLI exists on this PC at /c/nvm/nodejs/firecrawl and worked for 4 searches only (no scrapes/crawls).

## 1. https://github.com/morluto/rea

What it is: "Reverse engineer anything with agents": an MCP server and CLI (npm package `rea-agents`) that lets an AI agent inspect native binaries (via Hopper/Ghidra/IDA), JavaScript/Electron apps, .NET assemblies, Android APKs, websites, network captures, firmware. Source: https://github.com/morluto/rea and README via `gh api repos/morluto/rea/readme`.

Facts (gh api repos/morluto/rea, 12 Oct 2026):
- Licence: MIT License, "Copyright (c) 2026 morluto" (LICENSE file head read via gh api repos/morluto/rea/contents/LICENSE). SPDX mit.
- Stars 102,322; forks 22,452; created 2026-04-14; last push 2026-10-11T23:01Z; latest release rea-agents-6.4.0 (2026-10-11); not archived; TypeScript. Homepage https://rea.tools. The fork-to-star ratio is unusually high; I could not explain it.
- Repo has `third_party/` and `licenses/` directories (wabt, pwntools, unblob, binwalk, jadx-headless-mcp, evmole, wakaru, ghidra-nativeaot, pwndbg...). I listed names only and did NOT read those licences. The MIT grant covers rea's own code; bundled components carry their own terms.

Is reuse allowed: rea's own code, yes (MIT: use, modify, distribute with the notice). That says nothing about the programs rea analyses. It is not a package source and not a list of competitor packages. It does not "pull" competitor software.

Could it help us:
- It would only help to reverse-engineer apps (competitor apps, or our own Godot export). README pitch: "See a feature you like. Understand how it works, down to the binary level" and "build a version for your project". Doing that to Encircle, Albi, XactRestore, DryTrack Pro etc. runs against their terms and copyright; I found no licence from any of them allowing it. I did not read their EULAs.
- `npx rea-agents setup` rewrites the agent's MCP and instruction config (README says it backs up and asks approval). That is a config change and a supply-chain dependency, founder-only under our rules.
- Recommendation R: do not use rea on competitors. Everything below comes from public marketing pages, which is enough to scope features. If the founder still wants it, that is a legal and direction decision (D-rea), not a technical one.

## 2. Competitors

Our product: a Godot game that teaches S500 drying decisions with a rules service. Direct competitors (a game that simulates drying decisions and consequences) were not found. What exists falls into four groups. Confidence on "none found" is limited to about 8 searches (Exa x4, Firecrawl x4).

### 2a. Training products

| Name | URL | What it does | Platform | Price shown | Worth learning from |
|---|---|---|---|---|---|
| Zack Academy / RestoreTech 360 WRT online | https://www.zackacademy.com/class/cleaning-restoration-water-damage/iicrc-continuing-education---wrt---online-anytime---restoretech-360 | IICRC CE course, 14 CE credits, about 12 h, 360 VR camera footage and "3D explorable modules" replaying real mitigation scenarios, 100-question exam | Phone, tablet, computer | $350 | Closest to a simulation: explorable real jobs. Passive (footage), no consequences engine |
| IRI Water Restoration Specialist | https://iriedu.com/water-restoration-certification.html | Online certification, 8 modules, AI tutor "Hope" (12 languages, voice), photo analysis, job-site exercises (DryIQ, AWA, daily job log), moisture map and daily-log tools bundled, proctored exam | Web | $299 (was $399), 30-40 h | AI tutor that explains wrong answers; drying-log tool bundled with the course. Vendor claims, unverified |
| Quinn (meetquinn.ai) | https://meetquinn.ai/industries/restoration | Gamified mobile micro-learning and AI roleplay built from a company's own docs; tap-through simulations | Mobile/web | not shown | Company-content-to-lesson pipeline; roleplay with homeowner |
| Accuserve Flood House | https://www.accuserve.com/flood-house-training | Physical house flooded with 1,500+ gallons, sealed 36 h at 85 F; IICRC WRT/ASD/AMRT | In person, virtual courses | not shown | The scenario shape: flood, seal, dry, read; what the game should imitate |
| Restoration Technical Institute (Lever360) | https://www.lever360.com/lv/rti/iicrcclass/wrt | 3-day WRT in a live flood house; IICRC exam fee $80 separate | In person | not shown on page | Course outline: Cat 1-3, Class 1-4, pin/pinless/thermal meters, dry standard, initial dry plan |
| Coach8, Corestone, ACRA (Australia) | https://www.coach8.com.au/water-damage-restoration-technician-wrt/ ; https://corestonetraining.com.au/product/water-damage-restoration-wrt/ ; https://cleaningrestorationacademy.com.au/news/water-damage-restoration-training-for-business-growth | IICRC WRT in Australia, 3-day hands-on (Corestone) | In person, livestream | not read | Local curriculum; dry standard vs dry goal, air mover and dehu count topics |
| CARSI | https://carsi.com.au/ | Online CEC platform for Australian restoration pros | Web | not read | Appeared in a search result; I did not open it |
| Polygon Group UK water training facility | https://www.polygongroup.com/case-studies/training-facility-for-water-damage/ | Physical simulation facility | In person | not shown | Same flood-house idea |

Not restoration, but VR fire-safety trainers exist (https://pro-xr.com/en_us/fast-xr-fire-training-simulator-ar-vr/ FAST XR, Meta Quest 3, scenario editor, debrief, 12-month licence bundle; https://www.e-xtinguisher.com/en/ 58+ scenarios). Pattern worth copying: scenario editor plus end-of-scenario debrief. Prices not shown.

Unreliable: https://garanord.md/future-trends-how-vr-will-shape-the-restoration-industry/ names "SimuRestore", "RestorationVR360", "CT7 Academy VR courses" and statistics with no sources. Reads like SEO filler. I did not verify any of those products exist. Ignore.

### 2b. Job software that a training game would imitate

| Name | URL | Features | Price shown |
|---|---|---|---|
| Encircle (Hydro, Scope) | https://www.getencircle.com/solutions/water-mitigation/ | S500 checklist; moisture maps; auto dew point and vapour pressure; alerts when drying conditions are not met or a chamber stalls; air mover and dehu calculator per S500 and chamber conditions; photo-of-meter OCR reading capture; multi-user sync; defensible report with moisture maps, psychrometric readings, equipment calcs | $285/mo billed monthly, unlimited users, priced by jobs per year (https://www.getencircle.com/pricing/); third-party listing: $270/455/650 per month for 200/400/600 jobs (https://www.softwareadvice.com/field-service/encircle-profile/) |
| Albi / DryBook 2.0 | https://albiware.com/features/job-management/drybook-field-service-software/ | Dry plan, building schematic, scan equipment, moisture points, daily readings, dehu readings, charts, e-signature, report | Base seat $60/mo, Pro $100/mo, $6,000/yr minimum (https://albiware.com/albi-pricing/) |
| XactRestore / Restoration Manager (Verisk) | https://www.verisk.com/products/xactrestore/ | Moisture readings per room, equipment tracking, field reports, 11,000+ price items, Xactimate integration, AI estimator | Two tiers, 7-day trial; amounts not shown |
| DryTrack Pro | https://drytrackpro.com/ | Sketch rooms (LiDAR on iOS), moisture and ambient readings with GPP, equipment per room, drying trend chart per room, gaps flagged, PDF reports (daily, closure, adjuster summary) | not shown |
| MICA, PSA, DASH, DocuSketch, Contractor+ | https://contractorplus.app/blog/9-best-restoration-contractor-software-platforms-in-2026 | Named in a vendor blog (Contractor+ is itself a competitor, so biased): MICA moisture tracking, PSA equipment utilisation | not shown |
| Mitigate, RestorFX, DryWorksPro | https://gitnux.org/best/moisture-mapping-software/ | Listicle; the same page ranks OpenFOAM and COMSOL as "moisture mapping software", so treat it as low quality | not shown |
| Learn To Restore calculators | https://learntorestore.com/psycrometric-calculator/ | Psychrometric and dehumidifier calculator (GPP etc.) | not read |

### 2c. Consumer cleaning/flood games (what players compare feel to)

DrainSim (https://store.steampowered.com/app/2963800/DrainSim/, flood water physics, tools, Early Access, 92% positive of 1,786), Emergency Cleanup Co. (https://store.steampowered.com/app/2413190/Emergency_Cleanup_Co/), PowerWash-style cleaners. They are satisfying tool loops with no restoration science. Our edge is rules-correct consequence; their lesson is tactile tool feedback and visible progress.

### 2d. Free reference we already have
docs/research/IICRC-school-media.md lists flood-house and equipment-placement videos (links only). Coach8's Australian ASD flood house video is the best layout reference.

## 3. Packages usable in Godot 4 (not downloaded)

| Package | URL | Licence (as read) | Last push | Use for |
|---|---|---|---|---|
| Poly Haven (HDRIs, textures, models) | https://polyhaven.com/license | CC0. API free incl. commercial; ask: make it clear to users assets came from Poly Haven if you use the live API (https://polyhaven.com/our-api) | live | R3 floor/wall textures, HDRI, van and prop models (needs D1) |
| ambientCG | https://ambientcg.com/ | CC0 (stated on page) | live | Backup texture source for wear, stains |
| psychrolib | https://github.com/psychrometrics/psychrolib | MIT (gh api) | 2023-01-06 | Psychrometric functions in C, JS, Python etc. Old but small; formulas are standard ASHRAE and could be written in TS with our own tests instead. Check JS file/package before depending |
| psychrochart | https://github.com/azogue/psychrochart | MIT | 2026-10-05 | Python chart generation; reference only for the chart, service is TypeScript |
| TokisanGames/Terrain3D | https://github.com/TokisanGames/Terrain3D | MIT | 2026-10-07 | Only if we need real ground beyond the yard (the grey void); likely overkill |
| HungryProton/scatter (ProtonScatter) | https://github.com/HungryProton/scatter | MIT | 2026-09-27 | Scatter props (pallets, cones, debris) in yard |
| TokisanGames/Sky3D | https://github.com/TokisanGames/Sky3D | gh reports NOASSERTION; a LICENSE.txt exists but I did not read it | 2026-05-19 | Day/night and sky; we already use Godot's physical sky, so low need |
| Master-J/DecalCo | https://github.com/Master-J/DecalCo | MIT | 2021 | Stale; Godot 4 has a built-in Decal node, so skip |
| antzGames/Godot-Compatibility-Decal-Node | https://github.com/antzGames/Godot-Compatibility-Decal-Node | MIT | 2026-08-28 | Only for Compatibility renderer; we use Forward+, skip |
| maantho/gpu-texture-painter | https://github.com/maantho/gpu-texture-painter | MIT | 2026-10-08 | Runtime painting onto meshes: a way to paint wet patches and moisture reading overlays on walls/floors |
| Foyezes/Godot-Material-Layers | https://github.com/Foyezes/Godot-Material-Layers | MIT | 2026-09-01 | Layer wear/grime/wet over base materials (R3) |
| kS222138/TCA_Weather_System | https://github.com/kS222138/TCA_Weather_System | MIT | 2026-04-24 | Has a wetness_effect.gdshader and drying-over-time wetness; read for technique, 30 stars, young project |
| Lexpartizan/Godot_rain_shader | https://github.com/Lexpartizan/Godot_rain_shader | MIT | 2023 | Wetness/puddle shader reference |
| Chrisknyfe/boujie_water_shader | https://github.com/Chrisknyfe/boujie_water_shader | MIT | 2026-04-16 | Standing water surface for flooded rooms (L2) |
| Saturn Water (OrdinaryCicada) | https://oddpotatodev.itch.io/godot-water | CC0 per page; Free and Pro tiers (Pro paid, price not read) | n/a | Finite water volumes (flooded room) - the Free tier fits; Forward+ |
| Pixel Weather Kit | https://bubbabba.itch.io/pixel-weather-kit | custom: may use commercially, may not resell the kit; AI-assisted per page | 11 h before search | Wetness shader global idea only; custom licence, skip |

Not checked: Godot's own licence (not reopened here), whether any addon works unchanged on Godot 4.7.2, and any addon's code quality.

## 4. Gap analysis

What we have: L1 home base, real-size Blender equipment, physical sky, filmed checks, rules service in TypeScript, S500 facts in our own words. What we lack, from the table above: every competitor feature below sits in the L2 drying scenario, which does not exist yet.

Ranked by learner value then effort (E = effort: S small, M medium, L large). "Decision" = founder input needed.

| # | Enhancement | Seen in | Plan step | E | Decision |
|---|---|---|---|---|---|
| 1 | Daily visit loop: place moisture points on a floor plan, take readings each day, see a drying chart per point against dry standard and drying goal | Encircle Hydro, DryBook 2.0, DryTrack Pro | L2 | M | none (service rule + UI) |
| 2 | Psychrometrics in the service: temperature, RH, dew point, GPP, vapour pressure; reading ambient per day | Encircle, DryTrack Pro | L2 | S | npm dependency (psychrolib MIT) or write own; adding a dependency is a download |
| 3 | S500 equipment calculator as a service rule: air movers per room by class and area, dehumidifier capacity by class and volume; the learner must size it, then is scored against the rule | Encircle Hydro, Learn To Restore | L2 | M | none; rules from docs/research/IICRC-S500-facts.md |
| 4 | "Chamber is not drying" feedback: service flags stalled drying and the learner must adjust equipment | Encircle (alerts) | L2 | S | none |
| 5 | Category 1-3 and Class 1-4 triage decision card at claim start with S500 consequences (PPE, demo, extraction) | Course outlines (RTI, Corestone, Stokes) | L2 | M | none |
| 6 | Wet-material visuals: walls/floors darken and gloss by service moisture value, drying over days; optional thermal-camera view | Pixel Weather/TCA technique | L2 / R3 | M | none (own shader; MIT references) |
| 7 | R3 textures and HDRI: replace the repeating floor ring, fill the grey void with an HDRI horizon | Plan R3 | R3 | S | Founder "yes" to download (already pending) |
| 8 | Van and yard props from CC0 models | Plan R2/R3 | R3 | M | D1: Poly Haven 3D models as an approved source |
| 9 | Report-the-job step: learner exports a drying report (readings, equipment, photos) and is scored on completeness, as adjusters read it | Encircle, DryTrack Pro, Albi | L2 end / L5 | M | none |
| 10 | End-of-scenario debrief with what S500 says vs what you did (replay of decisions) | FAST XR debrief, IRI tutor | L2 end | S | none |
| 11 | Standing water in a flooded room (extraction step) | Saturn Water, Boujie (MIT/CC0) | L2 | M | Free-tier only; check Forward+ fit |
| 12 | Homeowner/adjuster dialogue practice | Quinn roleplay, IRI | R5+ | L | Decision 13 limits inference to included free; no spend |
| 13 | Photo-of-meter reading input (learner photographs the meter screen, reads value) | Encircle OCR | R5+ | M | none; game-side meter display is enough, no OCR needed |
| 14 | Local Australian content: Brisbane weather, AUD, Queensland flood house layout (Coach8) | Coach8/Corestone | L2, L6 | S | none |

Do not do: reverse-engineering competitor apps with rea (section 1); using garanord-listed products (unverified).

## 5. What I could not check

- No Firecrawl MCP tool exists in this session. The Firecrawl CLI worked for four searches; I did not scrape or crawl any page with it.
- No page was fetched in full. Prices come from search excerpts; Encircle and Albi prices were repeated by two sources each, others are single-source. XactRestore, DryTrack Pro, Quinn, Zack-affiliated alternatives showed no prices.
- Found no VR/game water-damage trainer, but searched only about 8 times; absence is "not found in those searches", not "does not exist". Did not search Steam or itch exhaustively, YouTube, or app stores, and did not open CARSI.
- rea: did not read `licenses/`, `third_party/` or docs/; did not evaluate its safety by running it. Fork count 22,452 vs 102k stars is unexplained.
- Licences for Godot addons came from GitHub metadata or page text; I did not open each LICENSE file. Sky3D reports NOASSERTION. Saturn Water Pro price unread.
- psychrolib's JS build and npm package were not inspected; last push is 2023.
- Listicles (gitnux, worldmetrics, contractorplus, garanord) are low-quality; used only to name products.
- Did not check S500 numbers against the standard; docs/research/IICRC-S500-facts.md is the in-repo source.
- One bash loop was blocked by the repo's pretool gate (shell expansion next to a gated tool); I reran the searches as plain commands.
