# Blood learnings

Notes from setting up Blood 0.0.25 and building a fluid simulation
(`fluid/` in this repo: Blood simulation core, WebGL2 page).
Environment: Windows 11 host, WSL Ubuntu 22.04, Blood in WSL.
Every entry states how it was verified. Guesses are marked.

## 1. Setup that works

- Official installer (`curl -fsSL https://blood-lang.org/install.sh | sh`)
  supports macOS arm64, Linux x86-64, Linux arm64 only. No Windows build.
  WSL Ubuntu 22.04 is Linux x86-64, so Blood runs there.
  Verified: `blood --version` → `blood 0.0.25 (store vintage #e480e909)`.
- Native Windows compilation is unverified. It needs PowerShell 7,
  Clang 16+, and Visual Studio Build Tools. None are installed here.
  The repo marks Windows experimental (`docs/windows-bootstrap.md`).
- Linux native run needs Clang 16+ and `lld` on PATH, plus C library
  files (`Scrt1.o`, `-lc`). WSL had none of these.
- No-sudo route that worked, step by step:
  1. Portable LLVM 17.0.6 tarball unpacked to `~/llvm` in WSL.
     `clang --version` and `ld.lld --version` verified.
  2. `apt-get update` with user-space lists
     (`-o Dir::State::lists=$HOME/aptlists` style options).
     Plain `apt-get download` first failed with 404s: stale lists.
  3. Downloaded `libc6-dev`, `linux-libc-dev`, `libgcc-11-dev`,
     unpacked with `dpkg -x` into `~/sysroot`.
  4. Wrapper scripts `~/wrap/clang` and `~/wrap/clang-17` that call
     the real clang with `--sysroot=$HOME/sysroot`.
  5. Link errors fixed one by one: copy/link host `/lib` and `/lib64`
     into the sysroot (linker scripts reference absolute paths).
  6. Result: native `blood test` passes, native `blood run` prints.
- Fresh-shell rule (probed): without the PATH line, native tests are
  refused with `could not start clang`. With the line alone
  (no other setting), tests pass. One line per WSL shell:

  ```bash
  export PATH="$HOME/wrap:$HOME/llvm/bin:$HOME/.blood/bin:$PATH"
  ```

- `blood check`, `blood lint`, and `blood test --engine vm` work
  without Clang. Native test/run need the PATH line above.
- `sudo` route is blocked for an agent: it demands a typed password.
  Verified: passwordless sudo → `sudo: a password is required`.
  The clean system install remains an option for a human:
  `sudo apt-get update && sudo apt-get install -y libc6-dev`.

## 2. Project layout and daily commands

- `blood new <name>` makes a flat project: `package.blood`,
  `main.blood`, `.gitattributes` (`* text=auto eol=lf`), `AGENTS.md`.
  No `src/` folder at this version.
- Inner loop: edit, then `blood test`. Finish gate: `blood check`
  plus `blood lint`. All three were green on the fluid project:
  check ok, 4/4 tests passed, lint 0 findings.
- Store-backed: Blood keeps verdicts in a user cache store and
  auto-syncs disk edits (per the repo skill file). Two agents or two
  OSes editing the same files at once would still collide in Git.
  Rules that prevent trouble: one canonical copy of the code, one
  writer per file at a time, version pinned (`blood --version`
  both sides: 0.0.25 today), test engine named in every handoff.

## 3. Syntax rules, learned from the compiler

- `let mut` was removed. Error text: locals are mutable by default.
  Write `let x: u64 = 0`, then `x += 1`.
- Parameters borrow by default. Write the access at the call site:
  `f(mut x)`, `f(move x)`. A zero-copy array passed to a `mut`
  parameter needs `f(mut one, ...)` even in the cdylib root anchor.
- `v.view_of()` gives a read-only slice. Passing it as `mut` fails:
  "cannot_mutate_immutable_borrow". Mutable access that worked:
  `v.items.slice_mut(0, v.len())`. Untested: whether the second
  argument is a count or an end index (only full range tried).
- No semicolons. Dot paths only (`p.thing`, never `::`). No imports:
  write `p.thing` or a bare prelude name (`Vec`, `Option`, `Result`).
- `.len()` with parentheses, never `.len`.
- `Vec.filled<T>(n, move T)` fills a test buffer in one call.
  `Vec.with_capacity<T>(n)` and `mut .push(move x)` also exist
  (from `blood guide std`).
- Indexed field writes work: `drops[i].vx += ...`.
  Iteration writes work: `for p in mut drops { p.vx += ... }`.
- Slice ranges work: `drops[..n]`, `drops[n..]`.
- Integer overflow traps by default. Hash-style multiply needs
  `@overflow(wrap)` on the function. Verified with a hash helper.
- Function shape used throughout:
  `pub fn move_fluid(mut drops: [Particle], hand_x: f32, ...) -> ...`
  with `needs { ... } fails { ... }` after the return type when
  effects are required. The fluid core needs no services at all.

## 4. Numbers and math without trig

- `blood guide std` output grepped for sqrt/sin/cos/fma returned no
  lines. Scope note: that listing may abbreviate modules. Unverified
  whether `std.f32.*` math functions exist under other names. The
  language card mentions `std.f32.fma`. Do not rely on either claim
  without a fresh probe.
- Square root that works: Newton iteration in Blood, 10 rounds,
  seed `max(x, 0.0625)`. Accurate enough for distances in [0, 1].
- Disc fill that works: phyllotaxis spiral. Radius =
  `rad * sqrt((i + 0.5) / n)`. Direction rotates by the golden
  angle each step using precomputed cos/sin constants
  (-0.7373689, 0.6754903) and plain multiply-add. Exact particle
  count, even coverage, no clumping. Seed only rotates the start.
- Dead end: hash-based random disc fill
  (rejection sampling on hashed pairs). Compiled and passed small
  tests, but coverage clumps and the big blob looked wrong.
  Replaced by the spiral. The hash helper was deleted after.

## 5. WebAssembly interop that works

Template copied from the repo's own bench (`bench/wasm/`):

- Package manifest needs `ffi: Ffi { symbols: ["fluid_*"] }`,
  `entry: "fluid.root"`, `caps: []`. Exports are `@export("name")`.
- Build: `blood build fluid.root --cdylib --target
  wasm32-unknown-unknown -o fluid.wasm`. Needs `wasm-ld` on PATH.
  Result for the fluid sim: 7,234 bytes at the last build.
  Zero host imports. Size grows a little each tuning round.
- A cdylib keeps only exports reachable from the entry function.
  Pattern that works: exported `root(flag)` anchor calls every
  export once on a one-element buffer (bench does the same).
- ABI verified from Node: exports are `memory`,
  `__wasm_call_ctors`, `blood_alloc`, `blood_free`, plus ours.
  Call `__wasm_call_ctors()` once. Allocate with
  `blood_alloc(bytes, 16) >>> 0`. A `mut [T]` parameter crosses
  as `(pointer, count)`. A `u64` parameter crosses as JS BigInt
  (pass `7n`, not `7`). Refresh `Float32Array` views after calls:
  memory can grow (ffi guide warns about this).
- `@repr(C)` struct layout pinned the particle buffer:
  `@repr(C)` line, then `@derive(Copy)`, then `pub struct`.
  JavaScript reads the same buffer as `Float32Array` stride 4.
- Performance measured in Node: 60 steps at 2,048 particles took
  341 ms total (about 5.7 ms per step). Browser checker later
  measured the full page at 60 fps on an RTX 4090.

## 6. Simulation tuning log (what failed, in order)

- Round 1: pressure kick 0.35, momentum share 0.25, swirl 0.55.
  Result: explosion. Screenshots showed droplets across the whole
  screen. Small tests (64 particles) still passed. Lesson:
  small-count tests cannot see scale instability.
- Round 2: pressure 0.05, share 0.15, swirl 0.15, strong home
  spring 0.8. Result: collapse into four small dense balls.
- Round 3: pressure 0.16, share 0.20, home spring 0.25, wider
  containment band, spiral init. Added a 512-particle, 300-step
  boundedness test. All 4 tests pass. Visual recheck pending
  at the time of writing.
- Splash force: kick factor 7.0 lost against momentum sharing.
  Mean spread after 6 steps was 0.00485 vs 0.00500 before
  (shrank 3 percent). Kick 30.0 with measurement at step 3
  passes (spread grows past 1.2x). Lesson: a splash is a peak
  event. Test the peak, not the settled state. Settled goo
  re-coalescing is correct behavior, not a bug.
- Split groups (`drops[..n]`, `drops[n..]`) share momentum only
  inside each group, mirroring the reference snippet shape.
  Cross-group contact is missing by design in round 3.
  Watch for body/spray separation in visuals.
- Round 4 (home anchors): every particle springs to an anchor
  point on a slowly rotating disc, recomputed from its index.
  Screenshot still showed fragmentation: a ring of beads with
  empty centre. Histogram probe in Node localized it: spray
  group correct, body collapsed into annulus 0.04 to 0.08.
- Isolation tests proved anchors exact (zero velocity after
  drift alone, even at 2,048) and pair repulsion sign correct.
  Root cause by elimination: stretched pairs attract. At the
  disc edge, second-shell attraction (diff about +0.3) beats
  first-shell repulsion (diff about -0.05). Surface-tension
  contraction fights the anchor springs and wins.
- Round 5 fix: repulsion only. Stretched pairs get no kick.
  Anchors alone provide cohesion. Histogram then stayed a
  stable disc for 10 simulated seconds. Checker exited 0
  for the first time. Screenshot: one blob, but a flat dark
  disc with rim-only specular.
- Round 6 look pass: harmonic radius wobble (cos2/cos3/sin3
  as polynomials in the unit direction, no trig), droplet
  clusters outside the disc, higher splat gain and brightness.
  Result: irregular kidney blob, bright red, droplet ring
  too regular and dim.
- Round 7: dome normal blended into shading. First attempt
  had flipped signs and put the highlight at the bottom.
  Flipped: highlight moved to upper edge. Lesson: sign of a
  fake normal is invisible in code review, obvious in a
  screenshot. Always screenshot specular changes.
- Drive test (headless mouse): pull-by-hold works well.
  Splash at kick 30 exploded to the walls leaving a hollow
  shell, even though the 64-particle unit test passed.
  Fix: kick 9.0 plus a hard speed clamp (1.2 units/s) in
  drift. Unit tests at small counts do not bound gesture
  forces at full scale. Drive real controls, every time.
- Final direction change: all page text and the red code
  block were removed at the user's request. Simulation
  only. A critic round had asked for the code block.
  The user overrode that. Lesson: settle scope with the
  human before polishing decorations. Verified after
  stripping: final checker exits clean at desktop and
  phone sizes, drive test clean, screenshots show the
  simulation alone.

## 7. Browser checker lessons

- `check_page.py` needs the Python Playwright package installed
  into a temp target (`pip install --target`), never
  `playwright install`. The Chromium browser was already present
  in the Playwright cache.
- Its "blank canvas" verdict fired twice on a mostly black page
  with a small red blob (grey mean about 3). False positive for
  dark scenes: judge screenshots directly, numbers second.
- Console was clean in all rounds: no shader errors, no warnings.
  The drawing pipeline (splat field + shade pass) worked from
  round 1. Every failure so far was simulation tuning, not glue.

## 8. Open and unverified

- Native Windows `.exe` build: unverified in both agents'
  environments. Linux-in-WSL native and WebAssembly are verified.
- `std.f32` trig/sqrt existence: unresolved (see section 4).
- `slice_mut` second-argument semantics: untested beyond full range.
- Final fluid visuals: one held blob, splash swell, pull
  stretch, settle dent, phone layout all screenshot-verified.
  Remaining gaps versus the reference: highlight still rim-
  weighted, droplets dimmer than the originals, outline
  morphs by rigid rotation instead of organic flow.
- Codex works in a separate environment (its report: denied WSL
  access, verifies through WebAssembly). Split that works:
  Codex drafts and tests via WebAssembly, this side validates
  native Linux. Same repo, pinned version, named engines.
