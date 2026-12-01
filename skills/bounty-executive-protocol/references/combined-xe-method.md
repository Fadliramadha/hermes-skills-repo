---

# COMBINED XE + REA METHOD

## When to Use
- Smart contract bounties: find authorization/balance bugs -> use XE.
- Web2 bug bounties: find IDOR/business logic -> use REA.
- Combined program: run both methods independently for the same target.

## Steps
1. Scope the target: list domains, endpoints, contracts, and the exact bounty rules.
2. Derive a local reproduction for the smart contract (fork mainnet or create a test harness).
3. Use XE tooling to audit authorization boundaries: DAC, function-level access, missing checks, delegatecall hazards.
4. For web2, use REA: enumerate endpoints, check auth, IDOR, business logic, API misuse.
5. Prioritize findings: High/Critical first; Medium/Low only when the target still needs entries.
6. Write a concise report for each finding: steps, PoC, expected vs actual, impact, references.
7. Submit and track the status. Re-enter only if the platform gives clear feedback and the finding is valid.

## Pitfalls
- Combining two exploits into one PoC can mask the root cause or exceed the platform's report format.
- Never submit the same issue to multiple programs; duplicate findings may be disqualified.
- Verify contract source hash (Sourcify / repository) before submitting a smart contract finding.
- Keep web2 findings scoped to the documented endpoints; do not probe unrelated internal hosts.
