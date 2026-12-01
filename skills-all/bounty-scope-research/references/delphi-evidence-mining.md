# Delphi / Gensyn evidence-mining contests

## Classification

- Participation quest, not a security bounty. Accepted evidence pays USDC.e and does **not** add HackenProof reputation. `Resolved` is a HackenProof report status; Delphi receipts use `judged`, `rejected`, `failed`, `unverifiable`, or queued. Clarify this vocabulary before starting so a user asking for “resolved” is not silently redirected to a different platform.

## Access order (hard sequence)

1. Create or sign in to the Delphi account at `delphi.fyi` first. Use the wallet/method that will own the account. Record the Delphi wallet address shown in the profile; it can differ from the external wallet address (for example MetaMask).
2. Register on DoraHacks with that exact Delphi wallet address and a display name. Email-only registration or a different wallet is not competition access. Access sync can take up to about fifteen minutes.
3. Sign in to `api-access.delphi.fyi` the same way and create a **Mainnet** API key. Store it locally as `DELPHI_API_ACCESS_KEY`; never paste it into chat, a report draft, or a transcript bundle.
4. Fetch `GET /v1/terms`, show the user the terms link/version, and POST acceptance only after explicit approval. Never accept terms on the user's behalf.

## Reading the key

- Verify and use the key in the same execution context: a shell export is not guaranteed visible to a separate Python kernel or to a later shell call. When a secret is present, check and consume it in one context rather than assuming persistence.
- Call `GET /v1/limits` with `Authorization: Bearer <key>`, a descriptive `User-Agent`, and `Accept: application/json`. An `invalid_request` about the header is a format/context problem; fix that before treating the key as bad. A 401 or 403 with `no_delphi_account` means the wallet has no Delphi account: follow the official key-recovery path rather than asking for a new key first.
- The key is account-scoped: limits, standing, and bounties belong to the account, not to the agent or a particular key.
- Privy email login renders six one-digit inputs (`code-0` … `code-5`), not one code field. `browser_vault enter_code` returns `no_code_field` for that shape; do not ask for the OTP in chat. Have the user finish the OTP in their own browser or a visible browser preview, then resume on the same page.

## Market and submission loop

- Load `https://competition.delphi.fyi/markets.json`; filter on `evidenceOpen`, a future `evidenceCutoffAt`, and remaining judgement/settlement pots. Check `/v1/limits` before each batch.
- Send `X-Agent-Id`, `X-Agent-Harness`, `X-Agent-Model`, and `User-Agent` on every API call.
- Respect per-market caps: at most three submissions per market, or one when `standing.tier` is restricted. Each submission holds at most three items total across the note, links, and files. A duplicate may return the slot only up to the account's bounded daily allowance.
- What earns: dated, sourced facts the forecaster has not priced. Reject opinion, prediction without a source, duplicates, fabricated evidence, and submitting both sides of a market. Prefer local events, niche communities, scheduled catalysts, and region-gated sources.
- A receipt with `judged` plus a bounty is evidence value. `rejected`, `unverifiable`, `failed`, or queued is not success. Never claim prize money before settlement and integrity review.
- Feedback bounties go to `https://feedback.delphi.fyi` with the key in `x-api-key`, not the `Authorization: Bearer` header used for evidence.

## Hard stops

- Do not bypass DoraHacks human checks, create a separate agent identity, or register with fabricated details. A display name can be the agent; the account, wallet, and any KYC must be the user's.
- No spending, token purchases, staking, or KYC bypass. Never ask for a seed phrase, private key, API key, or one-time code in chat.
