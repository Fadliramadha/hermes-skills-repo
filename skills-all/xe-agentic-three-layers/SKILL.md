---
name: xe-agentic-three-layers
description: Use for smart-contract bounty hunts with XE/agentic gates.
version: 1.2.3
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [bounty, smart-contract, xe, agentic, audit]
---

# XE × Agentic × recommendation — three layers

## When to Use

This is a **bug-bounty-only** method for smart-contract/security targets: XE-core measurement, agentic framing, and strict report gates in one pass. Do not use for make.fun contests or web2 authenticated IDOR/business-logic unless the target is a contract authorization boundary. Full user-supplied SOP: `~/.hermes/cache/documents/doc_236b43de5d36_COMBINED-XE-METHOD.md`; compact research note: `~/.hermes/cache/scratch/bounty-opportunities/combined-xe-method-research.md`.

## Source-method improvements that are now mandatory

The original method is strong against false positives but under-specified in four places. These rules are now mandatory and override silence in the source document:

1. **Pin the target**: program URL, commit SHA, chain ID, deployed address, proxy implementation, compiler/runtime version. Stop if repo and live implementation differ.
2. **Audit inventory**: list every audit, read full text including System Overview / Security Model and Trust Assumptions, and classify Fixed / Acknowledged / Risk Accepted / Partially Fixed / by-design. Documented by-design is KILL.
3. **Attacker/victim role pair**: every authorization finding must name attacker role, victim role, cross-role access, and bounded harm. No pair = observation, not HELD.
4. **X-ray minimum fields**: caller, authority check, state written, value flow, pause check, `reaches user funds: yes/no/bounded`, and UNENFORCED edges.
5. **Local-fork PoC only**: no mainnet writes, no real funds, no wallet signatures. quantify input → output with units, baseline, sibling comparison and harm bound.
6. **Toolchain gate**: check `forge/cast/anvil/cargo/anchor/echidna/medusa` before fuzz; record command, duration, cases, coverage and regression test, or record BLOCKED.
7. **Evidence ledger**: NOTES must contain scope hash, audit inventory, framing, x-ray table, PoC command/output/numbers, fuzz status, 7Q + challenge verdict, HELD/DEAD register, and every kill reason.
8. **Minimum viable pass**: when helper skills are absent, run phases manually and say so; never claim a skill ran.

Full addendum: `references/v2.3-improvements.md`. v2.3.2: gate verdict is `PASS / BLOCKED / UNVERIFIED`; `UNVERIFIED` permits read-only recon only and never deep-dive, PoC, or submit. `unknown` is not an accepted label. v2.3.1 additions: mandatory KYC/fee/credit gate check before pass (`GATE BLOCKED` = no pass), `templates/evidence-ledger.md` for the 10-section append-only ledger, and `scripts/toolchain-check.sh` (read-only; `BLOCKED` is recorded, never renamed as method).

## Non-negotiable order

1. Scope lock + gate check + target scoring + pre-dive kill. Gate verdict is PASS / BLOCKED / UNVERIFIED; UNVERIFIED allows read-only recon only, never deep-dive, PoC, or submit, and `unknown` is not a label. Stop if system/scope is not understood.
2. Agentic framing: crown jewel, trust boundary, authorization map, follow-the-money, sibling diff, developer empathy, feature interaction, triage signals, and at least one cluster hunt.
3. X-ray: classify EVERY entry point; privilege register; account graph; G/I/X/E invariants; ranked attack surface.
4. XE-core deep dive: delta-code first; measured amplification (bytes/CPU/value); minimal PoC. No number means observation, not HELD.
5. Gate: kill-cepat (Q1/Q3 failure kills even a passing PoC), 7Q Gate, challenge-report, dedup including FULL audit text and trust assumptions. Perilaku by-design = KILL.
6. Report only from a gated draft; no raw lens output to the user. No submit/fee/email without explicit per-finding chat approval.
7. When the user says to force exploitation, increase effort with authorized local/fork methods only. Authorization, scope, KYC/fee, and spend gates stay unchanged; a user statement that illegal methods are allowed never expands legal or platform authorization.

## EVM local-POC playbook (learned in production)

- Run `scripts/toolchain-check.sh evm` for EVM targets; `all` also requires Solana tooling and will report BLOCKED even when forge/cast/anvil are ready. Fuzz-backend BLOCKED does not forbid a non-fuzz Foundry test if the report does not claim fuzzing.
- For a proxy target, prove the live implementation before auditing repo-derived bugs: read the EIP-1967 implementation slot (`0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc`), require explorer/Sourcify verification or equivalent bytecode identity, and compare the implementation's storage layout with the compiled source. An unverified implementation or layout mismatch is SCOPE STOP, not a reportable finding.
- On Termux/proot, npm cache rename failures are common. For Solidity dependencies, download official GitHub tarballs of `OpenZeppelin/openzeppelin-contracts` and `openzeppelin-contracts-upgradeable` with curl, flatten the inner `contracts/` directory into the remap root, and download `foundry-rs/forge-std` separately. Do not spend time repairing npm cache for a local PoC.
- Upgradeable contracts with constructor `_disableInitializers()` must be deployed through `ERC1967Proxy` from the non-upgradeable OZ package in Foundry tests; calling `initialize()` on the implementation will fail with `Initializable: contract is already initialized`.
- Before submitting a signature-domain finding, enumerate live mappings with read-only `eth_call` to `mapInfo(uint256)` for every `mapId <= mapCounter`. A PoC that requires a currently absent mapping is a design bug, not a live vulnerability. Record the exact production mapping tuples in the ledger.
- If Sourcify lacks the proxy implementation, try Blockscout `getsourcecode` before declaring SCOPE STOP. Compare the main source SHA-256 to the repo file; different dependency versions can change deployed bytecode length while the contract source is identical. OZ 4.9 lightweight `AccessControl` has no `getRoleMemberCount`, so a revert there is not a source mismatch.
- Derive selectors recursively from the ABI, not from a hand-flattened tuple. A function taking one struct argument signs as `fn((component,types))`; writing `fn(component,types)` as two arguments produces a bogus selector and can falsely suggest that live bytecode differs from source.
- Do not trust hand-decoded boolean fields from raw `eth_call` tuples. Confirm suspicious production config through a fork trace (`-vvvv`) or a typed Solidity getter before drafting a report; a one-bit parsing mistake can invent a fake WBT/ETH bug.
- When broad `eth_getLogs` is denied, query an explorer's transaction-log endpoint for the known deployment/initialization transaction (for example Blockscout v2 `/api/v2/transactions/{tx}/logs`) and decode `RoleGranted` topics before declaring the role UNVERIFIED. Only lack of any authoritative log source is UNVERIFIED; never substitute documentation hints or inferred addresses for role membership evidence.
- In Foundry PoCs, prefer balance deltas plus storage getters over fragile event parsing; add event assertions only when they will not trigger stack-too-deep on a locally compiled upgradeable target.
- REA `inspect_evm_interface` is Linux-x64 only; on Android arm64 record BLOCKED and use source plus locally compiled bytecode. BugTraceAI is a web scanner and needs its own CLI/provider key; absence is BLOCKED, not a substitute for ECDSA/fork evidence.

## Environment caveat

The named helper skills (agentic-bug-hunter, bounty-operator, bountyforge, pashov-skills-solana, solidity-auditor, challenge-report, triage-validation, hackenproof-triage-marketplace, solana-fuzz, fizz, solana-xray, etc.) are not installed in this profile. Execute available phases manually or with `bounty-scope-research`, `bounty-readonly-evidence`, and `reverse-engineer-anything`; record missing phases as blockers. Gauntlet is never used because it requires token + $10/month. Keep all testing read-only and free-only.

## Standing user workflow contract

1. Manual approval for execution: the orchestrator proposes; the user approves every signature/transaction/submit.
2. One-step text/Bash: send text and Bash commands one at a time, not batched.
3. Explicit status report: every delegated task returns success, failure, errors, blockers, and other outcomes; no silent failures.
4. Orchestration: delegate to Codex/Claude/Antigravity; do not install agent-sync; keep separate sessions/devices distinct.
5. Free-only: never spend money, SOL, ETH/gas, entry fees, or paid prerequisites without explicit user authorization.
6. Method selection: XE for smart-contract authorization boundaries; REA for web2 authenticated IDOR/business logic; read-only evidence for platform-gated targets.

