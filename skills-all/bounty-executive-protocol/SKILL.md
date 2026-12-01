---
name: bounty-executive-protocol
description: Orchestrate free-entry bounty/airdrop/creator campaigns.
version: 1.0.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [bounty, airdrop, orchestrator, status, approval]
---

# Bounty Executive Protocol

## When to Use
- Free-entry bounty, airdrop, or creator campaigns
- Multi-agent execution with manual wallet approval and explicit status reporting
- Any target where XE is required for smart-contract authorization boundaries and REA for all web2 bug bounty surfaces

## Always-On Rules
1. No silent failures: every delegated task returns success, failure, errors, blockers, and other outcomes. If stuck, say BLOCKED and wait.
2. Manual approval for execution: the orchestrator proposes; the user approves every signature/transaction/submit. Never sign without explicit user approval in chat.
3. One step at a time: send text and Bash commands one at a time, not a long batch.
4. No banned tooling: do not install agent-sync. Use existing CLI and external executors (Codex, Claude, Antigravity) for delegation. Keep separate devices/agents distinct.
5. Method selection: XE for smart-contract authorization boundaries; REA for all web2/bug bounty surfaces (auth, business logic, IDOR, API); read-only evidence for platform-gated targets.
6. Loop until top 1 or 3: if the result is not in top 1 or 3, fix the missing piece, align with the platform's requirements, and re-enter until the target is reached.
7. Free-only: never spend money, SOL, ETH/gas, entry fees, or paid prerequisites without explicit user authorization.
8. Explicit identity proof: registration, API-key creation, and payout must use the user's real identity and wallet; never use fake or agent identities for accounts. If a provider sends an OTP or magic link, the user completes it; never ask for keys or OTP in chat.
9. No fake exploits: do not submit invalid or illegal exploit claims; if a target has no usable live bug, record BLOCKED and stop.
10. Testing permissions: authenticated, IDOR, and business-logic testing are allowed as long as the scope is respected, no spam, no DoS, no illegal exploit, and the platform rules are respected.
11. Coverage scope: apply REA to every web2 bug bounty and join or track every Hackathon/bounty program you can access until the rep target is met; do not skip a program just because its gate looks hard.
12. Reporting cadence: send text and Bash outputs one by one, each as a separate step, with status and next action. Never bundle multiple unrelated outputs into one message.
13. Freebuff-only excluded: Freebuff-only methods are not used unless the user explicitly says otherwise.

## How to Use
1. Scoping: confirm target, scope, and paid gates (KYC/fee/credit) if any.
2. Delegation: send the task to an executor (Codex, Claude, Antigravity) with expected output and constraints.
3. Execution: executor runs steps and returns results.
4. Review: if not top 1/3, fix and re-enter.
5. Reporting: one step at a time, with clear status and next action.

## User Preferences
- Report status explicitly for every delegated step: success, failure, errors, blockers, other outcomes. Never silently skip a step.
- Send text and Bash one at a time; do not bundle multiple unrelated outputs in one message.
- For copyable terminal steps, send each Bash command as its own fenced block, one command per block; put explanations outside the block. If the user asks for Bash only, send only the code blocks.
- Manual approval is required before any signature, transaction, or submit. Never assume approval.
- Free-entry work only: never spend money, SOL, ETH/gas, entry fees, or paid prerequisites without explicit user authorization.
- Use XE for smart-contract authorization boundaries; use REA for web2 bug bounties (auth, business, IDOR, API); use read-only evidence for platform-gated targets.
- Apply REA to every web2 bug bounty and track every Hackathon/bounty program you can; do not skip a program just because its gate looks hard.
- Testing: authenticated, IDOR, and business-logic testing are allowed as long as scope is respected, no spam, no DoS, no illegal exploit, and platform rules are respected.
- Keep work from separate agents/devices distinct. Do not claim local visibility as proof of work done elsewhere; rely on externally supplied IDs and statuses.
- Skip Freebuff-only methods unless explicitly authorized.
- Loop until top 1 or 3: if a result is not in top 1 or 3, fix the missing piece, align with platform requirements, and re-enter.

## Deliverables
- For each bounty/airdrop/creator campaign, produce a single combined artifact of relevant skills: `combined-all-skills.md`.
- Add a human-readable index `skills-index.md` with skill name, original path, category, tags, description, and version.
- Pack deliverables as `skills-bundle.zip` (or tar.gz) for transfer or submission.
- When bundling the REA/BugTraceAI stack, add a `rea-stack/` folder with MCP config, wrappers, engine notes, Ubuntu notes, and a method map; do not copy `node_modules` or the Ubuntu rootfs.
- Push to GitHub only when the user supplies a repo URL; set the remote and push `main`. Never request a GitHub token in chat.

## References
- references/status-reporting.md
- references/approval-gates.md
- references/combined-xe-method.md
- references/orchestration.md
- references/bundle-and-publish.md
