# Hermes Skills Repo

Satu repo berisi **semua skill yang ada di perangkat**, plus file gabungan, index, dan stack REA/BugTraceAI.

## Struktur

- `skills-all/` — **62 folder skill** terinstal dari `~/.hermes/skills`, lengkap dengan `SKILL.md`, `references/`, `scripts/`, `templates/`.
- `skills-extra-device/` — **46 `SKILL.md` tambahan** di luar `~/.hermes/skills` (package/cache/project-local), dengan struktur path asli.
- `skills/` — 17 skill kurasi awal (dipertahankan supaya tidak menghapus struktur lama).
- `combined-all-skills.md` — **108 `SKILL.md`** digabung jadi satu file (62 installed + 46 extra).
- `skills-index.md` — index **108 skill**: scope, path asli, kategori, tag, deskripsi, versi.
- `skills-extra-device-index.md` — index khusus 46 skill tambahan.
- `skills-bundle.zip` — zip dari combined + index + README.
- `rea-stack/` — gabungan REA, BugTraceAI, MCP server, engine notes, Ubuntu, dan metode.

## Cakupan

- Total `SKILL.md` skill terinstal: **62**
- Total `SKILL.md` di `skills-all/`: **62**
- Total `SKILL.md` extra di luar `~/.hermes/skills`: **46**
- Total keseluruhan di repo: **108**
- Tidak ada `SKILL.md` di `~/.hermes/skills` yang terlewat.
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
