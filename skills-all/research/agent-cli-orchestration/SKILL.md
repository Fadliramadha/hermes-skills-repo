---
name: agent-cli-orchestration
description: Use when delegating coding tasks to CLI agents.
version: 1.0.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [orchestration, cli-agents, claude-code, codex, antigravity]
---

# Agent CLI orchestration

## When to Use

Use when the user asks you to act as orchestrator and delegate execution to Claude Code, Codex, Antigravity, or similar CLI agents, or asks you to install/authenticate those executors on Termux/Android.

## Procedure

1. Check what is actually installed with `command -v claude codex agy` before promising delegation. Installed, authenticated, and actually used are three separate states; report them separately.
2. Install without spending. Prefer each vendor's free installer or npm package. On Termux/Android, native arm64 builds may be unavailable for some CLIs; install inside `proot-distro login ubuntu` when the native binary refuses Android, then expose a wrapper in the normal PATH.
3. Verify each CLI with `--version` before attempting auth. A wrapper that calls `proot-distro login ubuntu -- <cli> "$@"` is acceptable when the binary is glibc-only.
4. Start auth only when the user explicitly asks for it. Use OAuth/device-code flows; never ask for or accept a password, API key, or auth code in chat. First confirm where the user can interact: a PTY or browser tab started by the agent is usually not visible on the user's device, so do not tell them to paste a code into it unless a browser preview is confirmed. For a headless flow, give the user the exact command to run in their own Termux session, or use device-auth where the code is entered in their own browser. Send the login URL/device code only when it belongs to the user's own flow. Device codes expire; after a timeout, rerun the auth command to obtain a fresh code instead of reusing the expired one. For manual handoffs, give one copyable step per message with no `$` or `#` prefix and wait for the user's confirmation before the next step.
5. Confirm auth with the CLI's own status command. Do not claim a CLI is ready to execute before status says it is signed in.
6. Delegate only tasks that the target competition/program permits. A strict Freebuff-only build must be written by Freebuff, not by Claude, Codex, Antigravity, or Hermes. For Make.fun program/v1 entries, declare the actual harness, version, provider, model and effort in the transcript bundle.
7. After delegation, verify the artifact (file writes, commits, test output, session logs). A CLI being launched is not evidence that it completed the task. For browser/dashboard work, also load the rendered screenshots with vision and confirm every required section is visible; a tool reporting "done" is not evidence the artifact is legible. For headless Codex work, use `codex exec -C <repo> -s danger-full-access --trust --output-last-message <file> "$(cat <prompt-file>)"`; keep the prompt in a file so exact wording and paths survive, and verify the CLI's self-report against generated outputs and command exit codes before committing.

## Pitfalls

- Do not install paid plans, API credits, or prerequisite subscriptions without explicit authorization; report the paywall and stop. Claude Code OAuth may require a paid plan or personal API key; stop at that gate.
- Do not accept an OAuth code, device code, API key, or token in chat; the user enters it in the terminal or browser. A manual login in the user's own browser does not authenticate the agent's managed browser.
- Do not assume Google OAuth will accept an automated browser login; if it returns `signin/rejected`, stop and require a user-visible browser preview or a CLI flow the user controls.
- Do not treat a pre-checked ToS/data-use consent as automatically approved; it is the user's privacy decision, so let them choose. On Antigravity's first-run screen the checkbox is toggled with Enter, and the preference can be changed later under Settings → Account → Enable Telemetry.
- Do not run automated CLI handoffs faster than the user can follow: collapse to one numbered step with one exact command when they say they do not understand.
- Do not assume an installer put the binary on PATH; add a wrapper in a PATH directory and verify with `--version`.
- Do not install optional CLIs, training platforms, or helper skills merely because they look useful. Skip them until an active step needs them; install only when the need is concrete, and state when nothing will be installed.
- Do not narrate a CLI as an executor while its auth is still `loggedIn: false` or it asks to sign in.
- Do not device-auth a Codex account before the user has cleared account security gates; enabling Advanced Account Security can require two passkeys/FIDO methods and sign out existing Codex connections, and the one-time code expires in 15 minutes. Wait until the user is back on the device-code page, then generate a fresh code. Never buy a hardware key for this without explicit spending authorization.
- Do not let an external CLI write code for a competition whose transcript gate requires a specific harness.
- For Antigravity print mode, pass `--print-timeout` with a duration unit (`25m`, not `1500`) and select an effort level the model supports (`xhigh` when `max` is rejected). On Android hosts without a VM, omit `--mode auto`; the CLI warns that it is unavailable and continues in default mode.
- When an executor returns a quota or resource-exhausted error, report the limit and switch to another already-authenticated executor; do not buy an upgrade for a free-entry task.

See `references/cli-install-auth.md` for the install and auth commands that work on Termux/Android.
