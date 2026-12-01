---
name: transaction-bots
description: Use when building transaction bots. Validate execution.
---

# Transaction bots

## Scope and task coverage

Classify the destination as live execution, paper trading, or a backtest competition before acting. For simulator competitions, follow [Backtest competitions](references/backtest-competitions.md); do not introduce contract or funding setup unless the rules require it.

When the user asks to complete every task, maintain a requirement checklist with evidence and explicit completed, blocked, pending, or optional status. Inspect each relevant panel before declaring coverage; discovering navigation links alone does not verify their requirements. Finish accessible preparation even when submission is blocked, and report the exact outstanding action without claiming overall completion.

## Workflow

1. Establish the chain, target contract, supported operation, trigger, and spending limits. When the user delegates implementation choices, proceed with reversible scaffolding using explicit defaults; ask only for target details that cannot be inferred. Treat authorization to build a bot separately from authorization to spend funds.
2. Inspect the destination and probe the runtime and dependency imports before choosing the implementation stack. Create a dedicated project directory; do not scatter generic bot.py, README.md, and configuration files across the user's home directory. An empty bounded file listing does not prove the workspace is empty.
3. Implement a minimal end-to-end operation with default dry-run, user authorization, explicit chain checking, and bounded spending. Keep credentials in local secret configuration and exclude them from version control. Never ask for private keys in chat.
4. Derive transaction encoding from the actual target ABI and explicit argument configuration. Support only argument shapes whose meaning is known; reject others rather than guessing recipient addresses, booleans, or multiple numeric parameters. See references/evm-execution.md for EVM checks.
5. Match advertised features to executable behavior. A manual mint command is not an automated FCFS trigger. If scheduling, opening detection, or retries are promised, implement and exercise them or explicitly mark them unfinished.
6. Verify in layers: syntax, imports, input and authorization behavior, transaction construction, RPC simulation, and an authorized testnet or local-chain integration. Exercise invalid inputs and failure paths as well as success. A compile check verifies syntax only; never report it as runtime or transaction validation.
7. Report the artifact location, implemented behavior, checks actually executed, and remaining setup concisely in the user's language. If blocked, identify the boundary precisely without presenting untested alternatives as proven fixes.

## Delivery rules

- Keep progress messages brief and user-facing; never expose thinking tags or internal deliberation.
- Preserve dry-run until live execution is explicitly configured and authorized; malformed mode values must fail closed.
- Separate transaction submission, pending status, successful receipt, and reverted receipt in notifications; a hash does not establish successful execution.
- Keep failed environment setup attempts out of durable workflow guidance unless a fix was actually established.

For transaction encoding, nonce handling, fees, and retries, consult references/evm-execution.md.
