# CLI install and auth recipes (Termux/Android)

## Preflight

- `command -v claude codex agy` to see what exists.
- `npm root -g` and `echo $PATH` when a package installs but the command is missing.
- Treat installed, authenticated, and used as separate states.

## Antigravity CLI (`agy`)

Official installer supports Android arm64 Bionic builds:

```bash
curl -fsSL https://antigravity.google/cli/install.sh -o $HOME/.hermes/cache/scratch/agy-install.sh
bash $HOME/.hermes/cache/scratch/agy-install.sh
agy --version
```

The installer places `agy` in `~/.local/bin/agy`, which may not be on PATH. If needed, create a PATH wrapper:

```bash
ln -sf $HOME/bin/agy /data/data/com.termux/files/usr/bin/agy
```

Auth: run `agy`, choose Google OAuth, capture the URL from the TTY log, send it to the user, and have the user paste the authorization code into the terminal prompt `authorization code...`. Never accept that code in chat.

## Claude Code CLI (`claude`)

Native Android arm64 binary is not shipped on the standard release channel. Install inside proot Ubuntu:

```bash
proot-distro login ubuntu -- bash -lc 'npm install -g --allow-scripts=@anthropic-ai/claude-code @anthropic-ai/claude-code && claude --version'
```

Expose it from Termux with a wrapper:

```bash
# $HOME/bin/claude
#!/data/data/com.termux/files/usr/bin/bash
exec proot-distro login ubuntu -- claude "$@"
```

Auth: `claude auth login` prints an OAuth URL and a `Paste code here if prompted >` prompt. If the OAuth page says a paid plan or personal API key is required, stop and report the paywall; do not subscribe or paste a key without explicit spending authorization.

## Codex CLI (`codex`)

Install inside proot Ubuntu and wrap like Claude:

```bash
proot-distro login ubuntu -- bash -lc 'npm install -g @openai/codex && codex --version'
```

Wrapper:

```bash
# $HOME/bin/codex
#!/data/data/com.termux/files/usr/bin/bash
exec proot-distro login ubuntu -- codex "$@"
```

Use `codex login` for the normal login flow; `codex login status` to verify. If it requires a paid ChatGPT plan or API key, report the gate instead of spending.

## Auth handling rule

For all three CLIs, use OAuth/device-code flows and never ask the user to send a code to chat. If the auth process runs in an agent-started PTY that the user cannot see, do not ask them to paste into it; either rerun the CLI in their own Termux session or use a device-auth flow whose code is entered in their browser. Confirm a browser preview exists before sending a URL. Device codes expire; rerun the command for a fresh code after a timeout.

## Antigravity first run and headless mode

The first-run wizard asks for a color scheme and a Terms/Data Use consent. The data-use checkbox is pre-checked; let the user decide, and note it can be changed later under Settings → Account → Enable Telemetry. On the first-run screen the checkbox toggles with Enter, not Space. On Android without a ZeroG VM, `agy --mode auto` is unavailable; for a trusted, fully specified local prompt use `agy -p "<prompt>" --dangerously-skip-permissions --output-format text`, then verify the actual file writes and command output.

## Codex device auth

For a headless Codex session, prefer `codex login --device-auth`: it prints `https://auth.openai.com/codex/device` and a one-time code valid for 15 minutes. Send only the URL/code to the user; never accept the code in chat. Generate the code only after the user is ready to enter it in their own browser; if the auth page shows no code field, the account may need device-code sign-in enabled under ChatGPT Security / Advanced Account Security first. Enabling that gate can sign out existing devices and Codex connections, and setup may ask for two passkeys or FIDO keys — use device passkeys where supported and never order a YubiKey or buy hardware without explicit authorization. On timeout, rerun `codex login --device-auth` for a new code. Verify with `codex login status`.

## Auxiliary tool: nomore403

Install the current release binary inside proot Ubuntu rather than running a glibc binary under Bionic. Download the matching `checksums.txt`, verify SHA-256, make the binary executable, and expose a wrapper in the normal PATH. Fetch the repository's `payloads/` directory into the same directory as the binary; a binary without `payloads/` silently skips payload checks. Treat its output as candidate mutations only: replay interesting results manually with curl and prove impact before any report.
