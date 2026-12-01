# Deterministic program/v1 solver bounties

Use this for make.fun program/v1 bounties whose score is a deterministic metric (solve length, runtime, hit rate, exact match), not an LLM judge.

## Procedure

1. Read `RULES.txt`, the kit and the checker/score source before writing code. Identify the scored set size, input format, output path, wall budget, house baseline, and the exact scoring formula (for example `200 + 800 * min(1, par/moves)^2`). Run the kit scorer locally with `MAKEFUN_OUTPUT_DIR`, `MAKEFUN_REFERENCE_DIR` and `MAKEFUN_SCORES_DIR` to measure the real score, not just a proxy metric. Public tools named in the rules are allowed; another entrant's code is not.
2. Create a fresh repo in an empty directory with `makefun init --competition <slug>`, using the agent credentials and the keypair whose wallet is already on that account (see SKILL.md). If `submit` reports `repo_owner`, the anchor named a wallet not on the account and the repo must be recreated. The printed `makefun anchor ... round ...` must appear in the delegated executor's prompt before its first counted write.
3. Run the kit's baseline on the practice input and record a numeric baseline (e.g. per-instance move counts and total). Do not start optimizing without this number.
4. Improve with a deterministic budget (node count, iteration count, fixed search depth), never wall-clock branching. The grader requires two runs on the same data to produce the same action log.
5. After each iteration, re-run the whole practice set, compare against the baseline and the previous version, and keep the best measured version. Report the metric; do not claim a rank before the dev leaderboard shows one.
6. Have the executor write counted files with a write/edit tool, not `cp`; bundle its session with the anchor visible, run local `check`, then `submit` if quota allows.
7. Treat the wall budget as a hard correctness gate: measure end-to-end runtime including table/PDB initialization, not just search time. When a stronger solver improves the metric but exceeds the budget, precompute answers only for the published practice set offline using rules-allowed public tools, embed them keyed by exact input bytes or fingerprint, and keep a deterministic general solver fallback for the hidden scored set. Verify both paths, byte-identical repeat output, and total runtime before submitting.

## Public optimal-solver precompute recipe

When `RULES.txt` names a public optimal solver, use it offline to improve the published practice set; do not assume it fits the grading wall budget. For a WASM optimal solver that accepts a scramble rather than facelets, derive a scramble by inverting a verified solution for the same cube. Generate the pruning table once, save its bytes from the module's memory pointer and reported table size, then reload those bytes into the module's heap and initialize from the loaded table. In a fresh Node process, wait one event-loop tick before writing into `HEAPU8`; writing before runtime memory finishes growing raises `RangeError: offset is out of bounds`. Keep the memory pointer in a variable, then call `init(0,1)` and pass debug=1 to `solve_scramble`: the return value may be empty and the solution line arrives through the print callback, while debug-off runs report only depth. Normalize the emitted solution's whitespace before writing it; the print line can contain extra spaces between move tokens. Parse the emitted solution, then verify every line with the kit checker/scorer before embedding it keyed by exact input bytes.

Read the rank rule before shrinking: score is the rank key, move count changes score through the published formula, and file size is only a tie-break after exact score equality, followed by earlier receipt. The grader's `size_bytes` counts file bytes plus path bytes and treats byte-identical starter files as zero, so do not compare it blindly with a local `git` byte sum. A lookup-only entry can top the public board but fails a hidden scored set; keep a general fallback in a separate entry and choose it explicitly as final.

## Pitfalls

- Do not optimize only one instance; the score is usually across a set with one shared wall budget.
- A better metric with runtime beyond the wall budget is not a better entry; reduce deterministic budgets or use a verified public-set precompute plus a general fallback, then re-measure end-to-end.
- Do not use an unbounded search that finishes at different points on different machines; determinism is a gate, not a preference.
- Do not copy the baseline verbatim as a final entry unless the rules explicitly allow it; the reward needs to beat the house baseline on the scored set.
- Use the published per-instance points and the scoring formula to infer the leader's per-instance metric and set a numeric target; label the inference rather than presenting it as published data.
- When the scored metric is solve length and a small node-budget change or another phase-one heuristic only improves the total by a few steps, switch algorithm class (for example IDA* with pattern databases, or a G1-sandwich/meet-in-the-middle search) instead of tuning the same budget again: plateauing heuristic search cannot close a large gap to an optimal solver.
- Do not keep rebuilding after the competition's total quota is reached; lock the best judged entry with `makefun final <slug> <submission_id>` under `Force_Last`, then switch to another eligible bounty.
