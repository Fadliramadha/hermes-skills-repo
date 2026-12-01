---
name: bugtraceai-termux-setup
description: Use when setting up BugTraceAI CLI on Termux/Android.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [bugtraceai, termux, android, setup, bug-bounty]
    related_skills: [reverse-engineer-anything, bounty-scope-research, bounty-readonly-evidence]
---

# BugTraceAI CLI on Termux/Android

## When to Use

Use this when installing or running BugTraceAI CLI on a Termux aarch64 Python 3.14 host. It is a workflow note, not a substitute for the upstream README.

## Source acquisition

- `git clone https://github.com/BugTraceAI/BugTraceAI-CLI.git` and `codeload.github.com`/`api.github.com` tarball URLs can time out from the terminal.
- The browser can open `https://api.github.com/repos/BugTraceAI/BugTraceAI-CLI/git/trees/main?recursive=1`; capture `document.body.innerText` to `tree.json`.
- `raw.githubusercontent.com/BugTraceAI/BugTraceAI-CLI/main/<path>` works from Python. Download each blob from the tree with `urllib.request` in a `ThreadPoolExecutor`; 699 blobs / 7.57 MB at commit main (CLI 4.0.37b0).

## Install

- Create a venv with `uv venv --system-site-packages <venv> --python python3.14`, then `UV_LINK_MODE=copy uv pip install --python <venv>/bin/python -e . --no-deps`.
- Install a custom `reqs-lite.txt` rather than `pyproject.toml` dependencies: drop `psutil` (system site packages), `google-generativeai` (pulls `grpcio`, which fails with `ImportError: _PyType_AllocNoTrack` when building on Termux), and `torch`/`sentence-transformers`/`lancedb` (no usable Android py3.14 wheels).
- Set `ANDROID_API_LEVEL=24` for maturin/Rust wheels such as `jiter` and `cryptography`. On Android, `UV_LINK_MODE=copy` avoids hardlink/symlink rename failures.
- Dependency install can exceed the 420 s foreground tool cap; run it as a background process with `notify=true` and inspect its log.
- Termux Python 3.14's compiled `array` module can fail with `_PyType_AllocNoTrack`. `multidict`, `rich`, and other packages import it at startup. Put a pure-Python `array.py` shim (a `list` subclass with `typecode`, `tolist`, `frombytes`, `tobytes`, `__copy__`) in the venv, and load it from `sitecustomize.py` into `sys.modules` before stdlib is imported. Verify with `python -m bugtrace --help`; a working install prints the Typer command list and loads whichever provider preset is active (OpenRouter v2 after key setup).
- When a setup script inserts model overrides into `bugtraceaicli.conf`, match the exact section header with a line-anchored regex such as `(?m)^\[LLM_MODELS\]\s*$`. A plain substring match also hits comments that mention `[LLM_MODELS]`, drops the block into a comment, and makes configparser fail on a stray `.`.
- Test setup automation with a dummy key before handing it to the user: run the script, verify `ACTIVE` and the first model line, confirm the provider preset loads, then restore `.env` and the config. A helper that writes credentials must be proven without exposing or keeping a real key.
- The `~/bin/bugtraceai` wrapper hardcodes source at `~/.hermes/cache/scratch/bugtraceai/BugTraceAI-CLI` and venv at `.../venv`. If that scratch directory is pruned, the wrapper exits before Python starts. Check both paths and run `~/bin/bugtraceai --help` before reporting the tool as available; restore source/venv with the Install steps rather than diagnosing a provider or dependency bug from a missing source directory.

## Runtime limits

- This host has no Docker. Some Docker-backed agents are unavailable; Go fuzzers and Playwright/Chromium validation can still be used. Ollama can be installed from Termux pkg, but see the performance note below. If `SQLMapAgent` reports that Docker is unavailable, label SQLi coverage as limited to the native agent; do not call a clean SQLi result complete coverage.
- Agentic scanning needs an LLM provider. Check only presence, never values: `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, `ZAI_API_KEY`. If all unset and no local model exists, BugTraceAI cannot run its agents.
- Never add a paid provider key without explicit user authorization. Never paste or store credentials in chat.
- OpenRouter free setup: create the key at `https://openrouter.ai/keys`, then run `bash ~/.hermes/cache/scratch/bugtraceai/setup-openrouter.sh` with hidden input. The script writes `.env` (mode 600), sets `[PROVIDER] ACTIVE = openrouter-v2`, and overrides every model slot to `openrouter/free` under `[LLM_MODELS]`. Do not use colon-suffixed slugs like `nvidia/...:free` there: BugTraceAI's model validator rejects `:` in the model part.
- Local Ollama is installable via `pkg install ollama`; models `qwen2.5:0.5b` and `qwen2.5:1.5b` work, but inference on this host is far too slow for agentic scans (minutes for two tokens). Use it only as an offline fallback, not as the main provider.
- Playwright on Android needs `PLAYWRIGHT_NODEJS_PATH`, `PLAYWRIGHT_CHROMIUM_EXECUTABLE`, and `PLAYWRIGHT_BROWSERS_PATH` set in the wrapper. Patch every `chromium.launch()` call to pass `executable_path`: `DOMXSSDetector.start()`, `core/boot.py::_check_browser`, `tools/visual/browser.py::start`, and `tools/visual/verifier.py::_setup_browser`. Without all four, the non-focused scan fails first at boot and then at scanner preflight with `chromium is not supported on <unknown>`. Also make `pyarrow` optional in `bugtrace/memory/manager.py` when LanceDB is unavailable.
- Verify the final setup with a bounded local XSS scan; a successful run reports `SELF-VALIDATED XSS`, `Headless browser started`, and a report path. Treat findings from the local synthetic target as tool verification only, not bounty findings.

## Provider selection for no-spend work

- Prefer OpenRouter for BugTraceAI CLI: it is a native provider preset and its public model list includes `:free` models, so no paid provider is needed. Verify the current free slugs from `https://openrouter.ai/api/v1/models` before configuring; do not hardcode remembered model names.
- Create the key at the provider's own key page, enter it locally in the TUI via Provider/F7 or a hidden prompt, and leave model slugs as configuration only. Verify the canonical domain before sending a link (OpenRouter is `openrouter.ai/keys`); onboarding may show a credit limit that is a cap, not a charge, so never add a payment method for free-model work. A config template may contain model names but must never contain a key. If the provider requires email verification, do not invent credentials, use a disposable inbox, or promise to create the key yourself; ask the user to create it or to provide a verified session they control.
- After setup, use `openrouter/free` for every `LLM_MODELS` slot. Do not paste colon-suffixed slugs like `nvidia/...:free` into `bugtraceaicli.conf`: the model validator rejects `:` in the model part. If the live free list offers a non-colon vision slug, put it in `VISION_MODEL`/`VALIDATION_VISION_MODEL` only; otherwise leave the router. If free-tier rate limits appear, reduce concurrency instead of silently moving to paid models.
- Treat Ollama/llama.cpp as a fallback only when a local model is actually installed; do not assume it exists on this host. On Termux aarch64, `qwen2.5:0.5b` and `1.5b` pull successfully but inference is too slow for agentic scans (a 2-token completion took ~3m18s even with context 512, and BugTraceAI LLM calls timed out at 90s during a local XSS scan).

## Scan workflow

- Before pointing BugTraceAI at a bounty program, confirm the program-specific rules allow scanner/automation-generated reports; see the bounty-scope-research skill. A program may tolerate low-rate manual tests while still excluding findings generated or used with automated tools.
- Run one target and one scan at a time to completion, then triage before starting the next. A bounded `--url-list-file` keeps rate limits, SOC noise, CPU usage, and attribution manageable; focused modes skip the boot sequence, while a normal scan exercises boot plus scanner preflight.
- Prefer focused modes (`--xss`, `--ssrf`, `--sqli`, `--lfi`, `--idor`, `--jwt`) for first-pass no-spend triage: they finish faster, expose the exact parameters tested, and avoid the long multi-agent fan-out of a normal scan. A zero-finding focused run means those parameters only, not proof the target is clean. Reserve normal scans for a target whose rules permit broader automated testing and where a long bounded run is justified.
- For a focused run on a SPA with no discovered parameters, record the auto-discovered generic parameter list in the evidence. Generic parameters such as `view`, `lang`, `theme`, `type`, `mode`, or `tab` are what the tool actually tested; do not generalize a clean result beyond that list.
- A normal scan with `--url-list-file` also needs the positional target URL; without it BugTraceAI rejects the list as `No valid URLs found ... matching domain`. Focused modes (`--xss`, `--ssrf`, `--sqli`, `--lfi`, `--idor`, `--jwt`) can auto-discover parameters and do not need a URL list; they also skip the boot table, so verify a normal scan separately when checking boot or scanner preflight.
- A scan terminated by `timeout` (exit 124) has no final verdict. Read partial report directories and logs if useful, but never present it as a completed scan. Treat any agent `validated_count` as a candidate until independently reproduced with a raw request/response. If a scan completes but logs provider exhaustion or repeated LLM retries, report that the LLM-assisted phases degraded and do not present a zero-finding result as full coverage.

## Reporting rule

- BugTraceAI output is AI-assisted and can contain false positives. Treat findings as candidates until validated in-browser or with a real PoC.
- Replay an HTTP response-header-injection candidate with the exact byte sequence before accepting it. A `%0D%0A` in a `Location` header is percent-encoded text, not a raw CRLF split; require raw newline bytes in the actual response header plus a concrete impact before calling it valid.
- Do not submit a bug report when there is no validated finding. Keep evidence paths and label candidates `NOT VALIDATED`.
