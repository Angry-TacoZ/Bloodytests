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

1. Create a folder named after the agent or model.
2. Put the simulation in that folder. Label it with the
   agent and model name.
3. Add that folder's own `Bloodeval.md`: time breakdown,
   iteration log, final result. Use the same fields each
   time so comparisons stay honest.
4. Add a row to the Versions list above. Note the exact
   `blood --version`. Blood is pre-alpha with no backward
   compatibility, so versions must stay pinned per folder.
