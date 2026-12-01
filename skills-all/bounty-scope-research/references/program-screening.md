# Screening free, no-KYC security bounties

## Evidence layers

1. **Official information page** — extract status, reward table, KYC line, PoC requirement, responsible-publication category, and payout denomination. Record the final `/information/` URL, not just the landing card.
2. **Official scope page** — record in-scope assets, explicit exclusions, and prohibited testing. A wide scope matters more than a large advertised maximum.
3. **Submit UI** — the program selector, manual program-name confirmation, asset/impact list, and any `Payment required` modal are part of the economics. An information page that omits a fee is not proof of zero fee; verify in the UI or record `fee_unconfirmed`.
4. **Directories/aggregators** — useful for filtering candidate sets (fee, KYC, scope size, response time), never authoritative. Preserve the official URL beside every aggregator row.

## New-program discovery from public inventories

- Keep dated full inventory snapshots; for HackenProof crawl `https://hackenproof.com/sitemap.xml`, extract `/programs/<slug>`, fetch each public program page, and parse `__NUXT_DATA__` into status, activity, `minReputation`, KYC flags, `submissionFee`, `pocRequired`, rewards, scopes, `submittedReports`, and `updatedAt`.
- Diff slug sets against the prior snapshot: `added` means a new slug, while `updated` means changed `updatedAt`, report count, or status. Do not present updated programs as new.
- Gate each added program in order: live/active, reputation gate ≤ current reputation, fee zero, KYC false, payout denomination, PoC requirement, explicit scope and automation exclusions, and deadline. A high reward with a rep, fee, or KYC gate is blocked, not a target.
- Save added/updated counts, raw official pages, and a shortlist; choose one program and scope-lock it before probing.

## Classification before recommending

- **Cash bounty with no KYC**: identity check explicitly not required for payout, no submission fee/deposit/credits, live status, PoC requirement understood.
- **VDP**: free and often no identity check, but pays nothing. Never present it beside cash bounties without the `no bounty` label.
- **Fee-gated bounty**: credits, deposits, per-report fees, or prerequisite paid API credits are spending. Credits are monetary (for example one credit equals one dollar); buying or spending them needs explicit authorization, and a refund conditional on a valid report is not free.
- **KYC-gated bounty**: identity verification to join or to receive payout is a gate, not a small annoyance. Record it as excluded when the user asks for no-KYC options.
- **Invite-only / application-only**: do not treat as joinable.
- **Reputation/signal gate**: some platforms lock the report form until a minimum reputation or signal score is reached. Record the threshold and whether it is earnable for free from profile completion alone; if it needs a prior accepted report, treat it as a cold-start blocker, not a joinable target. Verify the current score on the public researcher profile too: dashboard sessions expire, but `/hackers/<handle>`-style public profiles usually expose rank and points. Record which increments are reachable without an accepted report (profile fields/avatar) and which need user-owned OTP/2FA or a prior report.
- **Profile-completion points**: when avatar upload opens a native file chooser rather than a DOM `input[type=file]`, treat the remaining points as user-action blockers; do not repeat synthetic drop events. On HackenProof the documented profile increments are avatar 30, country 10, bio 20, socials 20 (max 80); 2FA protects the account and withdrawals but grants **no** reputation points. Report increments are Low +10, Medium +30, High +50, Critical +100, Informative +2, Duplicate +5, N/A -5, Spam -20. Clearing a 100-point gate from 80 therefore needs two Low resolved reports or one Medium resolved report, not more profile fields or 2FA. Connecting or linking a payout wallet does not add reputation; it is payout plumbing, not a point source. Ask the user to upload the avatar themselves if needed, treat 2FA as account security only, and re-check the public score at `/hackers/<handle>`.
- **No-account submission platform**: some platforms accept a report with just an email and verify identity only after an award is made. This removes signup/OTP blockers but still carries a later payout identity gate; label both stages separately.

## Shortlist shape

Return one recommended program first with the decisive reason (paying low-severity tier, small web scope, no fee/KYC), then a clearly labeled backup, then lower-confidence candidates with what must be verified. For each row: official URL, status, fee, KYC, PoC, scope, reward range, and blocker. Save the raw evidence and a shortlist file; update the inventory counts programmatically.

## Program-directory payload

- For Web3 platforms that ship their program table in the public HTML (Immunefi uses a Next.js flight payload), parse the payload as a **lead generator**, not as authority: fetch `/bug-bounty/`, replace escaped quotes, extract balanced JSON objects beginning with `{"contentfulId"`, and filter on `kyc === false`, `isPayToSubmit === false`, `pausedAt === null`, `inviteOnly === false`, and a web/app scope in `tags.productType`/`tags.programType`. Keep `payToSubmitFeeUsdc`, `blockedWhitehatLevels`, `proofOfConceptType`, `maxBounty`, `totalPaidAmount`, and `medianResponseTimeInMinutes` in the shortlist row.
- A payload field is not the final gate. Confirm every surviving candidate on its official `/information/` and `/scope/` pages, then in the submit UI; a candidate can be `kyc:false` and still require account verification before submission.

## Account verification gate

- Distinguish **payout KYC** from **account verification / proof of humanity**. A program may say `KYC not required` for payout and still block submission until the account is verified.
- When the submit UI says `This program requires account verification to submit.` only verified accounts are accepted. Record the exact gate and its methods: ZKPassport (NFC passport/ID), Human Passport (web3/social stamps, free, score threshold), and pay-to-verify (spending). For a no-KYC/no-gate request, exclude the program even when the Human Passport route is free; for a no-spend-only request, note the free route and let the user decide.
- The starter-submission counter (for example `3/3 submissions left`) is a quota, not a fee waiver. A fee can still be charged on submission when the program has a per-report fee, so check the UI after program confirmation.

## CertiK Hunt access ladder

- Treat an X/Twitter list of “live CertiK bounties” as a lead only. The public program card is not scope and not authorization; open the official `hunt.certik.com/explore/<slug>` page and its docs.
- CertiK Hunt uses three access rungs: Challenger can enroll in security challenges, Sentinel can read full bug-bounty scope/reward pages, and Vanguard can submit bug-bounty reports. Reports are Vanguard-only; the program's own entry rule is a second gate. Access comes from an invitation code or an approved application with a verified CertiK email; promotions are manual and challenge results are the intended signal. Do not plan a report before the account actually holds the required rung.
- Public bounty scopes and severity tables are usually locked until Sentinel/Vanguard. Record `scope_locked`, `vanguard_required`, program-specific KYC, PoC requirement, max bounty, surface (Web/App vs Smart Contract/DLT) and payout denomination from the public page; do not infer eligibility from the advertised maximum.
- The universal baseline forbids testing deployed mainnet or public testnet code; smart-contract and DLT PoCs must run on a local fork, Web/App needs reproducible steps plus screenshots/recordings/HTTP traces, and automated scanner output without demonstrated impact is out of scope.
- KYC is program-specific at payout: record `KYC Required`, `KYC not required`, or `unknown until access` separately. For a no-KYC user request, exclude Goldfish-style KYC-required programs and do not assume unlisted programs are KYC-free.
- Prefer Web/App programs when the user's strength is web testing; smart-contract $250k pools are misleading if the researcher cannot produce a local-fork Solidity PoC. Challenges are the only format open at every rung and the practical path to build track record.

## Hard stops

- Stop before acknowledging a `Payment required` modal; record amount, unit, and waiver conditions.
- Stop a login that remains in a spinner past a bounded wait instead of repeating attempts; continue from the user's own session and screenshots.
- Wallet-auth targets are chain-specific. Confirm the chain family before attempting authenticated testing: an EVM EOA cannot authenticate a TON/TonConnect dapp. If the program requires a wallet you do not control in the automation browser, record the blocker instead of claiming an authenticated session.
- If an account area sits behind interactive bot verification, record `blocked` and hand that step to the user; do not attempt a bypass or treat a password/vault entry as sufficient.
- Do not submit a report without a runnable PoC and a read-back ticket ID.
