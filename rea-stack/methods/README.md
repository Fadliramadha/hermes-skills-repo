# Metode Gabungan

Peta pemakaian tool dan skill. Bukan pengganti aturan platform bounty.

## Matriks pemilihan

| Situasi | Metode utama | Tool/skill |
|---|---|---|
| Binary, firmware, Electron, JS bundle, managed app | REA | `reverse-engineer-anything`, `rea` CLI/MCP |
| Web app dengan login/IDOR/business logic | BugTraceAI + REA | `bugtraceai-termux-setup`, `reverse-engineer-anything` |
| Authenticated IDOR / authz / business logic | Account-scoped manual testing | `authenticated-idor-business-logic` |
| Delphi/Gensyn evidence mining | Sourced facts, bukan scan | `bounty-scope-research` + `references/delphi-evidence-mining.md` |
| Smart contract / authorization boundary | XE | `xe-agentic-three-layers` |
| Cek eligibility, fee, KYC, residency | Scope research | `bounty-scope-research` |
| Simpan bukti read-only | Evidence | `bounty-readonly-evidence` |
| Wallet/quest EVM | EVM ops | `evm-wallet-operations` |
| Bot transaksi | Transaction bot | `transaction-bots` |
| Airdrop via `aa` | Airdrop agent | `airdrop-agent` |
| make.fun loop/score | Source bundle loop | `makefun-bounty-loop`, `makefun-source-bundle` |
| Delegasi ke Codex/Claude/Antigravity | Orchestration | `agent-cli-orchestration` |
| Kampanye bounty multi-target | Executive protocol | `bounty-executive-protocol` |

## Aturan selalu

1. Cek scope dan aturan program sebelum scan/exploit.
2. Jangan pakai identitas palsu; akun dan payout harus identitas nyata.
3. Jangan bayar fee/KYC/gas tanpa izin eksplisit.
4. Jangan submit temuan yang belum divalidasi.
5. Jangan submit evidence lemah, duplicate, consensus umum, atau hanya untuk mengisi kuota.
6. Jangan mencampur hasil agent/perangkat lain seolah-olah dari sesi ini.
7. Untuk smart contract: XE dulu, bukan exploit mainnet buta.
8. Untuk web: read-only evidence dulu; authenticated testing hanya jika akun dan scope sah.
9. Untuk Delphi evidence: hanya fakta bersumber yang belum priced; kalau tidak ada, cek resolution criteria dan berhenti.
10. Semua status harus eksplisit: sukses, gagal, error, blocked, next action.

## Alur kerja minimum

```text
scope research
  -> eligibility gate
  -> read-only recon
  -> pilih metode (REA / BugTraceAI / XE)
  -> validasi lokal
  -> PoC minimal
  -> cek aturan submit
  -> submit hanya jika valid
  -> catat hasil + rep
```

## REA

- CLI: `~/bin/rea`
- MCP: `rea mcp`
- Cocok untuk: static analysis, decompile, call graph, Electron/JS, Android, firmware, evidence bundle.
- Batas: Android arm64 bukan host penuh untuk semua engine.

## BugTraceAI

- Wrapper: `~/bin/bugtraceai`
- Cocok untuk: focused XSS/SSRF/SQLi/LFI/IDOR/JWT, scanner-assisted triage.
- Batas: source/venv lokal saat ini hilang; jangan dianggap siap sampai `--help` jalan.
- Temuan = kandidat, bukan bug valid.

## XE

- Cocok untuk: smart contract authorization boundary, signature domain, role/permission, upgradeability.
- Wajib: scope contract, fork test, no mainnet write, no paid gas.
- Jangan paksa exploit jika tidak ada jalur non-privileged.

## Ubuntu

- `proot-distro login ubuntu`
- Foundry tersedia untuk test smart contract.
- Jangan salin state/credential dari rootfs ke repo.
