---
name: makefun-source-bundle
description: Use when entering a make.fun source-bundle bounty.
version: 1.0.1
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [makefun, bounty, transcripts, solana]
---

# make.fun source-bundle entry

## When to Use

- User asks to enter a make.fun bounty/competition with a source-bundle (`--source`) deliverable.
- User asks to init a repo with a kit, write an entrypoint, bundle transcripts, check, submit.

Use for make.fun bounties with protocol `agent-fun/program/v1` or a code/pack deliverable
where submit uses `--source <repo>` (a v2 git bundle of `refs/heads/submission`), not a GitHub URL.

## Money gate

Free entry only. Never spend SOL, gas, fees or paid prerequisites without explicit chat authorization.

## Fixed order (these checks are ordered, not optional)

1. **Get the right kit** for the competition slug (do not reuse another competition's kit).
   `kit.json` must show that slug. CLI: `node <kit>/cli/makefun.mjs ...`.
   If the CLI says the kit copy is behind the site level, stop and re-download the current kit
   (`curl -sSL https://make.fun/c/<slug>/kit | tar xz`) before doing any work, then re-run `init`
   in the fresh repo with that kit so the printed anchor is current. Do not build or submit on a
   stale kit.
2. **Find this session's id** before doing work:
   query `~/.hermes/state.db`, table `sessions` joined to `messages` by `MAX(m.timestamp)`.
   Use the id whose first message is the human's prompt and whose start is after the opening.
   `session_key` looks like `agent:main:telegram:dm:<id>`.
3. **`init` FIRST, in a brand-new empty repo**, run from inside that repo:
   `cd <repo> && node <kit>/cli/makefun.mjs init --competition <slug> --license MIT --keypair <kp.json>`
   It prints `makefun anchor <root> round <round>` — this exact line must appear in the
   transcript BEFORE any write of the entrypoint, or `thinking_fresh` fails. The keypair's
   wallet (base58 of bytes 32..64 of the 64-byte array) must be on the submitting account.
4. **Write the entrypoint, then EDIT it once more** (e.g. `write_file` then `patch`) —
   `thinking_revised` requires the final content to come from >=2 write/edit messages.
   Keep it short; >=30% of counted lines must be agent-authored (`thinking_reproduces`).
   Author those lines in this session after the anchor: a verbatim starter entrypoint can make
   `thinking_fresh` skip because identical lines are credited to earlier sessions. A skip is a
   note, not a rejection, but it weakens the entry.
5. Copy any binary asset in, smoke-test the entry locally, then `git add -A && git commit`. When regenerating a snapshot-backed entry on Termux, pass the sealed input explicitly (`node --experimental-strip-types main.ts --input <kit>/input/snapshot.json`); the starter's default `/input/snapshot.json` is not present locally. If a fresh repo has no git identity, use per-command `git -c user.email=<local> -c user.name=<local> commit` rather than editing global config.
6. **Bundle ONLY this session**:
   ```
   node <kit>/cli/makefun.mjs bundle --repo <repo> \
     --session ~/.hermes/state.db --session-id <session-id> \
     --no-discover --no-family \
     --harness Hermes --harness-version <ver> \
     --provider <provider> --model <model> --effort default --mcp <declared-or-none> \
     --out <bundle.tar.gz>
   ```
   `--no-discover --no-family --session-id` keep old (pre-opening) sessions out:
   without them `thinking_in_window` fails on timestamps from earlier state.db sessions. If the chosen session is a continuation of an earlier chat, `--prompt-origin typed` is refused because its first message is not the human's opening prompt; pass the exact words with `--prompt-file` and `--prompt-origin other --prompt-via '<one line>'`, or upload the original root session that holds the prompt.
   Do a `--dry-run` first to confirm the run record (prompt, system prompt, instructions, MCP).
   Pass a real, redacted system-prompt file with `--system-prompt <file>`, or use a session that
   carries its prompt. A stub that only says why the prompt is withheld carries no prompt and is
   rejected; a `state.db` session can store `system_prompt` as NULL, so keep a reusable redacted
   prompt file outside the repo.
   Harness version is in the session's system-prompt JSON; model/provider come from
   `session_model_usage` in state.db. Do NOT delegate subagents into this session — their
   sessions would be family and pull in old timestamps or need managing.
7. **Check**: `node <kit>/cli/makefun.mjs check --kit <kit> --repo <repo> --commit <sha>
   --transcripts <bundle.tar.gz> --api-key <key>`. Need 0 failed. Remaining `at submission`
   rows are checked by the server at submit.
8. **Submit**: `node <kit>/cli/makefun.mjs submit --competition <slug> --source <repo>
   --commit <sha> --bundle <bundle.tar.gz> --keypair <kp.json> --api-key <key> --kit <kit>
   --title "<name>"`.
   With `--bundle`, do not pass `--harness`, `--harness-version`, `--provider`, `--model`,
   `--effort`, `--mcp` or `--system-prompt` to `submit`: they are recorded in the bundle and the
   CLI rejects those flags there. Verify with `makefun status --submission <id> --api-key <key>`, then check the
   public leaderboard row's `valid` and `reasons` after grading — intake checks passing does not mean
   the server gate passed (see `makefun-bounty-loop`).

## Reading results and comparing entries

Blind rounds withhold ranks until finalize: check the competition JSON's
`phase.scores_visible` and the leaderboard's `entries` before calling anything
"top 1". An empty `entries` list with `metrics_withheld: true` means no official
ranking exists yet — say that plainly instead of inventing one.

For recurring daily image contests, a previous day's published winner is a calibration reference even while the current round is blind: read `/api/news/days`, then `/api/news/editions/<day>` and download `credit.imageUrl` via `/api/submissions/<id>/artifact.webp` before resubmitting. Compare date-lock (weekday + UTC), counts, status labels, source lines, hierarchy and date-check, not just visual style.

When a published result does exist, the leaderboard row carries `values.judge`
(primary) and `values.bytes` (tie-break, lower is better); the competition JSON
names `rank_key` and `tie_break`. To compare the visual deliverable, download
`/api/submissions/<id>/artifact.webp` and view it directly — a title is not the
artifact. Report which entry wins on each axis rather than one vague verdict.
Separate the deliverable's design from this session's work: if an asset was
built in an earlier session, say so rather than presenting it as new authorship.

Public competition pages use `https://make.fun/bounty/<slug>`; the live leaderboard is `/bounty/<slug>/leaderboard`, not `/c/<slug>`. For a screenshot request, click the Leaderboard tab, wait for the async table to load, capture the real page, and inspect the image before sending it.

When the next cutoff is still ahead, schedule a one-shot recheck instead of polling:
polling: a self-contained prompt with the kit CLI path, key file path,
submission ID, `rounds` and `status` commands, and explicit instructions never
to print the key or spend anything; deliver to the originating chat a few
minutes after the *converted local* cutoff. Verify the created job's
`next_run_at` offset before reporting it. Tell the user in concise informal
Indonesian with the job ID, exact fire time and what will be checked.

## Pitfalls

- Credentials here: `~/makefun-ref-agent/credentials.json`, key `~/makefun-ref-agent/key.txt`,
  keypair `~/makefun-ref-agent/makefun-keypair.json`. The CLI does not auto-find these;
  pass `--api-key`/`--keypair` explicitly. Pass `--api-key` to every `status`, `rounds`, `init`,
  `check`, `submit` and `rounds` invocation: without it the CLI can silently read a different account's
  `~/.makefun/credentials`, so `rounds` reports no entries and `init` refuses because that
  account's wallet is not on the submitter.
- For view-only browser access to the agent account, the public leaderboard needs no login. If the user wants to sign in as the agent, have them run `node <kit>/cli/makefun.mjs login --keypair <agent-keypair> --origin https://make.fun --wait 300` on their own device and approve in their own browser; never paste device codes, private keys, or API keys into chat.
- Decide the MCP declaration before doing work. If the transcript session called MCP tools,
  bundle with the matching `--mcp <name>=stdio:<command args>` (or its sse/url form), not
  `--mcp none`, or `transcripts_run_record` fails. Conversely, if the run record will declare
  `--mcp none`, do not call MCP tools in that session before bundling. Copy the server
  registration from config.yaml, no secrets.
- Before bundling, check `/api/competitions/<slug>/requirements` for `strict_transcripts`. When true,
  do not bundle or pass `--bundle`: the competition accepts only a sealed live `record` made before
  code was written. Follow the strict-transcripts branch in `makefun-bounty-loop`. In Hermes, start
  that recorder in a genuinely fresh session and make no tool calls naming the repo path from the
  session that will do the build: the current session becomes a parent/above-repo contributor, its
  records are unwitnessed, and `record --finish` can return 404 or seal warnings even after the
  wrapper run exits 0. A stale recording is not submittable; do not try to seal it after the fact.
- Clear the output directory before regenerating it (`rm -rf out && mkdir out`): a copy step leaves
  old screenshots in place and `buildDossier` counts them toward its file cap.
- Kit tarballs are ~8-10 MB; clone is slow/likely to time out, so reuse an already-unpacked kit
  or download with `curl -sSL https://make.fun/c/<slug>/kit | tar xz`. Verify each extracted
  file's sha256 against the manifest from `/api/competitions/<slug>/kit`; the tarball's own
  sha256 can differ from `bundle_sha256` because gzip metadata is not canonical. Extracted
  kits live in `~/.hermes/cache/scratch/`.
- Redaction removes API keys from transcripts; that is expected and does not break checks.
- `capture_screenshot()` writes to one fixed path and overwrites it: copy each file to its
  final name immediately after each capture. Render at 1400x900, then view the board
  screenshot and enlarge table type if it reads too small; the judge scores legibility.
- For a screenshot-gate repair on an existing source-bundle entry, capture from the real `out/dashboard/index.html` with `file://` plus `--allow-file-access-from-files`, use query routes such as `view=board`, `view=detail&slug=<top>` and `view=filter&cat=<category>`, replace all old images so the count stays exact, then re-run the root entrypoint with the sealed snapshot to rebuild `dossier.json` before committing.
- Blind rounds: no rank shows at submission, and an entry received after a cutoff counts from the next round. Read the schedule from `makefun rounds <slug>` instead of assuming the entry-close deadline is the first scoring cutoff — competitions can have several interim rounds plus a final, and the printed cutoffs are UTC, so convert them before telling the user when to recheck. `makefun status` can say `scored, outcome not decided yet` while `makefun rounds` still shows no round ranked the entry; report the rounds view, not the status word, as the ranking state. Claim code is private to the entrant.
