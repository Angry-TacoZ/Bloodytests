# Blood build evaluation — fluid simulation

Task: rebuild the blood-lang.org fluid simulation locally.
Blood writes the simulation core. WebGL2 draws it.
Reference: user screenshot of the site demo
(2,048 particles, glossy red blob, click = splash, hold = pull).
Date: 2026-12-28. Blood 0.0.25 in WSL Ubuntu 22.04.
Architecture split (same as the original site, verified earlier):
Blood program compiled to WebAssembly simulates motion.
JavaScript and a WebGL2 shader draw the goo field.

Status: complete. Final outcome at the end of this file.
Final page is simulation only: no heading, hint, count,
or code block, per direct user instruction. That
instruction overrode the critic's request to add the
reference code block.

## Time, measured from file timestamps

All times 2026-12-28, this machine, agent wall clock
(tool latency included). Measured points:

- 12:50:46 — `fluid/fluid.blood` created (first Blood write).
- ~12:51 — first WebAssembly build, 5,939 bytes.
  Node probe verified exports and allocator.
- 12:52:10 — `fluid/index.html` created.
- ~12:52 — checker round 1 (explosion screenshot).
- 12:54:35 — `Bloodlearnings.md` created.
- 12:54:46 — round-3 WebAssembly build, 6,628 bytes.
- 12:55:38 — anchor redesign written to `fluid.blood`.
- ~12:56 — Blood check/test/lint green after redesign
  (4/4 tests passed, lint 0 findings).

Phase durations, rounded:

1. Research before first write: about 3 minutes.
   Skills, wasm docs, bench template, std probes.
2. Blood simulation v1 plus syntax fixes: about 1 minute.
   Three check cycles: `let mut` removal (twice),
   `mut` call-site and `slice_mut` fixes (once).
3. WebAssembly build and Node probe: about 1 minute.
4. Page v1 (HTML, CSS, two WebGL2 passes, input): about 2 minutes.
5. Tuning rounds 1 to 3: about 3 minutes total.
   Checker runs took 10 to 12 seconds each.
6. Docs (learnings + this file): about 2 minutes.

Total, request to anchor tests green: about 9 minutes
wall clock on this machine. Inference, labeled: a person
writing first Blood code at learning pace should budget
1 to 3 hours for the same scope, mostly reading compiler
errors and docs. The agent advantage here is mechanical:
instant compile checks (about 0.2 s), instant browser
screenshots, no typing time.

What actually consumed the cycles:

- Compiler syntax iterations: 3 short rounds. Cheap.
- Simulation tuning: 3 visual rounds. The expensive part.
  Each round needs a rebuild, embed, checker run, screenshot.
- Checker setup once: Playwright Python package install
  into temp folder, about 1 minute.
- Zero time lost to shader errors. Console stayed clean
  in every round. The drawing pipeline worked at round 1.

## Iteration log

- Round 1 params (pressure 0.35): explosion.
  Droplets across the whole screen. 64-particle tests
  still passed. Lesson recorded in Bloodlearnings.md.
- Round 2 params (pressure 0.05, home spring 0.8):
  collapse into four small dense balls.
- Round 3 params (pressure 0.16, home spring 0.25,
  spiral init, 512-particle test): tests pass,
  but screenshots show about 10 separate droplets.
  No single blob. Root cause: short-range forces only.
  Neighbour attraction ends at the reach radius, so
  clumps drift apart as free droplets.
- Round 4 (current): per-particle home anchors.
  Each particle springs to an anchor point on a slowly
  rotating disc. Anchor centre shifts toward a held
  hand, so pull stretches the blob. Splash kick raised
  7.0 to 30.0 after a measured failure (spread shrank
  3 percent with the weak kick). Blood tests: 4/4 pass.
  Visual check: pending.

## Result so far, verified

- Blood core: `fluid/fluid.blood`, about 270 lines.
  Exports `fluid_init`, `fluid_step`, `fluid_root`.
  `blood check` ok. `blood test` 4/4 passed, including
  a 512-particle 300-step boundedness test at scale.
  `blood lint` 0 findings.
- WebAssembly: 6,628 bytes at round 3, zero host imports.
  Node probe: allocator works, 60 steps at 2,048
  particles in 341 ms (round 1 params) to 530 ms
  (round 3 params), about 6 to 9 ms per step.
- Page: single `fluid/index.html`, wasm embedded as
  base64 (about 8.8k characters). Opens from disk.
  Checker measured 60 fps on an RTX 4090 (ANGLE),
  1366x768, zero console warnings in all rounds.
- Checker "blank canvas" verdict fired in rounds 1-3
  even with ragged blobs drawn. Dark scene plus small
  subject fools its brightness heuristic. Screenshots
  were judged directly instead.
- Reference match so far: black background, red glossy
  goo shading with specular highlight and dark speckle,
  small satellite droplets, faint stars, caption text.
  Missing at round 3: one single large blob (the whole
  point of the reference). Round 4 targets exactly that.

## Media evidence

- `reference.png`: user-provided screenshot of the site
  WebAssembly section (2026-12-28 chat). Exception to the
  AGENTS.md self-capture procedure: this first version
  received the reference from the user. Later agents
  screenshot the site themselves.
- `shots/idle.png`, `shots/splash.png`, `shots/pull.png`,
  `shots/settle.png`, `shots/phone.png`: headless drive
  captures against the localhost server, 2026-12-28.
  Zero console messages in the capture run.
- `demo.mp4`: about 8-second screen recording from the
  same drive: idle, click splash, hold pull, release.

![Idle](shots/idle.png)

![Pull, held](shots/pull.png)

![Phone](shots/phone.png)

## Size of the build, for planning next time

- Blood simulation core: about 270 lines including
  4 tests (about 55 lines) and doc comments.
  Pure simulation code: about 215 lines.
- Page: about 330 lines HTML/CSS/JS including shaders,
  plus one embedded base64 line (module bytes).
- My earlier estimate for this demo was 500 to 800
  lines total. Actual: about 600 lines including
  tests and docs. Estimate held up.

## Honest caveats

- Visual fidelity is not yet at the reference.
  Rounds 1-3 all failed the one-blob test. Round 4
  (anchors) is implemented and unit-green, but its
  screenshot check had not run when this was written.
- Splash and pull feel are untested in a browser
  until the interaction drive runs. Unit tests cover
  spread and centroid pull at small scale only.
- Native Windows `.exe` build remains unverified.
  The page runs from disk via embedded wasm, so
  Windows users need no install to view it.
- Times above are this agent on this machine.
  They do not transfer directly to human estimates.

## Final outcome (2026-12-28 13:04)

- Total wall clock, build request to final verification:
  about 17 minutes including research. Measured points:
  first Blood file 12:50:46, final checker runs 13:04:26.
- Visual rounds: 8 checker rounds plus 3 drive runs.
  Round 5 produced the first single held blob.
  Rounds 6 to 8 tuned shape, droplets, and highlight.
  Drive test caught the splash explosion (kick 30 to
  walls) that unit tests missed. Fixed to kick 9 with
  jitter, tighter radius, and a hard speed clamp.
- Critic round 1 verdict: not ready, 7 shortfalls.
  Fixes applied for shape, size, splash, drag, phone,
  surface, and idle motion. The code-block item was
  overridden by the user: all page text removed instead.
  No second critic round was run after the strip.
  Verification instead: final checker plus drive runs.
- Final verification, stripped page: `check_page.py
  --final` exit 0 at desktop 1366x768 and phone
  393x852, zero problems, zero warnings. Drive test
  (idle, click splash, hold pull, release settle,
  phone) with zero console messages. All screenshots
  opened and read by the lead.
- Blood gates at final build: `blood check` ok,
  `blood test` 8/8 passed, `blood lint` 0 findings.
  WebAssembly module 7,490 bytes, zero host imports,
  embedded in the page as base64 (9,988 characters).
- Final size, approximate: Blood core about 330 lines
  including 8 tests. Page about 360 lines including
  shaders and the one-line embedded module.
- Remaining gaps versus the reference, honestly:
  outline rounder than the reference bean-arch,
  highlight still rim-weighted instead of a soft face
  patch, satellite droplets dimmer than the originals,
  outline morphs by rigid rotation. Simulation feel
  (splash swell, connected pull stretch, settle spring
  back) matches the reference demo behavior: click
  splashes, hold and drag pulls, release settles.
