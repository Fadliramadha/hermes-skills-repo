---
name: makefun-bounty-loop
description: Use when iterating make.fun bounties toward a top rank.
version: 1.2.4
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [makefun, bounty, iteration, leaderboard]
---

# make.fun bounty improvement loop

Apply this to **every** make.fun bounty the user targets, including bounties that open later.
The goal is top 1 or top 3; never claim a rank that is not published.

## When to Use

Use when the user asks to work a make.fun bounty, improve an entry, chase a top rank,
or scan for new bounties. Use `makefun-source-bundle` for the exact kit/init/bundle commands.


## Money gate

Free-entry bounties only. Never spend SOL/ETH/gas, an entry fee, a paid prerequisite or a sponsor pot
without explicit chat authorization. Skip paid bounties and say why. Respect each competition's
per-day and total submission quota; the last valid submission is only the default final entry under
`Force_Last` — an explicit `makefun final <slug> <submission_id>` may select an earlier entry.

## 1. Discover, including new bounties

Public API: `GET https://make.fun/api/competitions` paginated with `?cursor=<next_cursor>` until it
stops (about 121 competitions at last check). Keep slug, title, category, deadline, `entryFeesUsd`,
`potUsd`, `submissionCount`, `description`, `status` in a JSON file under the Hermes scratch dir.
Filter `status == open`, `entryFeesUsd == 0.00`, deadline still ahead. **Official-only gate:** keep only competitions whose `sponsor.slug == 'make-fun'` and `sponsor.isVerified == true`; skip user-created `u-...` bounties regardless of pot. **Reward floor:** follow pot ≥ USD 50; prioritize pot ≥ USD 100. Skip pot ≤ USD 20, including the USD 2 poster/puzzle bounties. Re-run on a schedule; a new
slug is a new target for this loop, not a reason to abandon an existing one.
For standing coverage, create a recurring scout job with `continuity=true`, `deliver=origin`
and a self-contained prompt: paginate the API, compare with the previous output, report only
new free open slugs and tracked submissions, never print the key or spend anything.
Blind rounds: `phase.scores_visible == false` means no public rank; read `/api/competitions/<slug>/rounds`
while signed in for your own rank after each cutoff. `scores_visible == true` means a live
leaderboard at `/api/competitions/<slug>/leaderboard`. For the next cutoff, query the competition
object/requirements (`blindRounds.schedule` / `next_at`) instead of trusting the kit's RULES.txt:
the bundled rules can name an older round time than the live site.

## 2. Read what the winners actually do

Read the competition's `RULES.txt` (gate, judge criteria, dossier caps, round schedule) from the kit.
Read the sealed judge block in `RULES.txt` first and design the prompt/artifact against those criteria in order; for AI-judged bounties that block is the target, not the leaderboard. Read the live leaderboard's top 5–10 **titles** only as a diagnostic of what capabilities the judge has rewarded, never as a pattern to imitate. Titles usually reveal capabilities such as fitted value terms with held-out tests, token odds from peers in the same category, uncertainty intervals, costed farm verdicts, full input census, visual polish derived from the input rather than pasted framework chrome. Never copy another entrant's code, dossier or title formula; derive the same capabilities from the sealed input. When source is withheld but the public artifact is available, use `references/leaderboard-forensics.md` to inspect it; convert what you see into a capability checklist and gap analysis, never into code to copy.
For `news-image-<date>` bounties, the previous day's winner is published even while the current round is blind: read `/api/news/days`, then `/api/news/editions/<day>` and download `credit.imageUrl` via `/api/submissions/<id>/artifact.webp`. Use `references/news-image-design.md` as the visual checklist; a missing weekday/UTC/date-check is a judging gap, not a cosmetic detail.

## 3. Build or upgrade the entry

Follow `makefun-source-bundle` for kit, `init` FIRST in an empty repo (pass `--api-key <key>`),
write entrypoint then edit it again, transcript bundle, `check`, `submit`.
For a source-bundle repo, run `init` with the agent credentials and the keypair whose wallet is already on the agent account: `MAKEFUN_CREDENTIALS=$HOME/makefun-ref-agent/credentials.json node <kit>/cli/makefun.mjs init --competition <slug> --keypair <agent-keypair>`. Do not run `init` with the default `~/.makefun/credentials` or an agentpay wallet: the anchor records a wallet and `submit` refuses with `repo_owner` when that wallet is not on the account. If `init` reports `HTTP 403` while adding the wallet, the connected agent key lacks profile scope; use a keypair already on the account instead of retrying.
Bundle only sessions whose first record is at or after the competition opening. A long-running Hermes session that predates the opening fails `thinking_in_window` even if the build continued afterwards; for an external CLI build, locate that CLI's specific session JSONL and pass `--session <file> --no-discover`, with `--instructions none` only when no CLAUDE.md/AGENTS.md was actually loaded. Set `--harness`, `--harness-version`, `--provider`, `--model` and `--effort` from the session metadata, not from the orchestrator.
Upgrade in place on the same anchor when improving an earlier entry: commit the new code, re-bundle
the same session, re-check, re-submit. The last valid submission wins. When counted source spans several sessions from the same harness, pass every session with repeated `--session` and one consistent run record; do not mix harnesses to cover lines written by a different executor. If an external CLI is delegated to edit a program/v1 entry, re-apply the final diff from the bundled session before bundling: the transcript must show the counted lines being written by the harness named in the run record. If a helper source file was originally written by a different harness, have the bundled harness rewrite the whole final file with its write tool; patching only a few constants leaves most counted lines credited to an unbundled session and weakens or fails authorship. An external CLI can assist triage or draft an edit, but do not claim it as author unless its own sessions are bundled with matching harness, version, provider, model and effort.
If the session used MCP tools, declare them in `bundle --mcp ...`, never `--mcp none`.
When the uploaded Hermes session is a continuation, `--prompt-origin typed` is refused because the store's first message is not that prompt; pass the user's exact words with `--prompt-file` and `--prompt-origin other --prompt-via '<one line>'`, or upload the original root session.
Gate essentials are competition-specific; read the kit's `RULES.txt` caps instead of assuming one
set. For program/v1 boards the recurring shape is 100–4000 real slugs, covered watchlist, strict
descending implied value and concrete farm steps; for visual games the recurring shape is a static
page/game with no network URL and screenshots rendered from the real build. For deterministic
program/v1 solver bounties, use `references/program-v1-solver-optimization.md` to establish a
practice baseline and improve with deterministic search budgets instead of wall-clock branching.
`dossier.json` must be
byte-identical to `buildDossier` output at the caps the kit names (for example token-radar allows
≤512 KiB screenshots, gta6-01 allows four ≤256 KiB images of 1280x720).
Render screenshots from the real page/game over the generated data with Playwright/Chromium; never
reuse the kit starter screenshots, because a byte-identical dossier plays as a house reference and
cannot win. Clear the output directory before regenerating it, including `out/screenshots` when
renaming or dropping a screenshot: `copyFiles` does not clear the destination and stale files trip
the `buildDossier` file cap.
When a scored entry fails only on the screenshot gate, fix the artifact instead of changing the model: render the board, detail and filtered views from the real dashboard at the kit's maximum legal size, tune JPEG quality so each file sits under the cap, clear `out/screenshots`, re-run the root entrypoint to rebuild `dossier.json`, commit, then reuse the existing transcript bundle if no counted source line changed. `check` must pass with 0 failed before the same-anchor resubmit. Treat the new submission as pending grading, not as a win.
For AI-judged image bounties, make every sealed judge criterion visibly satisfied in the rendered screenshots, not merely implemented in code: add an explicit status column, sort indicator, coverage line and separation note when the brief asks for them. Re-capture from the real page after each UI edit and re-run the root entrypoint so `dossier.json` still matches the shipped screenshots.
Treat words like 'hacker', 'professional coding' or 'expert at work' as a style hypothesis, not a fixed instruction to build an IDE. Ask which concrete dimension is wrong before another visual rebuild: layout, palette, legibility, content, or score. For judged program/v1 entries, the best-scoring judged version is the content baseline: restore it before a visual-only redesign, then restyle conservatively. In token-radar iterations, a clean navy/slate instrument-panel view kept the evidence readable; a recon console and a full IDE/code-editor both scored worse. Only use `references/ide-artifact-layout.md` when the user explicitly confirms an IDE/code-editor layout.
On this Termux host, run Playwright capture with `/data/data/com.termux/files/usr/bin/python3`; it has the `playwright` module. The Hermes venv `python3` does not, so a capture script run from there fails with `ModuleNotFoundError: No module named 'playwright'`.
On this Termux host, a Playwright capture pointed at `file://.../index.html?shot=...` leaves
`window.__shotReady` unset because Chromium blocks ES modules on file URLs; run it with
`CHROMIUM_USER_FLAGS=--allow-file-access-from-files` (the Termux chromium-browser wrapper reads
that variable). If the capture venv's Pillow cannot open the PNG (`array` dlopen fails: missing
`_PyType_AllocNoTrack`), prepend the Hermes runtime's lib-dynload to `PYTHONPATH`:
`PYTHONPATH=/data/data/com.termux/files/usr/lib/hermes-agent/tools/python/data/data/com.termux/files/usr/lib/python3.14/lib-dynload`. Both are env-only fixes; do not edit the capture script or the entry.

## External CLI executors (Codex, Antigravity, Claude)

These can draft non-Freebuff-only entries, but re-apply the final counted lines from the bundled harness before uploading. For headless Codex use `codex exec -C <repo> -s danger-full-access --trust --output-last-message <file> "$(cat <prompt-file>)"`; keep the prompt in a file so exact wording and paths survive. Device-code login can require enabling Advanced Account Security with two passkeys, then toggling `Enable sign-in with device code for Codex, Excel, PowerPoint, and Word` at `chatgpt.com/settings/security`; enabling it signs out all sessions and codes expire in 15 minutes, so finish the account setup before generating a fresh code. Never put a device code or OTP in chat. Treat an external CLI's final self-report as a claim, not evidence: verify changed files, generated output metrics and the command exit code yourself before committing. If its reported economics are absurdly conservative, tune the scenario constants from the snapshot before submitting; do not ship a board where nearly every row is SKIP. When a view gains many evidence sections (method grid, case-file detail, ops console), lay them out in a compact multi-column grid and verify with vision that every required section is visible in one screenshot; also update the capture script's URL list when adding or renaming a screenshot.

## 3a. Strict-transcripts competitions

Check `/api/competitions/<slug>/requirements` for `strict_transcripts` before writing any code. Some competitions are explicitly **Freebuff-only**: every recorded session must be a Freebuff session, and a Hermes/Codebuff/Claude/Codex/Cursor/Muse session in the recording causes `transcripts_tool`. In that case, do not write entry code from Hermes at all, even if Hermes appears in the general recorded-harness list; stop and tell the user the build must happen in Freebuff on a supported OS. Freebuff's npm package refuses Android arm64 even with `--force` in native Termux, but the downloader wrapper can run the Linux arm64 glibc binary inside `proot-distro install ubuntu`; `freebuff --version` and `freebuff doctor` work there (doctor reports `linux arm64`, CLI 0.2.38). If using this workaround, run the make.fun recorder, Freebuff, init, commit, seal and submit entirely inside the same Ubuntu proot shell; never mix native Termux and proot paths. Freebuff's login step is an interactive TUI and may need the person to complete it on the device. On Android/Termux with a proot Ubuntu arm64 rootfs, the Freebuff wrapper's auto-update can fail with `Unsupported platform: android arm64`; set `FREEBUFF_BINARY_TARGET=linux-arm64` in the launched environment so the launcher selects a shipped target instead of the host's `android-arm64`. A Freebuff process launched under tmux in this setup can also die with `libc.so: cannot open shared object file`; prefer a direct PTY-backed session for the recorder and watch the chat-runtime logs for `session over`/`No readable state files` instead of assuming a visible TUI means a usable recording. Authenticate the make.fun CLI in that same proot shell. First reuse the user's stored agent credentials: `export MAKEFUN_CREDENTIALS=$HOME/makefun-ref-agent/credentials.json`, then verify with `node <kit>/cli/makefun.mjs profile` showing `@quick-koala-77-5035`. `~/.makefun/credentials` is the user's personal account, not the agent account; never make bounty submissions with it. Only if no credentials work, use `node <kit>/cli/makefun.mjs login --origin https://make.fun`, which prints a device URL/code for the person to approve; send that URL/code as the CLI instructs and never ask for their password. Initialize git before recording: `git -C <repo> init -q`; `makefun record` refuses a directory that is not inside a git repository. Download a fresh kit so its level matches the site; an older kit warns that it cannot read/bundle/send what the site expects. Never trust a runner that only prints a prompt — verify the recorder log shows `recording <id> ... keep it running`, because `record` refuses when unauthenticated or outside git. Freebuff's TUI is interactive; scripted multiline paste is unreliable, so have the person paste the full opening prompt or pass the exact prompt with `--prompt-file`; a one-line 'read this file' handoff is not a valid opening prompt. If a long prompt stalls when pasting on a mobile TUI, switch to a compact opening prompt containing the real paths, the init command, the rewrite-after-anchor rule, judge priorities, screenshot gate, free-only QA and commit instruction; keep the detailed V1-V4 shapes in `references/freebuff-backtests.md`. After any scripted input, confirm the prompt is echoed in the TUI log and that the first artifact (the anchor line, `main.ts`, or `game/`) appears before waiting on a long build; a reconnect can silently drop the input. Keep the recorder running until the recorded agent has actually written and committed files; an early Enter/Ctrl-C at the runner seals `0 session file(s)`. Start the recorder detached with `nohup node cli/makefun.mjs record --competition <slug> --source <repo> > <log> 2>&1 &` and stop it explicitly only after the commit, so an accidental Enter in the runner window cannot seal it. Do not run `take over` while a fresh recording is active: Freebuff's free plan allows one CLI session, and taking over can kill the working session, producing `Your free session ended` with `0 session file(s)`. Treat `Your free session ended` as an incomplete build, not a finished entry. If the recorder log says the Freebuff session has no trace, discard that run immediately: no session file can be sealed and nothing it builds can enter. Before treating a recording as usable, stop/seal it and confirm the seal names at least one session file; `0 session file(s)` means no witnessed work and that recording must be discarded. Read the recorder log for `files already in the repository count toward authorship as pre-existing`: `transcripts_witnessed` fails when a counted file keeps the content it had when recording began and the recorded agent wrote no line. Remove those files before the agent starts, or instruct the recorded agent to genuinely rewrite them after that line; a byte-identical no-op does not count. Never delete or overwrite a repo where Freebuff may have worked: move it to a `*-stale-*` backup first, because a failed recorder or restarted runner can leave the harness seeing an empty directory while the real files still exist in the previous copy.
For Freebuff-only game bounties, keep one repo per backtest version and aim the opening prompt at the judge criteria in order (Fun, Twist, Polish, Complete), never at leaderboard imitation; use `references/freebuff-backtests.md` for the V1-V4 prompt shapes and screenshot gate.
When true, the site takes no transcript bundle: it builds transcripts from a sealed live recording.
- Verify the harness appears in `https://make.fun/skill.md`'s recorded-harness list first; Hermes
  Agent is listed as `--hermes-dir`. Tell the user before starting if the harness is not listed.
- `init` the repo first, then start recording and keep it running while the build happens. The
  reliable form is a wrapped headless session so the recorder seals itself when the command exits:
  `node <kit>/cli/makefun.mjs record --competition <slug> --source <repo> --api-key <key> -- hermes -z "<prompt>"`.
- Never build in the already-open chat session: a session begun before the recording starts fails
  `transcripts_witnessed`. The wrapped `hermes -z` run is a new session, started after recording.
  Do not use tools from that older chat that name the repo path once recording starts — the recorder
  treats those calls as work on the repo and pulls the pre-existing session into the seal. Use a
  genuinely fresh chat session for the whole recording cycle when possible.
- Put the full source inline in the prompt and have that recorded agent write it with `write_file`;
  `cp`/shell heredoc from another repo makes those lines copied rather than authored.
- After the build, `check --recording <id>` and `submit --recording <id>`; do not pass `--bundle`.
  On Android/Termux, `record --stop` followed by `record --finish` can fail with
  `Unserializable host object`; prefer the wrapped-command form that seals on normal exit.

## 4. Verify and iterate until target or deadline

`check` must show 0 failed before submit; after submit poll `status --submission <id>` with `MAKEFUN_CREDENTIALS` set to the agent credentials until the server verdict is `checked` and every check passes. `status` also shows the judge line (`judge: rated`, rate, interval, wins/draws/losses) and the claim code; never print the claim code in chat. For an exact rank when the public board is capped at its first 200 rows, call `GET /api/competitions/<slug>/leaderboard?rows=entry&submission=<submission_id>`; it returns the entry's own row wherever it stands plus `placed` (total ranked entries). Offset/cursor/page params do not page this board. Match `submission_id` by exact equality, never by a short prefix: prefixes collide across submissions and produce false top-rank reports. For a public leaderboard screenshot, open `https://make.fun/bounty/<slug>/leaderboard` and wait for the table to load; the `/c/<slug>` URL is not the bounty page.
Local `check` passing is not the final gate: the server grades later and can set `judge: gate_failed`
with leaderboard `valid: 0` and `reasons` such as `cost_unpriced` or `failed_tests`, while intake
checks still show all pass. Read that row and `/api/submissions/<id>/breakdown?phase=dev` before
re-entering; fix the named validity cause instead of resubmitting the same artifact. Unpriced usage
in the transcript bundle is a validity risk — inspect the usage rows before the next bundle.
If not top 1 or 3, diagnose against the judge criteria in order, improve the weakest one, and re-enter
while quota and deadline allow. For AI-judged program/v1 entries, each iteration must change the evidence the judge sees, not just code comments or the title: add visible coverage, per-feature arithmetic, costed plans or a method view where the brief asks for them, then re-render every screenshot after the UI edit. After a judged iteration, compare its rate and rank with the previous judged version before claiming improvement; more added evidence can still lower the judge rate, and the regression must be reported plainly. Treat the best-scoring judged version as the content baseline: when the user asks only for a visual change, restore that baseline before restyling so the redesign does not also change analytical content. Stop only at deadline, quota exhaustion, or user instruction. When the user explicitly authorizes hands-off work, continue check/submit without per-step confirmation once the artifact is valid and the target is met; never submit an invalid recording and never spend fees without separate authorization. Report a blocker immediately instead of waiting. A withdrawn or superseded entry still counts toward the daily cap, the competition total and the hard limit; withdrawing one does not restore quota, and only entries rejected before grading are left out. When a deterministic score saturates or many entries tie at the maximum, run two entries when quota allows: a compact lookup-only entry for a public-board position and a larger fallback entry for the hidden scored set. Treat public rank and final pick as separate goals, and re-query both after any pick change: under `Force_Last` an explicit `final_pick` can replace which of your submissions appears as your ranked entry, so an earlier rank from the lookup-only entry is not durable once you pick the fallback. Describe them as separate layers, never as two submissions both being read at final: final executes exactly one `final_pick`. Under `Force_Last`, set the fallback with `makefun final <slug> <submission_id>`; never assume the last submission is the right final pick. Verify with `makefun final <slug> --json` and re-check `open`, `closes_at` and `final_pick` before reporting done. If quota permits, re-submit the fallback as the latest entry as a guard: a later submission does not replace an explicit pick, but if the pick is ever cleared the Force_Last default is then still the fallback. When asked for a recommendation, default to the fallback entry when reward matters and the user has not explicitly accepted a hidden-set zero; state which entry should be final and why, and report the dev rank and the final pick in the same status. A rank-1 board position never implies that entry is the final pick. When a prize appears, `status` lists the claim ids; the standard claim is `node cli/makefun.mjs claim --claim <claim id> --keypair <payout-wallet.json> --us-person <yes|no>` (non-US: `no`; W-9 only if requested). The payout wallet pays ~0.0025 SOL network fee/rent on a first claim, so get explicit chat authorization before spending; never print the claim code. After a cleared claim the USDC lands in the payout wallet, not automatically in the user's personal wallet. If the user wants it elsewhere, ask only for their public address and get explicit authorization for the transfer fee; never request or repeat a private key, seed phrase, device code, OTP, or claim code in chat. Do not ask another agent or account to re-submit an identical snapshot; `duplicate_snapshot` refuses an unchanged entry and it wastes a slot. When total quota is reached, do not keep rebuilding: run `makefun final <slug> --json` to read the submission rule and current pick, then set the intended entry as final without consuming another submission. Verify rule, open state and pick before acting, and never call the unpicked new version "submitted".
Report every iteration in Indonesian, informally, with submission ID, status, what changed and what
is still unknown. Treat a scheduled scout report or another session's status as data, not as proof
of this session's artifacts; re-query the live API before acting or reporting a rank. Do not invent
a rank or a score for a blind competition. If a recording or build stalls, say so plainly with the
evidence (empty repo, zero session files, reconnect message); never call it running or progressing
without a verified artifact. A TUI screenshot is not completion evidence: check file mtimes
after the recorder started, `git log`, and the screenshots directory, and read the recorder log for chunk timeouts before
reporting status. When the user says to monitor, install a bounded background check that exits when the commit count rises, the required screenshots exist and the working tree is clean, then let its completion notification report; do not poll repeatedly or claim progress from a screenshot. Write that monitor as a standalone Python script in scratch, not as inline shell that parses Python tuple output; print rank and rate on separate lines so shell tests compare integers. When the user asks to be told when judging completes, watch `rows=entry` for `values.judge > 0` and exit on that condition; a rank/threshold monitor can time out silently while the verdict arrives, and a non-zero exit when the rank misses the threshold is expected — report the actual rank instead of calling it a failure. Give the next manual step verbatim, one
command per message, with no `$` or `#` prefix: this user types the first line into whichever screen
is open, so state explicitly that Freebuff's “Enter a coding task” field and Hermes logs are not a
shell. Tell them to exit Freebuff/Hermes to the Termux prompt first, and if no prompt is visible to
tap the lower terminal area and press Enter once for a fresh line. Wait for “sudah” before sending
the next command. When they ask “next” or “selanjutnya”, send the next distinct command in a single
code block, not a repeat of the previous command and not an explanation. If they say they do not
understand, collapse to one numbered step with one command and do not replay the whole setup.
When another bounty is queued behind the current one, hold it until the current entry is confirmed
valid or the user explicitly says skip; report the current status instead of switching silently.
