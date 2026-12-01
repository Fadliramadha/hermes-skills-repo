# REA + BugTraceAI + MCP + Ubuntu Stack

Satu folder gabungan untuk semua aset REA, BugTraceAI, MCP server, engine, Ubuntu, dan metode kerja yang terkait.

## Isi

- `rea/` — metadata dan konfigurasi MCP dari `rea-agents@6.10.1`.
- `engine/` — catatan engine REA dan BugTraceAI; package penuh tidak disalin karena berisi `node_modules` 208 MB.
- `bugtraceai/` — wrapper dan status BugTraceAI CLI.
- `mcp/` — konfigurasi MCP server untuk Hermes dan format upstream.
- `ubuntu/` — catatan dan perintah untuk proot Ubuntu.
- `wrappers/` — wrapper `rea` dan `bugtraceai` dari `~/bin`.
- `methods/` — peta metode: REA, BugTraceAI, XE, scope research, read-only evidence, EVM, transaction bot, airdrop, make.fun, agent orchestration, bounty executive protocol.

## Status singkat

- **REA:** terpasang `rea-agents@6.10.1`; CLI `~/bin/rea`; MCP server terdaftar di `~/.hermes/config.yaml`.
- **BugTraceAI:** wrapper ada, tetapi source dan venv lokalnya saat ini **hilang**. Tidak bisa dijalankan sampai source/venv dipulihkan.
- **Ubuntu:** `proot-distro` terpasang dan container `ubuntu` ada. Rootfs tidak disalin ke repo (terlalu besar).
- **MCP:** `mcp/hermes-mcp-rea.yaml` adalah konfigurasi sanitized; `mcp/rea-upstream-mcp.json` adalah format `npx` dari upstream.

## Batasan

- Jangan salin `node_modules` ke repo.
- Jangan simpan API key, token, password, atau OTP di repo.
- BugTraceAI dan REA harus dijalankan sesuai aturan platform bounty masing-masing.
- Android arm64 tidak selalu didukung penuh oleh engine native; cek `rea doctor` dan `rea mcp doctor`.

## Mulai cepat

```bash
# REA CLI
~/bin/rea --help

# MCP server (dari config Hermes)
# command: node ~/.local/share/rea/node_modules/.bin/rea mcp

# Ubuntu
proot-distro login ubuntu
```
