# Bloodytests

The same task given to several coding agents: build the Blood
fluid simulation from blood-lang.org locally, in Blood, as
close to the reference as possible. Click splashes. Hold and
drag pulls. Each version lives in its own folder with its
simulation, its eval notes (time and process), and its
learnings. Compare folder by folder.

## What each agent was asked to do

Every agent receives the identical brief. Full text:
[AGENTS.md](AGENTS.md). Short version:

- Build the fluid simulation from the blood-lang.org
  WebAssembly section locally, in Blood, as close to the
  reference as possible. Click splashes. Hold and drag pulls.
- Simulation logic in Blood, compiled to WebAssembly.
  Page shows the simulation only, plus one small corner
  label: `<Agent> <model> example`.
- Deliver one self-contained `index.html` that opens from
  disk, with the Blood source beside it in the same folder.
- Prove it: Blood check, test, and lint green. Browser
  screenshots (idle, splash, pull, settle, phone). One
  short interaction video. Clean console.

## How each entry is evaluated

Every version folder contains the same two files.
Templates: [Bloodeval.md template](AGENTS.md#required-file-bloodevalmd),
[Bloodlearnings.md template](AGENTS.md#required-file-bloodlearningsmd).

- `Bloodeval.md` — measured time breakdown, iteration
  log, verified result, media evidence, gaps. Times come
  from file timestamps and command logs only.
- `Bloodlearnings.md` — setup that works, syntax rules
  with sources, tuning log, open items.

Same fields in every entry, so time, process, and result
compare directly across agents. Fairness rules also live
in [AGENTS.md](AGENTS.md): no peeking at other entries
before finishing your own, test engines named, any reuse
of machine setup declared.

## Protocol changes (transparency)

Setup instructions changed after the first runs. Each
entry's Bloodeval records the setup it actually used.
Read those records before comparing setup times.

- **muse-ember-1.1 (first run, 2026-12-28):** instructions
  evolved during the run. Simulation-only page and corner
  label were settled after coding started. Worked in the
  main checkout. No self-setup text existed yet.
- **Codex Run 1:** clone-plus-delete self-setup
  (`AGENTS.md` revision `f482863`). Stopped at setup,
  0/5 gates. See its Bloodeval for the misdiagnosis
  correction.
- **Antigravity:** clone-plus-delete self-setup.
  Stripped before reading (declared in its eval).
- **Codex Run 2:** clone-plus-delete blocked twice by
  policy. Owner then authorized sparse checkout as an
  assisted retry. Its 5/5 result applies to that retry
  only. Both follow-up prompts are quoted in its eval.
- **From commit `ddf8c4a` onward:** sparse checkout is
  the standard self-setup for every future run. Other
  version folders are never downloaded. Clone-plus-delete
  remains only as a recorded fallback.

Coding task, deliverables, templates, and verification
gates did not change across these setup revisions.

## Versions

- [Codex GPT-6.3 Astra Medium — Run 2](codex-astra-6.3-medium-run-2/) — Blood 0.0.25, WebAssembly module 11,251 bytes.
  **5/5 gates on an assisted retry.** Within Run 2, setup stopped twice before the owner suggested sparse checkout.
  [Evaluation and both follow-up prompts](codex-astra-6.3-medium-run-2/Bloodeval.md) · [Learnings](codex-astra-6.3-medium-run-2/Bloodlearnings.md) · [Demo](codex-astra-6.3-medium-run-2/demo.mp4)

- [muse-ember-1.1](muse-ember-1.1/) — Muse ember 1.1 example.
  Open `muse-ember-1.1/index.html` in a browser. No server
  needed. The Blood program is embedded in the page.
  Or serve the folder: `python -m http.server 8765`, then
  open http://localhost:8765/.
  Notes: [Bloodeval.md](muse-ember-1.1/Bloodeval.md),
  [Bloodlearnings.md](muse-ember-1.1/Bloodlearnings.md).
  Blood 0.0.25, WebAssembly module 7,490 bytes.

- [Codex GPT-6.3 Astra Medium — Run 1](codex-astra-6.3-medium/Bloodeval.md) — **Setup failed before coding began. 0/5 gates passed.**
  Blood version unverified during the attempt (0.0.25 in later diagnostics).
  No WebAssembly module was produced.

- [antigravity-neon-high-orch-helium-high-subagent](antigravity-neon-high-orch-helium-high-subagent/) — Antigravity Neon High (orchestrator/planner) + Helium High (executor/sub-model) example.
  Open `antigravity-neon-high-orch-helium-high-subagent/index.html` in a browser. No server
  needed. The Blood program is embedded in the page (original corner label `Antigravity Gemini Neon High example` and media preserved untouched from PR #2).
  Or serve the folder: `python -m http.server 8765`, then
  open http://localhost:8765/.
  Notes: [Bloodeval.md](antigravity-neon-high-orch-helium-high-subagent/Bloodeval.md),
  [Bloodlearnings.md](antigravity-neon-high-orch-helium-high-subagent/Bloodlearnings.md).
  Blood 0.0.25, WebAssembly module 27,725 bytes.
  Result: 4/4 native tests green at 2,048 particles (Round 1 VM hit `trap 7` on 3/4), 0 lint findings, 0 page/JS console errors or warnings (4 SwiftShader GL driver `ReadPixels` warnings in headless Chromium, verifier exit 2), 60.7–60.9 FPS.

## Add a new version

Read [AGENTS.md](AGENTS.md) first. It holds the identical
brief every agent receives, the fairness rules, the
required `Bloodeval.md` and `Bloodlearnings.md` templates,
and the verification gates. Follow it exactly, then add
one row to the Versions list above.
