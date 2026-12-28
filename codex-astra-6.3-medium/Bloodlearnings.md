# Blood learnings

Codex, Astra 6.3, medium reasoning effort. Windows 11 and WSL2 Ubuntu 22.04.
All successful checks below occurred during the later diagnostic run.

## Setup that works

A separate clone succeeded under the designated working directory.
Git sparse checkout placed only `AGENTS.md`, `README.md`, `assets` and
`.git` in the working tree. This was a diagnostic alternative to the
original deletion step. The original combined command was rejected with
`rejected: blocked by policy`.

The diagnostic checkout used these commands with `$p` set to a fresh
destination. Each command succeeded and Git reported a clean working tree.

```powershell
git clone --no-checkout https://github.com/Angry-TacoZ/Bloodytests.git $p
git -C $p sparse-checkout set --no-cone '/AGENTS.md' '/README.md' '/assets/'
git -C $p checkout
git -C $p status --short
```

Git history still contains the other versions. The fairness rule against
inspecting them remains necessary.

From PowerShell, this command selected the installed Blood toolchain and
Clang wrapper successfully. An earlier invocation lost the PATH quoting
and Bash reported a syntax error at a parenthesis.

```powershell
wsl.exe -d Ubuntu-22.04 --exec bash -lc 'export PATH="$HOME/wrap:$HOME/llvm/bin:$HOME/.blood/bin:$PATH"; blood --version; command -v clang'
```

Blood reported `blood 0.0.25 (store vintage #e480e909)`.
Clang resolved to `~/wrap/clang`. The existing WSL
installation provided Blood, LLVM and the native build environment.

## Project layout and daily commands

The only native verification used the existing Muse project after the
attempt ended. In WSL with the PATH above, `blood check && blood test --engine native && blood lint`
returned check OK, 8/8 native tests passed and zero lint findings.
None of these checks exercised a Codex submission.

## Syntax rules, learned from the compiler

No original Blood code reached the compiler.

## Numbers and math

No math functions were implemented or evaluated.

## WebAssembly interop that works

No Codex module was built. Interop and performance were not measured.

## Simulation tuning log

No tuning rounds occurred.

## Browser checker lessons

The default Python environment could not import Playwright. Cached
headless Chromium captured a test page directly. This verified screenshot
capture only.

## Open and unverified

The policy response did not identify the rejected subcommand.
Check setup operations separately before concluding that writes or WSL
are unavailable. No change to the benchmark procedure was tested in a
fresh blind run.
