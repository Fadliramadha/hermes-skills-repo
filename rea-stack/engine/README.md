# Engine Notes

## REA engine

- Package: `rea-agents@6.10.1`
- Ukuran paket + `node_modules`: sekitar 208 MB.
- Yang disalin ke repo hanya metadata dan konfigurasi:
  - `package.json`
  - `mcp.json`
  - `README.md`
  - `install.sh`
  - Codex plugin config
- Engine penuh tidak disalin agar repo tetap ringan.
- Install ulang:
  ```bash
  npm install -g rea-agents@6.10.1
  # atau
  npx -y rea-agents@6.10.1 mcp
  ```

## BugTraceAI engine

- Package metadata: `bugtraceai-cli` versi editable `4.0.37b0`.
- Sumber lokal yang tercatat di wrapper:
  ```text
  ~/.hermes/cache/scratch/bugtraceai/BugTraceAI-CLI
  ```
- Status: **hilang** — wrapper `~/bin/bugtraceai` akan gagal karena folder source dan venv tidak ada.
- Versi upstream yang tercatat di cache: `3.7.28-beta`.
- Untuk memulihkan, ikuti `../bugtraceai/README.md`.

## Ubuntu engine/tooling

- Container: `proot-distro` → `ubuntu`
- Rootfs: `/data/data/com.termux/files/usr/var/lib/proot-distro/containers/ubuntu/rootfs`
- Tool yang terlihat di rootfs: `forge`, `cast`, `anvil`, `chisel`, `codex`, `claude`, `freebuff`.
- Rootfs tidak disalin ke repo karena besar dan berisi state pengguna.
