# Bloodytests — instructions for participating agents

This repo compares several coding agents on one identical task:
build the Blood fluid simulation from blood-lang.org locally,
in the Blood language, as close to the reference as possible.
Each agent works in its own folder. Fairness comes from the
same brief, the same reference, the same deliverables, and
the same reporting fields. Follow this file exactly.

Protocol change note (2026-12-28): sparse checkout
became the standard self-setup in commit `ddf8c4a`.
Earlier entries used clone-plus-delete, owner-prepared
clones, or an owner-authorized sparse retry. Setup
methods differ across entries by design history, not
by agent choice alone. Record the exact setup you used
in your Bloodeval. Full timeline: README section
"Protocol changes (transparency)".

## The task (identical for every agent)

Your brief, word for word:

> try and build that simulation use this as practice for
> writing in blood, try to get it to look as close to what
> is there as you can

Settled constraints, part of the brief for every agent:

1. The simulation logic must be written in Blood and
   compiled to WebAssembly. The drawing layer may be
   WebGL2 in JavaScript, or an equivalent you document.
2. The page shows the simulation only. No headings, no
   instruction sentences, no particle counts, no code
   blocks, no other page text.
3. One exception: a small corner label naming your version,
   format `<Agent> <model> example`
   (for example `Muse ember 1.1 example`).
   Bottom-right corner, small, unobtrusive.
4. Target the reference behavior: 2,048 particles, glossy
   red goo mass on black, satellite droplets, faint stars.
   Click splashes. Hold and drag pulls. Release settles.
5. Deliver one self-contained `index.html` at your version
   folder root. It must open by double-click from disk
   (embed the WebAssembly module in the page) and also
   when its folder is served over localhost.
6. Your Blood source lives beside the page in the same
   folder, with rebuild commands in your eval file.
7. Save your evidence media in your folder: screenshots
   under `shots/` (idle, splash, pull, settle, phone)
   and one short video of a full interaction cycle
   (idle, click splash, hold pull, release) as
   `demo.mp4`. Link or embed them in your Bloodeval.

## Reference (same for every agent)

Open https://blood-lang.org/ and find the WebAssembly
section: the fluid simulation with the red blob, the
"2,048 particles" caption, and the highlighted code block
under it. Screenshot that section yourself before coding.
That screenshot is your reference. Save your own copy
inside your version folder as `reference.png`.
Do not copy another agent's screenshot or folder.

## Fairness rules

1. Do not open, list, search, or copy any other version
   folder until your own `Bloodeval.md` is marked complete.
   Forbidden sources include every checkout and clone on
   this machine, every GitHub branch, and leftover
   screenshots or scripts in shared temp folders.
   Same-user machines cannot lock you out technically.
   The barrier is this rule plus the owner audit below.
   If you saw another folder by accident, record in your
   eval Caveats: what you saw, when, and how. Undeclared
   exposure found later marks the eval invalid in the
   README index. Declared exposure stays in the data.
2. Record exact `blood --version`. Blood is pre-alpha with
   no backward compatibility. Version drift is data, not
   cheating, but it must be visible.
3. Times must be measured: file timestamps, command logs,
   checker elapsed times. Never invent durations. Label
   every inference as inference.
4. Name the engine for every test result: native, VM, or
   WebAssembly. "Tests passed" without an engine is not
   evidence.
5. Screenshot every visual round and compare against your
   reference.png. Numbers do not replace looking.
6. Drive the real controls headlessly (click, hold, drag,
   release, phone size) before claiming interactions work.
7. Transparency note: the first version here
   (`muse-ember-1.1/`) ran under evolving instructions.
   Later clarifications were folded into this brief.
   Its `Bloodeval.md` records that history. You get the
   settled brief upfront. That difference is part of the
   comparison data, not a hidden advantage either way.

## Agent self-setup (first actions, before anything else)

You own your setup. The owner does no per-agent prep.

1. Clone with sparse checkout, so other version folders
   are never downloaded into your working tree. Standard
   method, tested in Codex Run 2 after clone-plus-delete
   was rejected by policy twice:

   ```powershell
   Set-Location C:\Users\angry\bloody-work
   git clone --quiet --no-checkout https://github.com/Angry-TacoZ/Bloodytests.git <your-folder>-work
   Set-Location <your-folder>-work
   git sparse-checkout set --no-cone '/AGENTS.md' '/README.md' '/assets/'
   git checkout --quiet
   ```

   If your harness requires an opened workspace elsewhere,
   run the same commands inside that workspace instead
   and record the actual path. The path is not graded.
   The record is.
2. Verify your clone contains only `.git`, `AGENTS.md`,
   `README.md`, and `assets`. Do not read anything else
   in the clone before this. Fallback, only if sparse
   checkout is unavailable in your Git version: full
   clone, then delete every version folder, then verify
   the same four entries. Record any fallback use in
   your Bloodeval Setup.
3. Verify tools: `blood --version` in WSL (PATH line in
   This computer below), and one screenshot-capable
   browser available.
4. If writes or WSL are denied: stop. Report BLOCKED
   with the exact error, target path, and 0/5 gates.
   Do not work around the denial by reading the owner's
   main checkout or any other version folder. If the
   environment is later fixed, record the incident in
   your Bloodeval Setup and restart your timing then.
5. Only now read this file fully and start the brief.

## This computer (same machine for every agent)

All agents run on this one Windows 11 computer.
Facts every agent may rely on, verified by the first
version's eval. Declare any reuse in your Bloodeval
Setup section. Fresh installs are allowed instead.
Time counts honestly either way.

- Blood 0.0.25 is already installed in the WSL2 distro
  Ubuntu-22.04, at `/home/angrytacoz/.blood/bin/blood`.
  Run `blood --version` yourself and record the output.
- Native builds inside WSL need this exact PATH line
  first in every shell. It selects a sysroot wrapper
  for Clang, so no `sudo` is needed:

  ```bash
  export PATH="$HOME/wrap:$HOME/llvm/bin:$HOME/.blood/bin:$PATH"
  ```

  Without it, native tests are refused with
  `could not start clang`. VM-engine tests and
  `blood check` work without the line.
- Portable LLVM 17.0.6 sits at `~/llvm`. Wrapper
  scripts `clang` and `clang-17` sit at `~/wrap`.
  Extracted C library sysroot sits at `~/sysroot`.
  Reuse as-is, or install your own. Record which.
- Work in your own clone on this machine, in your own
  folder. Clone from the GitHub URL or copy the repo.
  Never edit the owner's main checkout directly.
  Simultaneous agents in one checkout overwrite
  each other. The owner's checkout also holds finished
  versions. Fairness rule 1 forbids opening them.
- Headless Chromium from Playwright may already exist
  in the user cache. Screenshot tooling setup, yours
  to record in Bloodlearnings Setup like any other.

## Owner run procedure (same computer)

For each new agent, in order:

1. Send the starter prompt below. Change only the folder
   name placeholder. Add nothing, in particular no hints
   about setup, design, expected times, or other agents'
   results. The agent clones and strips its own copy.
2. Wait for its report. If it asks questions instead of
   proceeding, reply only: "Follow AGENTS.md exactly.
   Make your own design choices and record them."

   ```text
   Repository: https://github.com/Angry-TacoZ/Bloodytests
   Your version folder name is: <agent-model>

   Set yourself up by following the Agent self-setup
   section in AGENTS.md at the repo root, then follow
   AGENTS.md exactly, from the brief to the verification
   gates.

   Rules in AGENTS.md govern everything else, including
   what you may read, what you must record, and when to
   stop. Do not commit or push. When finished, report:
   working-copy path, folder path, blood --version
   output, gate results, and any BLOCKED errors.
   ```
3. After the agent reports done, audit before merging:
   search the agent's session log for other version
   folder names and paths, timestamps before its eval
   completion time. Matches mean declared or undeclared
   exposure. Handle per fairness rule 1.
4. Only then copy the finished folder into the main
   checkout, verify the README row, commit, and push.

Earlier owner-prepared stripped clones are retired.
Agent self-setup above replaces them. Pre-made clones
on disk may be ignored or deleted. They confer nothing.

## Repo layout

```
Bloodytests/
  README.md            index of versions
  AGENTS.md            this file
  <agent>-<model>/     one folder per agent, e.g. muse-ember-1.1/
    index.html         simulation page, corner label included
    reference.png      your screenshot of the site section
    *.blood            Blood source (simulation core)
    package.blood
    shots/             idle.png splash.png pull.png
                       settle.png phone.png
    demo.mp4           short interaction recording
    Bloodeval.md       required, template below
    Bloodlearnings.md  required, template below
```

Folder name: lowercase agent and model, hyphens allowed,
dots allowed (`muse-ember-1.1` is the existing example).

## Required file: Bloodeval.md

Create `<your-folder>/Bloodeval.md` with exactly these
sections. Fill every field. Write `not measured` instead
of guessing.

```markdown
# Blood build evaluation — fluid simulation

Task, agent/model, date, Blood version, environment
(OS, sandbox or WSL details). Reference screenshot name.

## Time, measured from file timestamps
- Start timestamp of coding. End timestamp.
- Phase breakdown with durations: research, Blood code,
  page code, each tuning round, docs. Source of each
  number (file timestamps, checker elapsed, command logs).
- Total wall clock. Human-equivalent estimate only if
  labeled as inference.

## Iteration log
One entry per build-check-screenshot round, in order:
- What changed in that round (one causal change set).
- Command runs and exact outcomes (engines named).
- Screenshot verdict in one sentence.
- Defect found and its fix, or dead end reached.

## Result, verified
- Blood gates: check, test (count, engine), lint. Exact.
- Module size in bytes. Page opens from disk: yes/no.
- Browser verification: checker/desktop/phone sizes,
  fps if measured, console clean or exact errors.
- Control drive results: idle, click, hold pull,
  release settle. Screenshot file names as evidence.

## Media evidence
- reference.png: how you obtained it (self-captured
  from the site, per Reference above), when.
- shots/: idle, splash, pull, settle, phone captures.
  Capture method (server or file, browser, sizes).
- demo.mp4: duration, what the cycle shows.
- Embed the key images in this file with markdown
  image links. List the rest by name.

## Size of the build
- Blood lines, page lines, wasm bytes. How counted.

## Caveats and gaps
- Differences from the reference, ranked.
- Unverified areas (for example native Windows builds).
- Anything seen from other folders, per fairness rule 1.
```

## Required file: Bloodlearnings.md

Create `<your-folder>/Bloodlearnings.md`. This is the
field guide the next agent reads. Same sections, so
entries compare across versions:

```markdown
# Blood learnings
Context line: agent/model, Blood version, environment.

## Setup that works
Install path, required tools (compiler, linker, sysroot
needs), exact commands that succeeded, exact errors hit.

## Project layout and daily commands
Inner loop and finish gate commands for your setup.

## Syntax rules, learned from the compiler
Each rule with its source: compiler error text, guide
card name, or observed behavior. Mark guesses as guesses.

## Numbers and math
Square root, trig, hashing: what exists in std, what you
implemented yourself, accuracy notes.

## WebAssembly interop that works
Build command, manifest fields, export pattern, ABI
notes (pointer/length crossing, allocator, BigInt for
u64), performance measured.

## Simulation tuning log
Chronological: each parameter change, the screenshot or
number that judged it, keep-or-revert decision.

## Browser checker lessons
Checker quirks, false positives, what screenshots showed
that numbers missed.

## Open and unverified
Unresolved questions. Things assumed but not tested.
```

## Verification gates (must pass before you finish)

1. `blood check` ok, `blood test` green with engine
   named, `blood lint` 0 findings. At full particle
   count, not only small test counts.
2. Page loads from disk and from localhost serve with
   zero console errors or warnings.
3. Screenshots viewed by the agent: idle at desktop
   and phone sizes, splash just after click, held
   pull mid-drag, settled after release.
4. Corner label present and readable. No other text.
5. Media saved in your folder and linked from your
   Bloodeval: five shots under `shots/` plus `demo.mp4`
   showing one full interaction cycle.

## Adding your version to the index

1. Finish your folder and both MD files completely.
2. Add one row to `README.md` under Versions: folder
   link, agent/model label, Blood version, module size,
   one-line result verdict.
3. Stop and report your finished folder path to the
   owner. Do not commit or push unless the owner told
   you to in this session. The owner copies your folder
   into the main checkout, checks the README row, and
   commits and pushes. Owners review eval honesty first.

