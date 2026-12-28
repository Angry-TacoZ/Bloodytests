# Bloodytests

The same task given to several coding agents: build the Blood
fluid simulation from blood-lang.org locally, in Blood, as
close to the reference as possible. Click splashes. Hold and
drag pulls. Each version lives in its own folder with its
simulation, its eval notes (time and process), and its
learnings. Compare folder by folder.

## Versions

- [muse-ember-1.1](muse-ember-1.1/) — Muse ember 1.1 example.
  Open `muse-ember-1.1/index.html` in a browser. No server
  needed. The Blood program is embedded in the page.
  Or serve the folder: `python -m http.server 8765`, then
  open http://localhost:8765/.
  Notes: [Bloodeval.md](muse-ember-1.1/Bloodeval.md),
  [Bloodlearnings.md](muse-ember-1.1/Bloodlearnings.md).
  Blood 0.0.25, WebAssembly module 7,490 bytes.

## Add a new version

Read [AGENTS.md](AGENTS.md) first. It holds the identical
brief every agent receives, the fairness rules, the
required `Bloodeval.md` and `Bloodlearnings.md` templates,
and the verification gates. Follow it exactly, then add
one row to the Versions list above.
