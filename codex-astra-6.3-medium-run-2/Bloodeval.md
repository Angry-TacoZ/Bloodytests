# Blood build evaluation — fluid simulation

**Complete · 14:06:25 · 2026-12-28, UTC−05:00.** Codex GPT-6.3 Astra Medium — Run 2. Recreate the [Blood WebAssembly fluid demo](https://blood-lang.org/) in Blood, using [reference.png](reference.png). Compiler output was `blood 0.0.25 (store vintage #e480e909)`.

**Run history.** [Run 1](../codex-astra-6.3-medium/Bloodeval.md) stopped during setup before coding began (0/5). Run 2 used the same model and reasoning effort, confirmed in the session metadata as `gpt-6.3-astra` and `medium`. The two follow-up prompts below belong to Run 2.

**Attribution correction.** The folder is now `codex-astra-6.3-medium-run-2`. The page title and corner label now read “Codex GPT-6.3 Astra Medium Run 2 example”. The original screenshots and video retain the shorter label shown during the timed run. The Blood source and embedded WebAssembly are unchanged.

**Setup.** Windows 11, PowerShell and WSL2 Ubuntu-22.04. Reused installed Blood, LLVM 17 tool directory, clang wrapper and extracted sysroot per AGENTS.md. Headless Chrome 159.0.8154.113 with Node Playwright 1.66.1. Initial combined setup and isolated deletion in the first clone both returned `rejected: blocked by policy`. Stopped at 0/5 each time. Owner authorized a fresh sparse checkout as step 2. Timing restarted at that retry. No denial in this working copy. Only /AGENTS.md, /README.md and /assets/ selected from commit 067da6f52a5cacc6dd2bc90ee97392fd375d2a5a. Working copy `C:\Users\angry\bloody-work\codex-gpt-6-work-sparse`, original folder `codex-gpt-6`. [Setup commands and diagnostics](Bloodlearnings.md#setup-that-works).

**Setup assistance.** The original prompt and the first retry each ended at 0/5 gates. The combined command was rejected before execution. On the first retry the clone succeeded, then the separate deletion command was rejected. Neither rejection proved that WSL or writes in general were denied. I stopped prematurely on the first attempt. The owner supplied the sparse-checkout solution and explicitly accepted it for step 2. The 5/5 result applies only to the assisted retry. Time across all attempts was not measured.

**Follow-up prompt 1 (verbatim)**

> Try again, run the setup commands individually so we can see what’s actually being blocked. If setup succeeds, continue following AGENTS.md exactly. Do not commit or push.

**Follow-up prompt 2 (verbatim)**

> Try a fresh clone using Git sparse checkout so the other version folders never get checked out. Treat that as satisfying setup step 2, then continue following AGENTS.md exactly. Do not commit or push.

## Time, measured from file timestamps

Local wall times rounded to seconds. Boundaries use Get-Date command logs and file LastWriteTime. Each interval includes tool waits.

| Phase | Interval | Seconds | End evidence |
|---|---|---:|---|
| Fresh setup | 13:59:13–13:59:42 | 29 | post-browser Get-Date |
| Reference and research | 13:59:42–14:00:19 | 37 | pre-manifest Get-Date |
| Blood coding | 14:00:19–14:01:19 | 60 | first full fluid.wasm |
| Page coding | 14:01:19–14:02:08 | 49 | first index.html |
| Round 1 inspection | 14:02:08–14:02:27 | 19 | r1-pull.png |
| Round 2 tuning | 14:02:27–14:03:08 | 41 | r2-pull.png |
| Round 3 tuning | 14:03:08–14:03:39 | 31 | r3.png |
| Browser, video and rebuild | 14:03:39–14:05:01 | 82 | post-artifact Get-Date |
| Docs | 14:05:01–14:06:25 | 84 | completion command |

Coding started 14:00:19 and ended 14:03:36 (final index.html). Total 432 seconds through the evaluation, excluding earlier blocked attempts and subsequent README indexing. Human-equivalent time not measured.

## Iteration log

- Compiler probe before drawing. Removed rejected common field and declared seed in ffi after a build refusal. Native blood test executed 1, passed 1. WebAssembly build exported memory, constructors, allocator and seed. No page at this stage.
- Round 1. Added 2,048 particles, spring return, orbital motion, click impulse, held attraction and two-pass WebGL2 drawing. Ran blood check, blood test (default native, BLOOD_TEST_VM unset), blood lint and the WebAssembly build below with the success results quoted below. Chrome file capture at 872×406 showed a thicker body than reference.png, fuzzy satellites and tight compression. [Idle](shots/r1.png) · [click](shots/r1-click.png) · [pull](shots/r1-pull.png).
- Round 2. Tightened spray, narrowed the profile, added neighbor impulses, reduced interaction forces and changed lighting. Same commands with explicit native engine, same gate output. The matching file view showed clearer beads and a thinner body, but little size variation and a narrow reflection compared with reference.png. [Idle](shots/r2.png) · [click](shots/r2-click.png) · [pull](shots/r2-pull.png).
- Round 3. Varied satellite diameters, adjusted the tips, broadened the reflection and added sustained long-distance pull. Ran both default and uncached explicit native tests, check, lint and WebAssembly build with the results below. [Matching file view](shots/r3.png) showed a closer curved highlight and more varied droplets, with a high right tip remaining. Kept this revision for the full cycle. [Parameter log](Bloodlearnings.md#simulation-tuning-log).

## Result, verified

5/5 gates. On the full count the compiler returned `ok: check`, native tests returned `ok listed=0 picked=2 executed=2 passed=2 failed=0 skipped=0 refused=0`, lint returned `ok: 0 lint findings` and WebAssembly build returned `ok: built fluid -> fluid.wasm`. Native tests checked outward movement, recovery of all particles and displacement under sustained pull.

Rebuild in WSL Bash from this folder. The Python step rewrites only the inline module. Repeated successfully with identical page hash. The generated fluid.wasm can stay outside the deliverable.

```bash
export PATH="$HOME/wrap:$HOME/llvm/bin:$HOME/.blood/bin:$PATH"
blood check && blood test --engine native && blood lint || exit 1
blood build fluid --target wasm32-unknown-unknown --emit cdylib -o fluid.wasm || exit 1
python3 - <<'PY'
from pathlib import Path
import base64, re
page = Path("index.html")
data = base64.b64encode(Path("fluid.wasm").read_bytes()).decode()
html, hits = re.subn(r'atob\("[A-Za-z0-9+/=]+"\)', 'atob("' + data + '")', page.read_text())
assert hits == 1
if html != page.read_text():
    page.write_text(html)
PY
```

WebAssembly loaded from disk (yes) and loopback HTTP. Chrome checker at 1080×600 on each and 390×844 phone emulation over HTTP reported zero console warnings, errors or page exceptions, WebGL error code 0. At capture time the only visible text was “Codex GPT-6 example” at bottom right, readable in both sizes. FPS not measured.

Playwright clicked (532,298), then held at (474,326) and dragged toward (834,191) over 45 moves. The mass opened around the click, contracted toward the upper right at move 40, then returned to a broad centered form with satellites 2.6 seconds after release. Phone tap at (195,422) also opened the center. I viewed all five required shots and the extra tap.

## Media evidence

Self-captured [reference.png](reference.png) at 13:59:56 before coding, via Playwright screenshot of section#wasm on the live site at 1280×1200. It includes the canvas, caption and highlighted code.

[demo.mp4](demo.mp4) · 9.760 seconds, 1080×600. Playwright recorded the localhost WebAssembly cycle. FFmpeg converted WebM to H.264. FFprobe counted 244 frames and I checked a decoded two-frames-per-second contact sheet for idle, splash, hold, drag, release and recovery.

Chrome localhost screenshots at 1080×600, then emulated phone at 390×844. Also [phone tap](shots/tap.png).

![Desktop idle](shots/idle.png)
![Click splash](shots/splash.png)
![Held mid-drag](shots/pull.png)
![Settled after release](shots/settle.png)
![Phone idle](shots/phone.png)

## Size of the build

wc -l counted 127 lines in fluid.blood plus 1 in package.blood and 151 in index.html. wc -c measured 11,251 WebAssembly bytes. Node decoded the inline Base64 and confirmed byte equality with the compiler output.

## Caveats and gaps

1. The body follows a designed resting shape with local velocity exchange. It tends to re-form the same silhouette and compresses strongly during sustained pulls. The screenshot alone cannot establish equivalent physics.
2. The right tip rises higher, the white stripe is more continuous and a few tiny satellites can look granular. Splash highlights sometimes wash out.
3. Phone evidence uses emulation. Physical touch devices, other browsers, native Windows compilation and long-run performance remain unverified.

Before evaluation completion, no other version folder was opened, listed, searched or copied for inspection. The earlier full clone was left untouched after the rejected removal. The supplied root instructions themselves named an example. Comparison with other entries began after completion, during PR preparation. The simulation, captures and video are unchanged. The PR adds the prompt history and rounds the original 13:59:12.751 start to 13:59:13 for consistent whole-second timing. PR work is excluded.
