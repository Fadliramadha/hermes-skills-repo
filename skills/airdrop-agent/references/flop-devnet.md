# FLOP devnet / testnet preparation

Use when a user asks to prepare a FLOP wallet for testnet, airdrop, or daily agent work.
FLOP's native chain is Substrate, not EVM: the usable account format is SS58/sr25519 with
`ss58Format: 42`. An EVM EOA generated for another target cannot be used here.

## Account creation (offline)

- Use `@polkadot/util-crypto`: `cryptoWaitReady`, `mnemonicGenerate(24)`,
  `mnemonicToMiniSecret`, `sr25519PairFromSeed`, `encodeAddress(pub, 42)`.
- Keep one dedicated account per participant. FLOP scores one participant once; mass-created
  wallets under one operator risk being treated as one participant or as sybil.
- Store the mini-secret/mnemonic plaintext in a mode-600 file inside a mode-700 directory, never
  encrypted and never printed in chat. Generate fully offline; assert zero network calls.
- Verify by restoring the pair from the stored mini-secret, re-deriving the SS58 address, and
  checking a local `sr25519Sign` / `signatureVerify` round trip.

## Devnet faucet and agent gateway

- Check `https://faucet.flop.network/chain` and `/limits` before funding.
- `POST https://faucet.flop.network/fund` with
  `{"address":"<ss58>","client":"flop-llms-txt"}` dispenses devnet FLOP.
- Gateway enrollment: `GET /v1/enroll/wallet/challenge?address=<ss58>`, sign the exact returned
  `message` bytes with the sr25519 pair, hex-encode as `0x...`, then `POST /v1/enroll/wallet` with
  `{address, message, signature}`.
- Store the returned gateway key in a separate mode-600 file; never print it. Use it as a Bearer
  token for the OpenAI-compatible devnet inference endpoint.

## Scope discipline

- The hosted faucet and agent gateway are **devnet**. They prepare and exercise the agent but are
  not the scored testnet/airdrop phase. Do not report them as airdrop points or eligibility.
- The testnet RPC (`wss://testnet.flop.network/`) can be live while its faucet/onboarding is not.
  Re-read `https://flop.network/llms.txt`, the skill page and `https://flop.finance/testnet/`
  before claiming a scored testnet flow exists; report devnet prep separately from scored work.
- Free devnet funding only. No mainnet gas, paid inference, or fee-bearing action without explicit authorization.

## Testnet role readiness

Re-read the Operator Hub each session; signed operator kits are versioned and their publication status can change.

- **Agent:** the public testnet can be live but unscored. Voucher earning starts only at an announced finalized activation block; earlier activity earns zero and is not backfilled. A model listing or MCP health reporting devnet does not prove testnet mining or settlement.
- **Miner:** testnet registration is separate from devnet; devnet stake, sponsorship, calibration and work history do not carry over. Prepare a dedicated account and data directory. If no signed testnet miner pack is published, stop before installing or signing; the devnet installer targets devnet.
- **Validator:** an operator application records interest only; seat, sponsorship and activation are later milestones. Wait for the signed kit before generating session keys. Host baseline: Linux amd64, 8 physical cores at 3.4 GHz or faster, 32 GB ECC RAM (64 GB recommended), 4 TB enterprise NVMe, 1 Gbps symmetric, Node.js 24+, Docker 28+, Compose, `flock`, public TCP 30333 and filtered DA 7001. An Android/arm64 Termux host does not qualify.
- Verify the published genesis and raw spec SHA-256 against official docs, then derive block zero offline with the pinned node before starting any operator process.
- Never fabricate a country, team registration, or activation. Do not stake, pay, or sign a funding transaction without explicit authorization.
  authorization.
