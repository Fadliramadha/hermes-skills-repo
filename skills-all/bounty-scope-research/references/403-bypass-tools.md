# 403/401 bypass tools — safe methodology

## Tool shortlist (checked 2026-11)
- `nomore403` (devploit/nomore403): Go, MIT, active 2026-10. Baseline diff, auto-calibration, path/method/header/raw mutations, replayable curl evidence. Primary choice.
- `byp4xx` (lobuhi/byp4xx): Go, active 2026-11. Verb tampering, headers, user agents, extensions, default credentials, case/middle/end paths. Has `--rate` and thread options. Secondary choice.
- `bypass-403`, `4-ZERO-3`, `dontgo403`: older shell/Go tools, reference only.

## Install nomore403 on Termux
The release binary is glibc linux-arm64 and native Termux is Bionic, so install it inside proot Ubuntu and expose a wrapper:
```bash
proot-distro login ubuntu -- bash -lc 'mkdir -p /root/.local/bin && curl -fsSL -o /root/.local/bin/nomore403 https://github.com/devploit/nomore403/releases/download/v2.0.1/nomore403_linux_arm64 && chmod +x /root/.local/bin/nomore403'
```
Verify the SHA256 from the release `checksums.txt`, then download the repo's `payloads/` files (endpaths, headers, httpmethods, ips, midpaths, simpleheaders, useragents) into `/root/.local/bin/payloads/`; without them the tool skips payload checks. Add `~/bin/nomore403` as `exec proot-distro login ubuntu -- /root/.local/bin/nomore403 "$@"` and symlink it into a PATH dir; verify `nomore403 --version`.

## Safe workflow
1. Confirm the exact host/path is in scope and that automated request testing is allowed. Program rules can exclude scanner-generated reports entirely.
2. Baseline the blocked response: status, body length, headers, redirects.
3. Run one tool at a time at low rate. Prefer `nomore403` with `-m 1`, `-d 100`, `--rate-limit`, `--strict-calibrate`.
4. Compare candidates against baseline. Ignore same-length repeats and generic error pages; 4-ZERO-3 warns about 200 responses with identical Content-Length.
5. Replay the interesting request manually with curl. Confirm a protected resource or action is actually reachable.
6. Prove impact: unauthorized data, action, or privilege — not merely a different status code.
7. Save baseline, mutated request, response, and a minimal reproducer. Never report raw scanner output as the finding.

## Boundaries
No testing outside written scope; no auth/paywall/KYC bypass. No aggressive threading against production. Do not use these for CertiK-style local-fork-only or scanner-excluded programs. Never put credentials or session cookies in tool output or chat.
