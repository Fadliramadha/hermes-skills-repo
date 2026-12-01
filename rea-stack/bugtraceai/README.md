# BugTraceAI CLI

## Status

- Wrapper `~/bin/bugtraceai` ada.
- Source yang dituju wrapper:
  ```text
  ~/.hermes/cache/scratch/bugtraceai/BugTraceAI-CLI
  ```
  saat ini **tidak ada**.
- Venv yang dituju:
  ```text
  ~/.hermes/cache/scratch/bugtraceai/venv
  ```
  juga **tidak ada**.
- Jadi perintah `bugtraceai` saat ini akan gagal sampai source/venv dipulihkan.

## Versi

- `version_cache.json` mencatat upstream: `3.7.28-beta`.
- Cache uv mencatat editable package: `4.0.37b0`.
- Jangan menganggap salah satunya sebagai yang aktif sebelum `bugtraceai --help` berhasil.

## Wrapper yang tersimpan

Wrapper ada di `../wrappers/bugtraceai` dan berisi:

```bash
#!/data/data/com.termux/files/usr/bin/bash
cd "$HOME/.hermes/cache/scratch/bugtraceai/BugTraceAI-CLI" || exit 1
export LOCAL_API_KEY=ollama
export PLAYWRIGHT_NODEJS_PATH="$(command -v node)"
export PLAYWRIGHT_CHROMIUM_EXECUTABLE="$(command -v chromium-browser)"
export PLAYWRIGHT_BROWSERS_PATH="$HOME/.cache/ms-playwright"
mkdir -p "$PLAYWRIGHT_BROWSERS_PATH"
exec "$HOME/.hermes/cache/scratch/bugtraceai/venv/bin/python" -m bugtrace "$@"
```

## Cara memulihkan

1. Clone source:
   ```bash
   mkdir -p ~/.hermes/cache/scratch/bugtraceai
   cd ~/.hermes/cache/scratch/bugtraceai
   git clone https://github.com/BugTraceAI/BugTraceAI-CLI.git
   ```
   Jika clone timeout, pakai tree API + raw.githubusercontent.com seperti di skill `bugtraceai-termux-setup`.

2. Buat venv:
   ```bash
   uv venv --system-site-packages ~/.hermes/cache/scratch/bugtraceai/venv --python python3.14
   ```

3. Install package editable:
   ```bash
   cd ~/.hermes/cache/scratch/bugtraceai/BugTraceAI-CLI
   UV_LINK_MODE=copy ANDROID_API_LEVEL=24 \
     uv pip install --python ~/.hermes/cache/scratch/bugtraceai/venv/bin/python -e . --no-deps
   ```

4. Install dependency ringan, lalu test:
   ```bash
   ~/bin/bugtraceai --help
   ```

## Aturan

- Jangan jalankan BugTraceAI ke target bounty sebelum cek aturan program.
- Jangan pakai provider berbayar tanpa izin.
- Jangan simpan API key di repo.
- Temuan BugTraceAI adalah kandidat sampai divalidasi manual.
