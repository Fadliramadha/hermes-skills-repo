# Freebuff-only game bounty backtests

Use for competitions whose requirements set `strict_transcripts` and require a Freebuff session.
The build must happen in Freebuff; Hermes must not write entry code. Run each backtest in a
separate repo so a failed or sealed recording never contaminates the next attempt.

## Judge brief

For a voxel-sandbox style game the judge brief ranks pairwise, sees a screenshot sheet first and
a source outline second. Priorities in order:
1. Fun — generated world, break/place blocks, reason to explore, responsive controls, challenge,
   score or goal worth chasing. Non-playable loses.
2. Twist — one genre rule bent so it changes play and what a good build is; a reskin loses.
3. Polish — own art and sound, clear feedback, deliberate look; no copied IP.
4. Complete — title screen, HUD with goal/score, a fail state, restart, no dead ends, screenshots
   that show what the code does.

Read the kit `RULES.txt` for the actual caps. For the voxel game brief use 3-4 real PNG/JPEG
screenshots, each <=256 KiB, long side <=1280, short side >=480, in the order shown in the kit.
Screenshots must be browser renders of this build, never composited or borrowed.

## V1-V4 prompt shapes

- V1 own build: one original twist, complete loop, self-score 1-5 on each criterion, fix the
  weakest once.
- V2 BugTraceAI-assisted: after the first playable build, generate concrete failure cases against
  Fun/Twist/Polish/Complete (softlock, unresponsive controls, missing fail/restart, misleading HUD,
  IP-like assets), reproduce the top failures locally, patch, re-render. Use only free/local
  models; never pay for a provider or scan external sites.
- V3 full REA: after the first playable build, run static triage on the shipped game JS/HTML,
  map imports/state/input/render/HUD/fail paths, label candidates OBSERVATION / CANDIDATE /
  VALIDATED, fix the top three real issues, re-run and re-render.
- V4 combination: build, REA static triage, BugTraceAI adversarial QA, judge-criteria self-score,
  fix the lowest criterion once, then final gate check and commit. Recommended when only one
  entry can be submitted.

## Operating rules

- Substitute real repo/kit/keypair paths into the prompt before asking the person to paste it; a
  generic `<REPO>` placeholder in the opening prompt wastes the first session.
- The opening prompt must be the person's actual words in the Freebuff input box. A one-line
  handoff like "read this file" is not a valid opening prompt unless the submit step supplies the
  resolved prompt via `--prompt-file`.
- Start the recorder before Freebuff; verify its log says `recording <id> ... keep it running`.
  Run `init` inside that Freebuff session before writing any file.
- A reconnect that drops scripted input is invisible until you check both the TUI echo and the
  first artifact. If the prompt was not echoed, have the person paste it again rather than waiting.
- Preserve any previous repo as `*-stale-*` before retrying; do not delete work that may still be
  the only copy of an earlier Freebuff build.
- A platform-inspired landmark is optional polish: draw it in code, never copy or download the
  official asset, and never let it replace the twist.

## Mobile paste fallback

When a full V4 prompt will not paste into the Freebuff mobile TUI, send a compact prompt instead of
waiting. It must still contain: the real repo/kit/keypair paths, the exact `init` command, the rule
that every counted file must be written again after the anchor, the complete-loop requirements, the
judge priorities, screenshot caps, free/local REA + BugTraceAI QA, self-score, gate check and commit
instruction. Keep it under roughly 4k characters; the full V1-V4 shapes stay in this file.
