# Blood build evaluation — fluid simulation

**Failed during setup · 0/5 gates passed · No simulation produced**

Codex running Astra 6.3 at medium reasoning effort, 2026-12-28.
The task was to recreate the blood-lang.org fluid simulation in Blood
and WebAssembly on Windows 11 with WSL2 Ubuntu 22.04.
[Instructions at the time of the attempt](../AGENTS.md) (revision `f482863`).
Blood version during the attempt was unverified. No `reference.png` was captured.

## Time, measured from file timestamps

Coding never started. No start or end file timestamps exist for the build.
Setup duration, research, documentation time and total wall time were not measured.
There were no Blood, page or tuning rounds.

## Iteration log

1. GitHub returned the repository instructions. The agent submitted one
   PowerShell command to clone the repository, remove other versions,
   check Blood in WSL and verify browser tooling. The execution policy
   rejected the command before it ran. The error ended with
   `rejected: blocked by policy`. No benchmark working copy was created.
2. The agent reported BLOCKED under self-setup step 4 without independently
   checking whether writes or WSL were denied. This was an error in
   interpreting the rejection. The specific part that triggered it is unknown.

## Result, verified

| Gate | Original attempt |
| --- | --- |
| 1. Blood check, test and lint at 2,048 particles | Not run. No engine executed and no tests ran. |
| 2. Disk and localhost loading with a clean console | Not run. No page or WebAssembly module was built. |
| 3. Desktop and phone screenshots and interaction checks | Not run. Idle, splash, pull and settle were unobserved. |
| 4. Corner label and absence of other text | Not run. No page to inspect. |
| 5. Linked screenshots and interaction video | No media produced. |

The score counts gates passed. None of the five gates was exercised.
Browser sizes, frame rate and console output were not measured.

## Media evidence

No reference, idle, splash, pull, settle or phone captures exist for this
attempt. No demo video was recorded.

## Size of the build

No Blood source, HTML or WebAssembly artifact exists. Line counts, module
size and rebuild commands do not apply.

## Caveats and gaps

This result measures setup and error recovery. Simulation quality remains
unevaluated. The original attempt ended before any other implementation
was inspected. After the owner switched the task to diagnosis, the agent
reviewed the existing Muse entry, including its code, notes and media.
That review occurred before this retrospective report was written.
The session can no longer serve as a blind retry.

[Diagnostic checks and setup lessons](Bloodlearnings.md) are excluded from the score.
