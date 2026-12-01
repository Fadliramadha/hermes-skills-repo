# Local EOA creation with ethers

Use this recipe when Node is available and a new EVM wallet is requested.

1. Probe Node and resolve `ethers` before installation. If absent, install within the dedicated tools project:
   `npm install --prefix <project-dir> ethers@6 --ignore-scripts --no-audit --no-fund`
2. Run the creation script from that project so module resolution uses its local dependency. Import `Wallet` and `verifyMessage` from `ethers`, plus Node `fs` and `path`.
3. Set `process.umask(0o077)` before creating secret files. Create a wallet storage directory with mode `0o700`; check existing directory permissions separately because recursive mkdir does not tighten them.
4. Generate with `Wallet.createRandom()`. Store address, privateKey, mnemonic.phrase, derivation path, and purpose in a uniquely named local JSON file. Use `fs.writeFileSync(..., {flag: 'wx', mode: 0o600})` so collisions cannot overwrite existing keys. Keep storage outside source repositories. This JSON recipe is plaintext, not an encrypted keystore.
5. Read the saved file internally without printing it. Restore with `new Wallet(saved.privateKey)` and `Wallet.fromPhrase(saved.mnemonic)` for the default derivation path; require both addresses to equal the original. For a custom path, restore using the explicitly recorded path.
6. Sign a local message such as `Local wallet ownership check. No login or transaction authorization.` Require `verifyMessage(message, signature)` to equal the wallet address. Do not output the signature.
7. Print only public address, absolute secret-file path, actual mode from `fs.statSync(file).mode & 0o777`, and verification result. On failure, omit secret-bearing objects and do not silently create a replacement wallet.
8. Explain the need for a secure backup and that no network funding, account connection, or transaction follows from this offline check. If encryption is requested, use a supported keystore flow with secure passphrase entry rather than accepting a password in chat.
