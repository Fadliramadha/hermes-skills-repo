# Leaderboard forensics for program/v1 bounties

Use this when a public competition has a live leaderboard and you need to understand why the top entries score well, without copying them. The goal is a capability gap list for the next iteration.

## Fetch the public evidence

1. `GET https://make.fun/api/competitions/<slug>/leaderboard` with no `rows` parameter. `rows=top` is not a valid value. Each top row carries `rank`, `submission_id`, `title`, judge value and reasons.
2. `GET https://make.fun/api/submissions/<submission_id>` for metadata: owner, `source_withheld`, `access` flags, and `scores[].performance.judge` (`win_rate_micro`, `wins`, `draws`, `losses`, `artifact_sha256`, `artifact_bytes`). `cost` and `authorship` may be withheld; do not infer from them.
3. `GET https://make.fun/api/submissions/<submission_id>/artifact.webp` for the public rendered artifact. Save it under scratch and inspect it with `vision_analyze`.
4. `GET https://make.fun/api/submissions/<submission_id>/breakdown?phase=dev` for check aggregates when needed. Transcript/source endpoints may be forbidden; do not depend on them.

## Screenshot the live board

When the user asks for a screenshot of ranks, use the public bounty page, not the API JSON. Get the canonical path from the competition object's `url` field (`/bounty/<slug>`); open `https://make.fun/bounty/<slug>`, click the `Leaderboard` tab, wait for the async table to finish loading, enlarge the viewport if needed, then capture. The board URL is `/bounty/<slug>`; do not guess a `/c/<slug>` route. Read the visible rank, score and size columns from the rendered table, not from a short submission-ID prefix.

## Extract a capability checklist

From the title and artifact, list only evidence classes, for example: per-term held-out survival tests, probability calibration with Brier vs baseline, honest percentile intervals, integrity strip, full input census with explicit lanes, net-of-fees economics with an hourly benchmark, scenario controls, and exports. Record the visible numbers only as calibration of your own derived metrics.

## Gap analysis rule

Compare capability presence against your own artifact, not aesthetic style and not leaderboard pattern imitation. If a capability is missing, implement the same *kind* of evidence from the sealed snapshot: derive thresholds, coefficients and scenarios from the input file, never from the other entrant's values. Report the gap as "what evidence the judge can see" rather than "which code to copy".

## Pitfalls

- `source_withheld: true` until the deadline means the repo cannot be cloned; artifact forensics is the only legitimate source of comparison.
- A high judge rate with `partial_usage_lines` or `cost_unpriced` is still a validity risk; read the row's `reasons` before treating the entry as a clean target.
- Do not paste another entrant's title formula, dossier text or coefficient values into your entry; reproduce the evidence class from your own data.
