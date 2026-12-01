# Hermes Skills Repo

Satu repo berisi **semua skill yang ada di perangkat**, plus file gabungan, index, dan stack REA/BugTraceAI.

## Struktur

- `skills-all/` — **62 folder skill** dari `~/.hermes/skills`, lengkap dengan `SKILL.md`, `references/`, `scripts/`, `templates/`.
- `skills/` — 17 skill kurasi awal (dipertahankan supaya tidak menghapus struktur lama).
- `combined-all-skills.md` — **62 `SKILL.md`** digabung jadi satu file.
- `skills-index.md` — index **62 skill**: path asli, kategori, tag, deskripsi, versi.
- `skills-bundle.zip` — zip dari combined + index + README.
- `rea-stack/` — gabungan REA, BugTraceAI, MCP server, engine notes, Ubuntu, dan metode.

## Cakupan

- Total `SKILL.md` di perangkat: **62**
- Total `SKILL.md` di `skills-all/`: **62**
- Tidak ada skill yang terlewat dari `~/.hermes/skills`.
- Skill baru: `authenticated-idor-business-logic` (authenticated IDOR + business logic).
- Folder `.locks` tidak disalin karena bukan skill.

## Path repo lokal

`/data/data/com.termux/files/home/.hermes/cache/scratch/skills-repo`

## Catatan

- File asli di `~/.hermes/skills/` tidak diubah.
- `skills/` dan `skills-all/` adalah salinan, bukan symlink.
- BugTraceAI source/venv masih **BLOCKED**; lihat `rea-stack/bugtraceai/README.md`.
- Rootfs Ubuntu tidak disalin ke repo; lihat `rea-stack/ubuntu/README.md`.
- Untuk push ke GitHub: `git push -u origin main`.
