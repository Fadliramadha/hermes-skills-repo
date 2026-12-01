# Bundle and publish skills

Use when the user asks to combine the skill library into one file, make an index, or package it as a zip/repo.

## Inventory first

- `skills_list` returns active names, not reliable paths.
- Find the actual files:
  ```bash
  find ~/.hermes/skills -name SKILL.md -type f | sort
  ```
- Skill directories can be direct or nested under categories (`crypto/airdrop-agent`, `research/rea-*`). Map by skill name; do not assume every path is `~/.hermes/skills/<name>/SKILL.md`.
- Exclude `.locks`, `.git`, `node_modules`, `cache`, `rootfs`, `.env`, vault files, and credentials.

## Combined file

Use Python rather than shell echo loops; it preserves bytes and handles long paths.

- Read each selected `SKILL.md`.
- Write a block:
  ```markdown
  # SKILL N: <relative-path>/SKILL.md
  <file contents>
  ---
  ```
- Output `combined-all-skills.md`.
- Verify the number of `# SKILL` headers equals the selected count and report the byte size; do not paste the full file into chat.

## Index

Build `skills-index.md` from each `SKILL.md` frontmatter:

- skill name
- absolute source path
- category (direct skill => `-`; nested => top directory)
- tags from `metadata.hermes.tags` or `tags: [...]`
- description
- version

Parse simple YAML lines or use a real YAML parser. Tags may be missing; do not infer them from the directory name.

## Repo

- Create the repo directory.
- Copy each selected skill directory into `skills/<name>/` with `shutil.copytree`; never copy `node_modules`, caches, or rootfs images.
- Add `README.md`, `skills-index.md`, `combined-all-skills.md`, and the bundle zip.
- `git init`, set repo-local identity if `user.name`/`user.email` are unset, `git add -A`, commit.
- Push only when the user supplies a remote URL. Never ask for a GitHub token in chat.

## GitHub push without a token

When `gh` is missing and no HTTPS credential helper is configured:

1. Verify the absence before assuming a blocker:
   ```bash
   git remote -v
   git config --global --get credential.helper || true
   ls -la ~/.ssh
   ```
2. Create a dedicated key if none exists:
   ```bash
   mkdir -p ~/.ssh
   ssh-keygen -t ed25519 -N '' -f ~/.ssh/id_ed25519 -C '<repo>@termux'
   chmod 600 ~/.ssh/id_ed25519
   cat ~/.ssh/id_ed25519.pub
   ```
3. Point the remote at SSH and have the user add the **public** key as a repo Deploy key with **Allow write access** (or as an account SSH key). Never transmit the private key.
   ```bash
   git remote set-url origin git@github.com:<owner>/<repo>.git
   ```
4. After the user confirms, push with prompts disabled so missing auth fails fast instead of hanging:
   ```bash
   GIT_TERMINAL_PROMPT=0 git push -u origin main
   ```
5. If using the Hermes vault instead, verify the saved origin is exactly `https://github.com`. A typo such as `https://github.ub.com` makes `browser_vault fill` refuse with `origin_mismatch`; fix the vault item rather than retrying the fill.

## Zip

Use Python `zipfile.ZipFile(..., ZIP_DEFLATED)`:

- walk the repo
- skip `.git`
- skip nested `node_modules`, caches, and runtime state
- verify the archive with `len(zip.namelist())` and report size

## REA/BugTraceAI stack

REA package lives under `~/.local/share/rea/node_modules/rea-agents`; the full tree can be ~208 MB. Copy only:

- `package.json`
- `mcp.json`
- `README.md`
- `install.sh`
- `.codex-plugin/*.json`
- the `~/bin/rea` wrapper

Add a sanitized `mcp/hermes-mcp-rea.yaml` and the upstream `mcp.json`. Never include live tokens.

BugTraceAI's wrapper hardcodes source and venv under `~/.hermes/cache/scratch/bugtraceai/`; copy the wrapper, not the source or venv. Mark the stack BLOCKED if `~/bin/bugtraceai --help` fails because the source directory is missing.

Ubuntu: document `proot-distro login ubuntu` and tool paths. Do not copy the rootfs.

Methods: add `methods/README.md` with a selection matrix (REA, BugTraceAI, XE, scope research, evidence, EVM, bots, airdrop, make.fun, orchestration) and the always-on safety rules.

## Pitfalls

- `cp -r ~/.hermes/skills/*` misses nested categories and may copy huge caches.
- `git commit` fails when repo-local `user.name`/`user.email` are unset; set them before committing.
- A zip can silently include `.git` or credentials; exclude both.
- A combined file can be large; write it to disk, verify counts, and report only the path and size.
- Do not include API keys, OTPs, passwords, wallet seeds, or vault contents in the repo.
