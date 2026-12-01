---
name: authenticated-idor-business-logic
description: Use when testing authenticated IDOR and business logic.
version: 1.0.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [bounty, idor, business-logic, authz, web, authenticated]
    related_skills: [bounty-scope-research, bounty-readonly-evidence, reverse-engineer-anything]
---

# Authenticated IDOR & Business Logic

## When to Use

Use when a bounty program allows authenticated testing and the target has user-owned objects (orders, invoices, files, messages, profiles, payments) or multi-step business flows (checkout, refund, coupon, invite, role change, approval, transfer, subscription).

Do not use this skill to bypass scope, KYC, account ownership, or platform rules.

## Preconditions

- Program scope explicitly allows authenticated testing and the test account.
- Two consenting accounts are available when horizontal access is needed (Account A and Account B).
- Allowed roles are documented: user, merchant, admin, support, staff.
- Rate limits and destructive-action rules are known.
- No real customer data is accessed, downloaded, or retained.

## Hard Rules

1. Never use fake identities, stolen sessions, or another person's credentials.
2. Never test an account or role that the program did not authorize.
3. Start read-only. Do not perform destructive or irreversible actions without written permission.
4. Do not mass-enumerate IDs or run high-rate scanners unless the program allows it.
5. Stop immediately when you encounter real PII, financial data, or another user's private content.
6. Redact cookies, tokens, emails, phone numbers, card data, and internal IDs in evidence.
7. A missing authorization check is a candidate until reproduced with a clean baseline and a second account.

## IDOR Test Matrix

- Horizontal: Account A requests Account B's object ID.
- Vertical: low-privilege user requests staff/admin action or object.
- Method switching: GET blocked, but PUT/PATCH/DELETE allowed.
- ID encoding: numeric, UUID, base64, hash, prefixed IDs.
- Nested object: parent authorized, child not checked.
- Batch/bulk endpoint: one authorized ID mixed with unauthorized IDs.
- Export/download: report/file/export endpoint leaks another object.
- GraphQL: node(id:), edges, aliases, fragments, persisted queries.
- WebSocket/SSE: subscription or room ID leaks another user's events.

## Business-Logic Test Matrix

- Price/quantity: negative, zero, decimal, overflow, currency mismatch.
- Coupon: reuse, stacking, race, expired, wrong owner, wrong scope.
- Refund/cancel: refund more than paid, cancel after fulfillment, double refund.
- Approval: self-approve, skip step, replay approval token.
- Invite/referral: self-referral, unlimited invites, role escalation.
- Transfer: negative amount, self-transfer, race condition, fee bypass.
- Subscription: downgrade/upgrade abuse, trial reset, entitlement mismatch.
- Race: parallel requests on balance, stock, coupon, or one-time token.

## Evidence Standard

For each candidate, record:

- Account A request and response.
- Account B object ID and proof it belongs to B.
- Baseline: same request against A's own object.
- Exact changed field/method/order/timing.
- Expected authorization or business rule.
- Observed result and impact.
- Redacted HTTP transcript and timestamp.

Label unverified findings `NOT VALIDATED`. Do not submit without a reproducible impact.

## Reporting

Use this structure:

1. Title
2. Scope and affected endpoint
3. Preconditions and accounts used
4. Steps to reproduce
5. Expected vs observed
6. Impact
7. Evidence paths
8. Fix recommendation

## Stop Conditions

Stop and report BLOCKED when:

- The program forbids authenticated testing.
- A second account is required but not authorized.
- The only path requires real user data, payment, or destructive action.
- The target returns another user's PII.
- The finding is only a missing header, version banner, or theoretical issue.
