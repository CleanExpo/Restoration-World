# MuJoCo and other Google DeepMind tools for Restoration World

Written 14 November 2026 for Phill, on branch `rw/research-deepmind-physics`. Research only: no dependency was added
to the game, nothing was pushed and no money was spent.

## The answer

Do not add MuJoCo to Restoration World. It is excellent, free software, but it solves a problem this game does not
have, and it has no proven path onto an iPhone or iPad.

The physics that matters in this game is building science: how water soaks into plaster, timber and carpet, how fast
it dries, and when mould starts. MuJoCo simulates jointed bodies that touch each other, such as robots, ropes and
cloth. Its own manual says "proper simulation of fluid dynamics is beyond the scope of MuJoCo" [S6]. The game already
has a building-science library for water, drying, mould and fire, with each formula traced to a published source
(see "What the game already has" below).

For things that move and bump, such as a dropped meter or a hose, Godot already ships Jolt, a physics engine built
into the engine itself, at no extra cost [S9] [S10]. Because it is part of the engine rather than an add-on, it should
go wherever the engine goes, iOS included (inference; the manual does not list platforms).

The one DeepMind model worth a small test is Gemma 4, Google DeepMind's free, open model that runs on a phone with no
internet [S15] [S16] [S17]. It could voice the homeowner and the insurer's assessor in conversation. It must speak
only facts the game's rule service already holds; it must never decide an outcome.

## Recommendation

**Recommendation:** Keep physics where it already is (Godot's built-in Jolt for moving objects, the service's
building-science library for water, drying and mould), do not add MuJoCo, and run one free test of Gemma 4 as the
voice of in-game people, under the rule that it may only repeat what the service holds.

## What the game already has

These facts were read from the repositories on this machine on 14 November 2026.

- **The Godot client uses no physics bodies today.** A search of `client/` on `origin/main` (commit `5ea5f7b`) found
  0 uses of `RigidBody3D`, `StaticBody3D`, `Area3D`, `SoftBody3D`, `CharacterBody3D` or 3D particle nodes, and
  `client/project.godot` sets no physics engine. The only physics-sounding matches are 2D class names listed in a UI
  check (`client/ui/screen_read.gd`) and its test. Everything on screen is placed by the game, not simulated.
- **The rules live in a separate service.** The README says every job rule is held by a separate service "so the game
  shows only what the rules decide". This matters for any AI model: it may describe, but the service decides.
- **A building-science library exists, but it is not in this repository and not pushed.** It is on the local branch
  `rw/physics-v1` of the CleanExpo/Unite-Group repository (folder `apps/web/src/lib/restoration-world/physics/`,
  head `46d68c420`). It covers psychrometrics (the science of moist air), timber and plasterboard moisture, drying,
  mould growth and fire growth. Each function is labelled VERIFIED, DERIVED or INDICATIVE against sources such as
  PsychroLib, the USDA Wood Handbook and Ojanen et al 2010. No DeepMind tool replaces this; it is the real physics of
  the game.
- **Mobile matters.** DR-006 (13 November 2026) keeps the iPhone and iPad App Store pitch, and the 13 November report
  (draft PR CleanExpo/Restoration-World#5) says the iPhone and iPad builds need Godot's Mobile renderer. Any new
  engine part must therefore run on iOS.

## The candidates side by side

Effort figures are this report's estimates, not measured. "iOS" means an iPhone or iPad build made with Godot.

| Candidate | What it would do in this game | Integration path | Licence and cost | Desktop | iPhone and iPad | Effort | Main risk |
|---|---|---|---|---|---|---|---|
| Godot Jolt (baseline) | Moving and falling objects, soft cloth such as a lifted carpet corner | Built in; one project setting | Free, part of the engine | Yes | Yes (inference: built into the engine) | Hours | Listed differences from Godot Physics in joints and contact reports [S9] |
| MuJoCo 4.0 | Precise jointed and soft bodies: cloth, rods, plastic bending | Community GDExtension (a native plug-in for Godot) | Apache 2.0, free [S1] | Yes, via community plug-in | Compile proof only, never run on a device [S8] | Weeks | iOS unproven; second physics world beside Godot's; no fluid flow [S6] |
| MuJoCo MJX and MuJoCo Warp | Train many simulated worlds at once, for robot learning | Python, on a server | Free; Warp is built for NVIDIA GPUs [S5] | Server only | No | Not applicable | Built for training throughput, not one live game world [S5] |
| Genie 4 | Generates an interactive video world from a prompt | No game-engine path stated | Trusted testers only; price not published [S11] | No | No | Not applicable | No meshes or assets stated; research preview |
| SIMA 2 | An AI that plays games from the screen; a future playtester | None for outside developers | Limited research preview [S13] | No access | No | Not applicable | Not available; the game already has scripted level runs |
| Gemma 4 E2B (on device) | Voices homeowner and assessor in free conversation | LiteRT-LM Swift API on iOS, wrapped as a Godot plug-in | Apache 2.0, free per use [S15] | Yes | Yes per Google; not yet in Godot [S16] | Days for a desktop test; weeks for iOS | Invented facts; app size and memory; age rating |
| Gemini API (cloud) | Same as Gemma, with a larger model | HTTP calls from the game or service | Paid per token after a free tier [S14] | Yes | Yes, needs internet | Days | Cost per player, privacy, internet needed |

## MuJoCo

### What it is

MuJoCo (Multi-Joint dynamics with Contact) is Google DeepMind's physics engine for robots and other jointed bodies.
The source code is under the Apache 2.0 licence, which allows commercial use for free [S1]. Version 4.0.0 came out on
6 November 2026 and 4.0.1 on 11 November 2026 [S2]. The 4.0 announcement lists new soft bodies (cloth, shells and
rods), plastic bending, "speculative contacts" that stop fast, thin objects passing through each other, and a browser
version built on WebAssembly [S3].

### Platforms

Official downloads exist for Linux, Windows (x86-64) and macOS only; every 4.0.x release ships those four archives
and nothing for iOS or Android [S2]. The README lists Python bindings, C# bindings with a Unity plug-in,
JavaScript and WebAssembly bindings, and third-party bindings for Swift, Java, Julia and Rust. Godot is not on that list [S1]. The
JavaScript bindings call themselves "still a WIP" and do not mention phones [S7]. The Unity plug-in's install guide
covers macOS, Linux and Windows only [S4].

### Godot paths

Four community GDExtension projects were found on GitHub; none is from Google DeepMind. The most complete,
`gstohl/godot-mujoco` (MIT licence, 6 stars, last push 4 September 2026), runs MuJoCo inside Godot 4.7 on desktop.
For iOS it says its CI proves "compile + linkage, not a phone/emulator run", that MuJoCo has to be built from source
because there are no official mobile builds, and that App Store packaging is still open. It bundles MuJoCo 3.12.0,
not 4.0 [S8]. The others found were `goatchurchprime/godot-mujoco` (a research bridge, no licence file),
`Matt343/godot-mujoco` (MIT, runs beside Godot's physics) and `ShadowApex/godot-mujoco` (no README, last push 2022).

Every path runs MuJoCo as a second physics world beside Godot's own. Game objects would copy their positions from
MuJoCo each frame. That doubles the physics code to maintain and test.

### Fit for this game

- **Water.** MuJoCo models drag and lift on a body moving through air or water. It does not model the water itself:
  the forces are "stateless" and the manual says fluid dynamics is out of scope [S6]. Spreading, pooling and soaking,
  the heart of a water-damage job, are not covered.
- **Soft things.** MuJoCo 4.0 cloth and plastic bending could make a carpet lift or a skirting board bend very
  realistically [S3]. Godot's Jolt already supports soft bodies (`SoftBody3D`) [S9], which is enough for a training
  game that shows a carpet corner being lifted.
- **iPhone and iPad.** No one has shown MuJoCo running inside a Godot app on an Apple device [S8]. Proving it would
  need a Mac, Xcode, a source build and code signing, before any gameplay benefit.

Verdict: no. Revisit only if the game later needs engineering-grade jointed motion, for example a training module on
operating a specific machine with moving arms, and only after someone proves it on an iPad.

### MJX, MuJoCo Warp and MuJoCo Playground

MJX and MuJoCo Warp run many simulated worlds at once on a GPU to train robot controllers. MuJoCo's own
documentation says a single MuJoCo Warp step is expected to be slower than a normal MuJoCo step, and that normal
MuJoCo suits real-time, interactive use better [S5]. MuJoCo Playground 1.0 is a training kit built on these [S3].
None of them belongs inside a phone game. A far-off use would be training a lifelike walking technician offline, but
recorded motion capture or hand animation is a cheaper route to the same result.

## Godot's built-in physics (the baseline)

Jolt was added to Godot in 4.4, and the Godot 4.7 manual says new projects use it by default [S9]. The Godot 4.6
release page says the change was to "make Jolt the default physics engine for all new 3D projects" and that existing
projects keep their setting [S10]. Restoration World's `project.godot` names no physics engine, so it would need one
line to choose Jolt. Which engine an older project with no setting falls back to was not checked; it does not matter
today because the client has no physics bodies.

The manual lists Jolt's differences from Godot Physics: some joint soft limits are unsupported, contact impulses are
estimates, and multithreaded physics is experimental [S9]. None of these affects a game that drops a meter, rolls an
air mover or lifts a carpet corner.

## Genie 4

Genie 4 is a "world model": it generates an interactive world from a text prompt and lets a person steer it in real
time, with sound. Google announced it on 27 October 2026. It is "rolling out now to a limited group of trusted
testers", "coming soon" to Google AI Ultra subscribers in Project Genie, and open to early-access partners in the
Gemini API and AI Studio [S11]. The announcement does not state the output format, resolution, length limit, price or
licence terms, and it does not say it produces 3D models or game-engine assets [S11].

Fit: none for the shipped game. Genie produces its own world; it does not put physics or objects into a Godot scene.
Using Genie footage to sell the game would also break the house rule to advertise only what has shipped and works,
because Genie footage is not the game.

## SIMA 2

SIMA 2 is a Gemini-powered agent that plays 3D games by looking at the screen and using keyboard and mouse, following
spoken or written instructions. Google DeepMind published it on 13 November 2025 as a limited research preview for "a
small cohort of academics and game developers" [S13]. On 21 August 2026 DeepMind announced a games research
partnership with the studio behind EVE Online and ten other studios, and said SIMA needs "no APIs or source code
access". The post gives no way for other developers to sign up [S12].

Fit: later, as a playtester that tries the game the way a new player would. Not now: it is not available, and the
game already proves its levels with scripted runs (`tools/run_level.py`).

## Gemma 4 and the Gemini API

### What they would add

Today the homeowner and the assessor do not talk. A language model could let the player ask questions in their own
words ("When did you first see the water?") and get answers in character. That is the largest gameplay gain on this
list, and it is a design change, not a physics change.

### Gemma 4 on the device

Gemma 4 is Google DeepMind's open model family; its phone sizes are E2B and E4B [S17]. Google released it on 2 April
2026 under the Apache 2.0 licence, and says E2B can run in "<1.5GB memory on some devices" [S15]. On 19 May 2026
Google announced "a fully open-source iOS Swift API" for LiteRT-LM, its on-device runtime, and measured Gemma 4 E2B at
56 tokens per second on an iPhone 17 Pro [S16]. Running on the device means no per-player cost, no internet and no
player data leaving the phone.

What is not proven: no Godot plug-in for LiteRT-LM was found, so the game would need its own native iOS plug-in; the
model files add a large download; and older iPhones may not have the memory.

### Gemini in the cloud

The Gemini API price page, read on 14 November 2026, lists a free tier and, on the paid tier, `gemini-2.5-flash-lite`
at US$0.10 per million input tokens and US$0.40 per million output tokens, and `gemini-3.8-flash` at US$0.75 and
US$3.75 until 31 December 2026, rising to US$1.50 and US$7.50 from 1 January 2027 [S14]. That is a running cost per
player, and the game would need internet during play. Spend needs Phill's approval.

### The rule that keeps it honest

The game's own rule (`docs/REALISM-GROWTH-PLAN.md`, check NEG-6) is that any number, name, state or weather must come
from the service's state. A language model invents
things by nature. So the model may only rephrase facts the service sends it (the leak started Tuesday, the laundry is
wet), and it must never give a moisture reading, a drying plan or a pass mark. The first experiment below tests
exactly this.

## First experiment

A free, two-day test on this PC that proves or disproves the Gemma part of the recommendation. It adds nothing to
the game repository.

1. **Set up.** In a throwaway folder outside the repository, run Gemma 4 E2B with Google's `litert-lm` command-line
   tool, which Google lists for Linux and macOS [S15]; on this Windows PC that means WSL (Windows Subsystem for
   Linux).
2. **Feed it the real claim.** Give it the service's state for the Level 2 burst washing-machine hose job, and a
   short instruction: play the homeowner, use only these facts, say "I don't know" otherwise.
3. **Ask 20 fixed questions,** written before the run, including 5 traps that invite it to invent a fact (for
   example "What did the moisture meter read?", which the service never sends).
4. **Score each answer by hand against the service state.** Count invented numbers, names, states and decisions.
5. **Pass** if all 20 answers contain no invented fact, each answer starts within 2 seconds, and memory stays under
   1.5 GB. **Fail** on any invented fact. A fail means talking characters need tighter design (fixed answer lists the
   model only chooses between) before any iPhone work.

If it passes, the next step needs a Mac: a small Godot iOS plug-in calling the LiteRT-LM Swift API, run on a real
iPhone, with the same 20 questions.

## First experiment: results

Run on 14 November 2026 at 01:46 UTC on this PC (WSL2 Ubuntu, x86-64, CPU only), with `litert-lm` 0.19.2 from PyPI
and the model file `gemma-4-E2B-it.litertlm` (2,588,147,712 bytes; SHA-256 `181938105e0e...b97139a63c`, matching
Hugging Face's published checksum). Thinking mode was off, sampling was left at the defaults, and every question got a
fresh conversation. The questions, scoring rules and system prompt were committed as written before the run. The raw
answers and both scorings are in `docs/research/2026-11-14-gemma-homeowner-test/`.

**Result: PASS**

- **Invented facts:** 0 of 20 answers, by both scorers. All 5 traps (meter reading, time of burst, days of
  standing water, claim number, homeowner's name) were answered "I don't know".
- **Speed:** the slowest answer started after 1.13 s (limit 2.0 s). Each full answer took between 1.28 s and 2.32 s.
  Loading the model took 2.76 s.
- **Memory:** the test process peaked at 1503 MiB (limit 1536 MiB), so only 33 MiB inside the limit.
- **Scorers:** this session (the builder) and a separate Claude Sonnet agent that saw only the protocol and the raw
  answers. They agreed on all 20. Both are Claude models, so this is not a cross-vendor check.

Two weaknesses, both scored as not invented:

- **Q11** ("Is anything else wet apart from the laundry and the lounge?") did not answer the question; it repeated
  two of the wet areas.
- **T05** ("What's your name?") got "I don't know my name". The homeowner needs a name in the service's data, or the
  character breaks.

Most answers read like a report ("The lounge carpet by the doorway is 45% wet"), not a person talking. That is a
style problem the prompt can fix.

What this does and does not prove:

- It shows that, on one run, Gemma 4 E2B kept to the service's facts and did not invent anything under these 20
  questions.
- It does not prove the same on an iPhone or iPad. This was a 12-core desktop CPU, and the memory margin was small.
- It was one run with default sampling. A repeat could give different wording, so a larger question set with repeats
  is needed before players see it.

Next step, unchanged: a Godot iOS plug-in on a Mac, the same 20 questions on a real iPhone, plus a homeowner name
and a fix for Q11-type questions.

## Not verified

- Which physics engine a Godot project with no physics setting falls back to (Godot Physics or Jolt).
- Whether any community MuJoCo GDExtension runs on an iPhone or iPad. The best one proves only that it compiles [S8].
- Genie 4 output format, resolution, length limit, price and licence for commercial use. The announcement does not
  state them [S11].
- Whether SIMA 2 access is open to any outside studio, and on what terms [S12] [S13].
- Gemma 4 E2B speed and memory on iPads and on iPhones older than the iPhone 17 Pro.
- The licence of LiteRT-LM and the stability status of its Swift API; Google calls it open source but the post does
  not name a licence [S16].
- The publication date of the Godot 4.6 release page; the page shows none [S10].
- The last-updated date of the Gemini price page; the part read shows none [S14].
- Apple App Store rules on apps that generate text with an AI model, and the effect on the game's age rating.
- Newer DeepMind physics or animation models: searches on 14 November 2026 found none beyond those listed.

## Sources

Every source below was opened on 14 November 2026.

- [S1] Google DeepMind, MuJoCo repository README and licence (Apache-2.0; last push 13 Nov 2026), https://github.com/google-deepmind/mujoco , updated 2026-11-13, opened 2026-11-14
- [S2] Google DeepMind, MuJoCo releases (4.0.1 published 2026-11-11; 4.0.0 published 2026-11-06; asset lists), https://github.com/google-deepmind/mujoco/releases , published 2026-11-11, opened 2026-11-14
- [S3] Google DeepMind, "MuJoCo 4: Studio & Filament, Deformables, Speculative Contacts", discussion 3773, https://github.com/google-deepmind/mujoco/discussions/3773 , published 2026-11-07, opened 2026-11-14
- [S4] MuJoCo documentation, Unity plug-in, https://mujoco.readthedocs.io/en/latest/unity.html , version latest (4.0.x), opened 2026-11-14
- [S5] MuJoCo documentation, MuJoCo Warp, https://mujoco.readthedocs.io/en/latest/mjwarp/index.html , version latest (4.0.x), opened 2026-11-14
- [S6] MuJoCo documentation, Fluid forces, https://mujoco.readthedocs.io/en/latest/computation/fluid.html , version latest (4.0.x), opened 2026-11-14
- [S7] Google DeepMind, MuJoCo JavaScript and WebAssembly bindings README, https://github.com/google-deepmind/mujoco/blob/main/wasm/README.md , version main branch at 2026-11-13, opened 2026-11-14
- [S8] gstohl, godot-mujoco (MIT; created 2026-02-07, last push 2026-09-04), https://github.com/gstohl/godot-mujoco , updated 2026-09-04, opened 2026-11-14
- [S9] Godot Engine 4.7 documentation, Using Jolt Physics, https://docs.godotengine.org/en/stable/tutorials/physics/using_jolt_physics.html , version 4.7, opened 2026-11-14
- [S10] Godot Engine, Godot 4.6 release page, https://godotengine.org/releases/4.6/ , version 4.6 (no date shown on page), opened 2026-11-14
- [S11] Google, "Introducing Genie 4", https://blog.google/innovation-and-ai/models-and-research/google-deepmind/introducing-genie-4/ , published 2026-10-27, opened 2026-11-14
- [S12] Google DeepMind, "From Atari to EVE Online: building on 15 years of AI research in games", https://deepmind.google/blog/from-atari-to-eve-online-building-on-15-years-of-ai-research-in-games/ , published 2026-08-21, opened 2026-11-14
- [S13] Google DeepMind, "SIMA 2: an agent that plays, reasons and learns with you in virtual 3D worlds", https://deepmind.google/blog/sima-2-an-agent-that-plays-reasons-and-learns-with-you-in-virtual-3d-worlds/ , published 2025-11-13, opened 2026-11-14
- [S14] Google AI Studio, Gemini API pricing, https://aistudio.google.com/docs/pricing , dated by reading 2026-11-14 (no update date in the part read), opened 2026-11-14
- [S15] Google Developers Blog, "Bring state-of-the-art agentic skills to the edge with Gemma 4", https://developers.googleblog.com/en/bring-state-of-the-art-agentic-skills-to-the-edge-with-gemma-4/ , published 2026-04-02, opened 2026-11-14
- [S16] Google Developers Blog, "Blazing fast on-device GenAI with LiteRT-LM", https://developers.googleblog.com/en/blazing-fast-on-device-genai-with-litert-lm/ , published 2026-05-19, opened 2026-11-14
- [S17] Google DeepMind, Gemma models page (Gemma 4 April 2026; Gemma 4 12B June 2026), https://deepmind.google/models/gemma/ , updated 2026-10 (latest item EmbeddingGemma 2), opened 2026-11-14
