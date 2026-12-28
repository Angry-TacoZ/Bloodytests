# Blood learnings

Codex GPT-6.3 Astra Medium — Run 2 · blood 0.0.25 (store vintage #e480e909) · Windows 11, Ubuntu-22.04 under WSL2.

## Setup that works

Use the existing /home/angrytacoz/.blood/bin/blood, ~/wrap/clang with ~/sysroot for native tests and ~/llvm/bin/wasm-ld for WebAssembly. No new Linux packages. Start every WSL shell with

```bash
export PATH="$HOME/wrap:$HOME/llvm/bin:$HOME/.blood/bin:$PATH"
blood --version
which clang wasm-ld blood
```

The commands below preserve the original working-copy name. The version folder is now `codex-astra-6.3-medium-run-2`.

The initial combined setup and then the standalone recursive removal were rejected with `rejected: blocked by policy`. The owner authorized this fresh checkout instead, from C:\Users\angry\bloody-work in PowerShell.

```powershell
git clone --quiet --no-checkout https://github.com/Angry-TacoZ/Bloodytests.git codex-gpt-6-work-sparse
Set-Location codex-gpt-6-work-sparse
git sparse-checkout set --no-cone '/AGENTS.md' '/README.md' '/assets/'
git checkout --quiet
```

Python gave `ModuleNotFoundError: No module named 'playwright'`. In an isolated scratch directory I ran `npm install playwright --no-audit --no-fund` (1.66.1). Default launch reported `browserType.launch: Executable doesn't exist at C:\Users\angry\AppData\Local\ms-playwright\chromium_headless_shell-1260\chrome-headless-shell-win64\chrome-headless-shell.exe`. Using `chromium.launch({channel:'chrome'})` worked. I ran `npx playwright install ffmpeg` for recording and used installed FFmpeg 8.1.1 for conversion.

## Project layout and daily commands

Only package.blood and fluid.blood are compiler inputs. Run from their directory. Use `blood check` between edits. For the finish gate use the [complete rebuild](Bloodeval.md#result-verified), then open index.html from disk and from localhost. The page contains its own module. A loose fluid.wasm is intermediate output.

Run the block in Bash with LF endings. Sending a here-document through PowerShell to bash -s left a carriage return on its terminator. Symptoms were `NameError: name 'PY' is not defined` and then `bash: line 14: $'\r': command not found`. Filtering the pipe with `tr -d "\r" | bash` in WSL fixed both. A nested single quote in an earlier grep also made PowerShell interpret target as a command.

## Syntax rules, learned from the compiler

- `blood guide list` revealed ffi and language. The guide rejected wasm and math as topics. `unknown command 'init'` suggested blood new. I wrote the small manifest directly.
- Before creating it, blood show reported `no Blood workspace or package found`. In the package, `blood map --sig "std.math.*"` returned `error: no match for 'std.math.*'`. Search "std.*" instead.
- The language card and successful native build confirm that let variables can change, mutable slices need mut at declaration and call, and numeric conversion uses methods such as i.to_f32(). Use 0..COUNT for an exclusive upper bound. The testing card shows named test blocks with assert.
- The first manifest failed with `Package has no field 'common'`. Removing that field worked. An initial check passed but the build said `a package that names C symbol seed (named in fluid.blood) must declare the ffi it writes`. List every exported name in the manifest.

## Numbers and math

The installed std signatures include f32.sqrt, f32.sin, f32.cos and std.hash.mix64. I used the first three directly. The spiral uses a rounded golden angle of 2.399963 radians. A small offset inside the square root prevents division by zero. No numerical accuracy benchmark. The shader uses a separate fractional hash for screen grain and stars. No random input in Blood.

## WebAssembly interop that works

`blood build fluid --target wasm32-unknown-unknown --emit cdylib -o fluid.wasm`

Package name fluid, ffi: Ffi { symbols: ["seed", "advance"] }. Each @export names a public function. The ffi guide describes a slice as an address and an element count. Node confirmed memory, __wasm_call_ctors and blood_alloc were exported without extra linker flags. Call the constructors once and allocate 49,152 bytes aligned to 16. Pass the address and 12,288 floats to seed and advance. Each 24-byte record contains x, y, vx, vy, rest x, rest y. WebGL reads the first pair with a 24-byte stride. Refresh the view every draw. One allocation lives for the page lifetime. The guide maps u64 to BigInt across the boundary. Here u64 indices stay internal.

120 simulation steps per simulated second, frame delta capped at 100 ms. Measured localhost checker elapsed to the settled capture was 8.450 s including scheduled waits. Render FPS and isolated step cost not measured.

## Simulation tuning log

1. [First idle](shots/r1.png) and [pull](shots/r1-pull.png). Spiral body of 1,920 plus 16 groups of eight. Vertical profile 57 + 21 cos, satellite spread 4–20, footprint diameters 76/48. Drag gain 68 and splash 880 ± 310 produced a strong ring but excessive compression. Keep the topology, revise the forces and fuzzy satellites.
2. [Second idle](shots/r2.png) and [pull](shots/r2-pull.png). Profile 42 + 20 cos with raised left tip, drift amplitudes 9/10/4 instead of 13/14/8, spread 1–9, diameters 72/42. Added local momentum exchange at offsets 55, 89 and 144 and repulsion below four units. Gain 49, splash 745 ± 275. Darker center, fewer bright stars and wider reflection. Keep the cleaner edges. Beads still looked too similar.
3. [Third idle](shots/r3.png). Profile 36 + 22 cos, sixth-power tip lift, spray diameters 28–55, highlight falloff 16/42 with center at 0.50, grain 0.76. Changed pull to a constant 18 plus distance-weighted 31 to retain reach. Keep for visible variation, broader sheen and a clean [settle](shots/settle.png).

## Browser checker lessons

Use a real pointer down and up even for a click. Queue the impulse separately so an up before the next frame cannot erase it. Capture while the pointer is still moving. A clean console missed the fuzzy first-round satellites. Check the image as well. A touch tap in phone emulation visibly opened the center. No checker false positives observed.

## Open and unverified

No physical phone, Safari, Firefox, native Windows compiler, sustained stress test or quantitative match to the reference motion. The neighbor set approximates local coupling and can miss new neighbors after a big displacement.
