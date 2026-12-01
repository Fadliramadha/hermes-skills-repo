# REA Stack Overview

## Terpasang

- Package: `rea-agents@6.10.1`
- CLI entry: `~/.local/share/rea/node_modules/.bin/rea`
- Wrapper: `~/bin/rea`
- MCP server: `rea mcp`
- Home state: `~/.local/share/rea/`
- Package docs: `README.md` (salinan upstream)

## MCP

- Upstream `mcp.json` memakai:
  ```json
  {"mcpServers":{"rea":{"command":"npx","args":["-y","rea-agents@6.10.1","mcp"]}}}
  ```
- Hermes lokal memakai binary langsung:
  ```yaml
  mcp_servers:
    rea:
      command: /data/data/com.termux/files/usr/bin/node
      args: [/data/data/com.termux/files/home/.local/share/rea/node_modules/.bin/rea, mcp]
      enabled: true
      env:
        GHIDRA_INSTALL_DIR: /data/data/com.termux/files/home/ghidra_12.2_PUBLIC
        JAVA_HOME: /data/data/com.termux/files/usr/lib/jvm/java-25-openjdk
  ```

## Catatan Android

- `rea` CLI target-free bisa jalan.
- Beberapa target native/engine bisa `unsupported_host` di Android arm64.
- Ghidra 12.2 terpasang, tetapi `available` bisa `false` tergantung target.
- Untuk memulihkan integrasi Hermes:
  ```bash
  rea setup --client hermes --skill-client hermes --yes
  ```
