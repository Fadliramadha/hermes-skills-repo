---
name: account-feasibility
description: Use when a bounty target needs a user-registered account for authenticated testing.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [bug-bounty, authentication, account-handoff]
    related_skills: [bounty-scope-research, bugtraceai-termux-setup]
---

# Account feasibility for authenticated bounty testing

## When to Use

Use this when the user will register manually and hand the account to Hermes for authenticated, IDOR, or business-logic testing.

## Order of checks

1. **Program rules first.** Record fee, deposit, KYC, payout denomination, PoC requirement, and any scanner/automation exclusion. A blanket exclusion for scanner-generated reports means REA/BugTraceAI output may be private triage only, not the basis of a report.
2. **Real signup form in the same automation browser.** A program page alone is not evidence. Open the target site, not the bounty portal, and inspect the actual login/signup field: password vs magic link vs OAuth/wallet, country dropdown, phone/SMS, card/deposit, and proof-of-human.
3. **Decide before telling the user to register.** If the form cannot be used by automation, do not create a vault entry and ask for a handoff that will fail.
4. **Handoff.** User registers manually, then adds a login to `hermes vault add --kind login` for the exact target origin. Verify with `browser_vault list`, type the identifier yourself in `browser_exec`, let `browser_vault fill` inject the password, and confirm a dashboard/account page or `/me` endpoint before calling the account usable.
5. **2FA after handoff.** If login reaches a single OTP field, use `browser_vault enter_code` only after the field is present. If the site renders six separate digit boxes and the vault reports `no_code_field`, treat it as a user-action blocker; do not ask the user to paste the code in chat and do not retry the same failed call.
6. **Test scope.** One owned account is enough for business-logic tests on owned objects. IDOR needs two accounts owned by the user. Do not file dummy reports to manufacture objects unless the user explicitly accepts that program-visible side effect.

## Gate table

- Country dropdown lacks the user's real country: skip the program; never pick a nearby supported country.
- Magic-link/passwordless login with no automation-readable inbox: blocked; never ask the user to paste the link, OTP, cookie, or token.
- CAPTCHA or interactive proof-of-human: blocked; do not automate around it. Record the exact gate and move on.
- Wallet-only login: needs a signer/session in the automation browser; never ask for a seed or private key. An EVM EOA does not satisfy a TON-only wallet.
- Credit card, deposit, or paid booking in the tested flow: blocked under the no-spend rule unless separately authorized.
- Password complexity failure from a filled vault entry: do not retry the same handle or invent a password. Ask the user to replace the vault entry with one that matches the displayed rule, then re-verify origin/identifier.

## Generated-key reporter auth

If a desk offers sign-in with a self-generated key, create a fresh key that holds no funds. Save the seed from the DOM to a local chmod 600 file without echoing it into chat, sign the challenge in the browser, and verify the resulting account via an identity endpoint or account page before testing. Never use a key that holds funds, and never disclose the seed.

## Evidence to keep

- Official program URL and exact signup URL.
- Observed login type, country gate, CAPTCHA/wallet/card gate, and scanner rule.
- Vault handle and verified origin/identifier, without secrets.
- Automation-side proof of usable session: account id, `/v1/me`, or dashboard read-back.
