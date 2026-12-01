---
name: airdrop-agent
description: Use when running airdrop quests via the aa CLI.
version: 1.1.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [airdrop, testnet, quests, web3, evm]
    related_skills: [evm-wallet-operations, transaction-bots, bounty-scope-research]
---

# airdrop-agent (aa CLI)

## When to Use

- The user asks to farm, claim, or check an airdrop, testnet, faucet, points program, or quest.
- The user asks to mass-create identities or wallets for airdrop work.
- The user mentions `aa`, `airdrop-agent`, or asks to monitor channels for new drops.
- Skip for plain price questions or trading bots (`transaction-bots` covers those).

Local operator for airdrop work: identities, wallets, socials, quests, testnets, radar.
Upstream: `setyamickala/airdrop-agent`. Installed here at `~/airdrop-agent` with venv at
`~/airdrop-agent/.venv`; state lives in `~/.airdrop-agent` (override with `AIRDROP_HOME`).

Call it as `~/airdrop-agent/.venv/bin/aa <cmd>` (the `aa` console script; do not rely on PATH).
On Termux use a `~/bin/aa` wrapper that fixes `PYTHONPATH` before exec'ing that script.
Every command returns a JSON envelope. Read facts from `data` — never invent addresses, tx hashes,
or "done" states.

## Money gate

Never spend money, gas, SOL/ETH, entry fees, deposits, or paid prerequisites for airdrop work
without explicit authorization in the current thread. Free testnet faucets inside `policy.yaml`
caps are fine; anything above the cap needs the gate + the operator's code. An open `aa` cap is
permission for the CLI, not permission from the user.

## ToS and identity gate

Before creating many accounts for a campaign, read its official rules. If it names one person per
account, forbids multiple accounts run by one person, or excludes automated or referral-farmed
accounts, do not scale — the extra accounts would be disqualified and their points would not count.
Offer one compliant account instead, or stop. A request for N accounts is not authorization to
override the campaign's terms.

## Boot

```bash
AA=~/airdrop-agent/.venv/bin/aa
$AA doctor            # full check; fails => report the failing key, stop before any on-chain work
$AA doctor --offline  # session-start check, no network
$AA status            # mode, kill switch, identities, pending gates
```

## Envelope contract (branch on exit code, not prose)

- `0` → continue with `next`, or answer from `data`.
- `10` → approval gate: payload frozen by hash. Show the summary, wait for the human code, then
  `aa gate approve <id> <CODE>` and re-run the exact same command. Never alter amount/recipient pre-approval.
- `2` → policy denied: quote the number, offer the smallest fix, retry.
- `3` → bug/network: read `error`, retry once, then report.
- `99` → KILL switch set: stop everything until the operator says `aa unkill`.

## Command map

Identity / wallet
```bash
$AA identity new <label> --wallets 3
$AA identity list
$AA wallet new --identity <id> --chain evm --count 20
$AA wallet balance --identity <id>
$AA wallet send --chain <chain> --identity <id> --to <addr> --amount <n> [--broadcast]
$AA sign message --identity <id> --message "..." --origin <domain>
$AA vault export ~/aa-backup.json     # encrypted backup; keys are never printed otherwise
```

Before generating a wallet, confirm the target's address format from its `/chain` endpoint or docs.
Substrate chains use SS58/sr25519 (FLOP uses format 42); an EVM EOA cannot be used there, so
generate the native-format account instead of assuming secp256k1. See `references/flop-devnet.md`
for the FLOP account, faucet and agent-gateway enrollment flow.

Quests (probe before writing or running anything)
```bash
$AA quest probe https://site/tasks --identity <id>   # real fields/buttons/challenge state
$AA quest import my-quest.yaml
$AA quest validate <id>
$AA quest run <id> --identity <id> --dry             # steps only, no page contact
$AA quest run <id> --identity <id>
```
Parked ≠ failed: `manual`, captcha, wallet gate, or logged-out platform stops with a screenshot
and one `next` command.

Testnet / on-chain
```bash
$AA testnet faucets --chain sepolia
$AA testnet claim --chain sepolia --identity <id>
$AA testnet deploy --chain sepolia --identity <id> --kind counter
```
Flow is simulate → caps → gate → sign → broadcast → proof. Never pass `--broadcast` before the dry
summary looks sane.

Faucet and chain rules:
- Verify a faucet claim on-chain, not from the page's warning or success copy: read the address balance and recent transactions from a chain explorer API after the click. A faucet UI can show "signed out" while the drip still lands.
- Never assume control of an address the user merely pastes. If it is not one of the local `aa`/vault wallets, bridging, swapping or any other signed action must be done by the user or after they save that key through the secure vault; report the blocker instead of attempting a signature.
- See `references/testnet-faucets.md` for Sepolia faucet selection and the keyless balance-check endpoint.

Social, sessions, Cloudflare
```bash
$AA session check --identity <id> --platforms x
$AA session warm --identity <id>
$AA cf status
$AA cf assist --identity <id> --url https://site/tasks
$AA cf clear --identity <id> --host site
```
Never rotate a proxy holding clearance — the cookie is bound to IP + user agent.

Discovery and autonomy
```bash
$AA radar scan --identity <id>
$AA radar latest --min-score 60
$AA daily plan --identity <id> ; $AA daily run --identity <id>
$AA autopilot tick
```

Modes: `balanced` (default), `turbo` (wider caps, testnet only unless `allow_mainnet` opened),
`safe` (everything gated). Change only when the operator accepts the caps.

## Decision order for "cari airdrop"

radar scan → filter min_score + scam verdict → open URL once if unsure → draft/validate quest →
`--dry` → run on ONE identity → scale only after that succeeds. Do not fund a fresh wallet before
the quest flow is proven.

## Failure playbook

- captcha → set `CAPTCHA_API_KEY`, or run headful and hand off once; never loop blindly.
- login wall → `aa social login ...` / `aa x login` once, then retry. On a third-party site use
  the secure credential flow (`browser_vault save_login`/`fill`) or a session the user authenticated;
  never ask for a password, OTP or seed phrase in chat.
- selector miss → `aa browser --identity <id> --url <u> --login` and report selector + screenshot.
- simulation reverted → unfunded wallet or slippage; check balance, faucet first.
- daily cap → smaller amount, or `aa mode turbo` for testnet only.

## Installing on a new host

`./install.sh` assumes desktop Linux/macOS (it hard-fails on `uname -s` = Android). Install by hand:

```bash
git clone https://github.com/setyamickala/airdrop-agent.git ~/airdrop-agent
cd ~/airdrop-agent && rm -rf .git     # a vendored copy, not a client repo
pkg install rust                      # Android/Termux only — see below
pkg install python-cryptography python-pillow python-lxml python-playwright chromium
/data/data/com.termux/files/usr/bin/python3.14 -m venv --system-site-packages .venv
export UV_LINK_MODE=copy              # uv cache and venv sit on different filesystems
export ANDROID_API_LEVEL=$(/data/data/com.termux/files/usr/bin/python3.14 -c 'import sysconfig;print(sysconfig.get_platform().split("-")[1])')
uv pip install --python .venv/bin/python -e .   # run in BACKGROUND with notify; 20+ min on ARM
.venv/bin/aa init --random-vault-password && .venv/bin/aa doctor
```

Full recipe, including the browser patch, is in `references/termux-setup.md`.

Known blockers and their fixes:

- `Failed to build maturin` / `Target triple not supported by rustup: aarch64-linux-android` —
  `pydantic-core` and friends have no Android wheel. Install the Termux `rust` package first; uv
  cannot bootstrap a rustup toolchain for that triple.
- `No interpreter found for Python 3.12` — only the system interpreter exists. Use its exact
  version (`uv venv --python 3.14`); do not assume a 3.12 venv is possible.
- `The built wheel ... is not compatible with the current Python ... on Android aarch64` —
  maturin tags Rust wheels with `ANDROID_API_LEVEL`, and uv rejects a tag that differs from the
  interpreter's. Set `ANDROID_API_LEVEL` to the number in `sysconfig.get_platform()` (on Termux
  this is `24`, not the runtime SDK). Confirm with
  `python -c 'import sysconfig;print(sysconfig.get_platform())'` before starting the long build.
- Reuse Termux's prebuilt native packages (`python-cryptography`, `python-pillow`, `python-lxml`,
  `python-playwright`) with a `--system-site-packages` venv; otherwise uv tries to compile
  Rust/C extensions that are already available and only wastes an hour on ARM.
- A source build of `cytoolz`/`jiter`/`pydantic-core` easily exceeds a foreground command
  timeout. Start it as a background process with completion notification and do other work; polling
  in a loop wastes turns because nothing prints until the build finishes.
- A source build of `solders` may die silently on Android aarch64 (log stays at `Building solders==...`,
  no `INSTALL_EXIT`, `import solders` still fails). For EVM/testnet-only work, do not wait: move the
  top-level `from solders.keypair import Keypair` in `aa/wallet/hd.py` into `derive_sol`, and replace
  `from .wallet import sol as solw` in `aa/cli.py` with a lazy proxy that imports `aa/wallet/sol` on
  first attribute access. Solana commands stay unavailable; EVM works.
- System Python 3.14's `lib-dynload/array.so` can reference `_PyType_AllocNoTrack`, absent from the
  venv interpreter. Put Hermes' compatible dynload dir first on `PYTHONPATH` via a `~/bin/aa`
  wrapper; also export `AA_BROWSER_EXECUTABLE=/data/data/com.termux/files/usr/bin/chromium-browser`
  after teaching `aa/browser/engine.py` to use that env var instead of a Playwright channel.
- If `identity new` fails with `PyLong_Type` from `cryptography/.../_rust.abi3.so`, move the venv's
  `cryptography` and its dist-info aside so the Termux `python-cryptography` package is used.
  Verify with `aa status`; do not reinstall the mismatched wheel.
- Verify by `.venv/bin/aa --help`, not by the presence of `.venv`: a half-built venv exists long
  before any package lands in `site-packages`.
- On Termux, if `aa` fails before any command with `ImportError: dlopen failed ... array.cpython-314...
  _PyType_AllocNoTrack`, the system `lib-dynload/array.so` was built for a different 3.14 ABI than
  the venv interpreter. Put a compatible `lib-dynload` directory first on `PYTHONPATH` in the
  wrapper and verify `import array` through that wrapper before retrying.
- `solders` is imported at startup by `aa/wallet/hd.py` even for EVM-only work. On a host where its
  wheel builds, install it in the venv with `UV_LINK_MODE=copy ANDROID_API_LEVEL=24 uv pip install
  --python .venv/bin/python solders` (add `telethon` and `discord.py-self` for social commands).
  On Termux aarch64 prefer the lazy-import fallback above; a source build can die silently and is
  not a prerequisite for EVM/testnet work.

## This host (Android / Termux) caveats

- Browser-backed subcommands DO work on-device: Termux ships `chromium-browser` (package
  `chromium/x11`) and `python-playwright`. Launch Playwright with
  `executable_path="/data/data/com.termux/files/usr/bin/chromium-browser"` and args
  `--no-sandbox --disable-dev-shm-usage --disable-gpu`; patch `aa/browser/engine.py` to pass that
  path instead of relying on Playwright's own browser bundle. See `references/termux-setup.md`.
  The `browser_exec` tool remains a faster fallback for one-off page inspection.
- Local-only, no telemetry: `.env` is 0600, vault is AES-256-GCM. Never print or paste the vault
  password, mnemonic, or private key into chat.

## Output style

Concrete result first — address, tx hash, gate id, score, or the exact blocking reason — then one
next step. No preamble, no disclaimers. Reply in Bahasa Indonesia when the user writes Indonesian;
keep commands, JSON keys, and error strings verbatim in English.

When a long install or build is still running, say so plainly with what is verified and what is not
(`skill installed ✅ / CLI still compiling ⏳`) rather than reporting the whole task as done.
Stay on the requested task while it is in flight — do not branch into adjacent offers (VPS search,
new project ideas) mid-operation; the user will ask when they want a different track.

Full manual and per-target test report live in `references/` (GUIDE.md, TARGETS.md, QUESTS.md,
SAFETY.md, CLOUDFLARE.md, SESSIONS.md, TROUBLESHOOTING.md). `references/termux-setup.md` has the
Android/Termux install recipe and browser patch.
