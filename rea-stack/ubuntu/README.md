# Ubuntu (proot-distro)

## Status

- `proot-distro` terpasang di `/data/data/com.termux/files/usr/bin/proot-distro`.
- Container `ubuntu` ada.
- Rootfs:
  ```text
  /data/data/com.termux/files/usr/var/lib/proot-distro/containers/ubuntu/rootfs
  ```

## Masuk Ubuntu

```bash
proot-distro login ubuntu
```

## Setup dari nol

```bash
pkg install proot-distro
proot-distro install ubuntu
proot-distro login ubuntu
```

## Tool yang terlihat di rootfs

- Foundry: `forge`, `cast`, `anvil`, `chisel` di `/opt/foundry`
- Node CLI: `codex`, `claude`, `freebuff`
- Chromium dan cache build

## Catatan

- Rootfs tidak disalin ke repo karena berisi state besar dan data pengguna.
- Jangan menyalin kredensial dari `.codex`, `.claude`, `.makefun`, atau cache browser ke repo.
- Untuk pekerjaan smart contract, gunakan Foundry di dalam Ubuntu.
- Untuk pekerjaan REA/BugTraceAI, jalankan dari Termux kecuali tool membutuhkan Linux penuh.
