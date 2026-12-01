# Read-only recon for scoped web programs

Use when a scoped web bounty needs bounded, read-only discovery before any report or exploitation. Use only after the official policy and asset list are saved and the user has approved that target. Keep the work read-only; no injection tools, no auth bypass attempts, no brute force, no third-party assets.

## 1. Scope lock
Write a local file with: exact in-scope URLs, explicit out-of-scope hosts/paths, forbidden techniques, and the user approval that authorized this target. Probe only that list. Treat dev/internal hostnames discovered inside bundles as candidates, not authorized assets. A wildcard DNS scope such as `*.target.com` can include discovered `dev.`, `staging.`, or `api-internal.` hosts, but only when the written scope and rules do not exclude them; enumerate read-only first, then check each discovered host against the scope lock before any active test.

## 2. GET-only asset probe
For each in-scope URL, send a single GET with a descriptive User-Agent and a 1s delay. Record status, final URL, title, server, content type, CSP, X-Frame-Options, redirect, and the first `script src` / `href` values. A 404 on a plain GET is unresolved, not a finding. Save the JSON; compare it against any earlier scope/plan file and say which is more actionable (observed evidence beats hypothesis).

## 3. JS bundle endpoint extraction
Fetch only `script src` URLs from the live in-scope HTML. Save each bundle with its source URL and digest. Extract absolute URLs, quoted API-like paths, and GraphQL operation names with regex or `analyze_javascript_application`; these are candidates. Do not call unlisted hosts found in bundles. Prefer the smallest high-signal bundle first because large router bundles can exhaust the REA parent result budget.

## 4. Unauthenticated API checks
Against explicitly in-scope GraphQL endpoints only, POST harmless `{ __typename }` and introspection-disable checks. A 401, an introspection-disabled message, or SPA HTML is an auth/config observation, not a vulnerability. Never submit a report from scanner output or from a static endpoint list alone.

## 4b. WordPress-specific bounded recon

- From in-scope HTML, record generator/meta, script and link versions, but treat version strings only as observations.
- GET `/wp-json/` once and parse namespaces/routes. Route presence is not exposure; do not enumerate every route or call mutating methods.
- A public `wpApiSettings.nonce` in HTML is not REST authorization. Sending it in `X-WP-Nonce` is a controlled probe; if a plugin such as DRA still returns 401, record the auth wall and stop.
- Probe only documented, in-scope REST routes with GET and a delay. Sensitive routes returning 401 or 403 are auth observations, not vulnerabilities.
- For public search parameters, send a benign marker and inspect both the title and alternate hrefs. HTML-entity-escaped reflection (`&quot;`, `&lt;`) is an observation, not reflected XSS.
- Fetch plugin `readme.txt` `Stable tag` from the same origin to confirm versions. Compare with credible advisories and require reachable impact plus a PoC before calling a finding; never report “outdated” or a CVE alone.
- If a WAF challenge, Turnstile, or Geetest slide appears, record it as an access condition and do not evade it. Use only access modes the program and site rules allow; keep requests read-only and never automate proof-of-human.

## 5. Evidence ledger
Maintain separate rows for: saved scope, HTTP observations, static candidates, executed probes, validated impact, submitted report, accepted report, paid reward. State plainly when no validated finding exists.
