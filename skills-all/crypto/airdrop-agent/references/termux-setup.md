# Termux / Android setup

Recipe for installing `aa` on Termux (aarch64, Python 3.14). Desktop hosts can use
`./install.sh` instead.

## 1. Native packages first

```bash
pkg install rust python-cryptography python-pillow python-lxml python-playwright chromium
```

`rust` is required because several Python wheels (`pydantic-core`, `cryptography`) have no
Android wheel and must be built from source. uv cannot install a rustup toolchain for the
`aarch64-linux-android` triple, so the Termux package is the only reliable source.

The prebuilt `python-*` packages let the venv reuse native extensions instead of compiling
them. Create the venv with `--system-site-packages`:

```bash
cd ~/airdrop-agent
/data/data/com.termux/files/usr/bin/python3.14 -m venv --system-site-packages .venv
```

Use the absolute interpreter path: the `python3` on PATH may be a different interpreter
(Hermes' venv) than the Termux system one.

## 2. Match the Android API level to the interpreter

Maturin tags Rust wheels with the Android API level, and uv refuses a wheel whose tag
does not match the interpreter's platform. Derive it rather than guessing from the device's
runtime SDK:

```bash
/data/data/com.termux/files/usr/bin/python3.14 -c 'import sysconfig;print(sysconfig.get_platform())'
# android-24-arm64_v8a  →  export ANDROID_API_LEVEL=24
```

On this host the value is `24`. Using the runtime SDK (`31`) built a wheel tagged
`android_31_arm64_v8a`, which uv rejected as incompatible after a long build.

## 3. Install

```bash
export UV_LINK_MODE=copy          # uv cache and venv are on different filesystems
export ANDROID_API_LEVEL=24
export UV_LOCK_TIMEOUT=600        # a stale lock otherwise burns 300 s before failing
uv pip install --python .venv/bin/python -e .
uv pip install --python .venv/bin/python telethon discord.py-self
```

Install `telethon` and `discord.py-self` even for offline use: `aa/cli.py` imports the social
modules at startup, so `aa --help` and `aa doctor --offline` raise `ModuleNotFoundError` until
they are present. Treat a missing import at CLI startup as an install step, not as a broken CLI.
If uv reports `Could not acquire lock ... is another uv process running?`, remove stale
`.lock` files under `~/.cache/uv` once (after confirming no uv process is active) and rerun.

Run this as a **background process with completion notification**. The source builds take
20+ minutes on ARM and print nothing until they finish; polling wastes turns. Verify with
`.venv/bin/aa --help` and `.venv/bin/aa doctor`, not by the existence of `.venv`.

## 4. Launcher wrapper for the Python 3.14 ABI mismatch

On Termux the system `lib-dynload/array.so` can reference `_PyType_AllocNoTrack`, a symbol the
venv interpreter does not export, so `aa` dies before argparse. Hermes ships a compatible copy;
put it first on `PYTHONPATH` in a wrapper:

```bash
#!/data/data/com.termux/files/usr/bin/bash
export PYTHONPATH="/data/data/com.termux/files/usr/lib/hermes-agent/tools/python/data/data/com.termux/files/usr/lib/python3.14/lib-dynload${PYTHONPATH:+:$PYTHONPATH}"
exec "$HOME/airdrop-agent/.venv/bin/aa" "$@"
```

`chmod +x ~/bin/aa`, verify `~/bin/aa --help`, and use that wrapper on-device instead of the raw
`.venv/bin/aa` script. The fix is verified by a direct `import array` through the wrapper.

## 5. Browser patch

Termux's Chromium works with Playwright. Confirm with a standalone probe:

```python
from playwright.async_api import async_playwright
async with async_playwright() as p:
    b = await p.chromium.launch(
        executable_path="/data/data/com.termux/files/usr/bin/chromium-browser",
        args=["--no-sandbox", "--disable-dev-shm-usage", "--disable-gpu"])
    pg = await b.new_page()
    await pg.goto("https://example.com", timeout=60000)
    print(await pg.title())
    await b.close()
```

`aa/browser/engine.py` calls `launch_persistent_context(..., channel=...)` by default, which
looks for Playwright's own bundled browser. Patch the launch call to pass
`executable_path="/data/data/com.termux/files/usr/bin/chromium-browser"` (and the args above)
so the CLI uses the system binary. Then `aa browser`, quests, `cf`, and `session warm` can run
on-device.

## Pitfalls

- Do not conclude Chromium is unavailable on Android from Playwright's default browser path —
  the system binary works; only Playwright's bundled download is missing.
- `python3` resolving to Hermes' venv explains imports that appear in one interpreter but not
  another. Use the absolute Termux path for setup commands.
- pkg post-install hooks may print `dlopen failed: cannot locate symbol "_PyType_AllocNoTrack"`
  from pip internals; this is a post-install-script issue, not a failed package install.
  Verify the module import directly with the Termux interpreter.