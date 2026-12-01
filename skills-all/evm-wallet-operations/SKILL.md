---
name: evm-wallet-operations
description: Use when creating EVM wallets or completing wallet quests.
---

# EVM wallet operations

## Workflow

1. Identify whether the user requests a new wallet, an existing-wallet login, or execution of a quest. When asked to create an EOA, proceed with local creation; do not ask for an existing private key. For this user's airdrop tasks, favor direct execution of available steps over broad project research.
2. Inspect the runtime and available wallet libraries before choosing tooling. Use a dedicated project directory. For a Node environment, the tested ethers recipe is in references/wallet-creation.md.
3. Generate keys using a maintained wallet library and its cryptographic randomness. Store secrets locally with restrictive permissions and exclusive creation. Do not print private keys, mnemonic phrases, signatures, or session cookies into tool output or chat. Never overwrite an existing wallet to satisfy a repeated request.
4. Verify the saved private key and recovery phrase independently restore the same address, then sign and recover a harmless local verification message. Do not use a website login challenge for this offline check. Report the public address, secret-file location, permissions, encryption status, and checks that actually passed.
5. For quests, open the supplied destination, preserve its referral parameter, and inspect the account gate and available actions. Separate free actions from purchases, staking, top-ups, and paid calls. A general request to complete quests does not establish an unspecified spending budget.
- Verify the chain family before reusing an existing wallet. An EVM EOA cannot authenticate a TON/TonConnect dapp; chain mismatch is a blocker, not an RPC or signature-format tweak. Use the dapp's native wallet flow and never request a seed phrase or private key to bridge the mismatch.
- Treat wallet creation, wallet connection, login signature, authenticated browser session, and completed quest as separate states. A wallet existing on disk or a user logging in on their phone does not establish access in the agent's browser. Use the available secure connection flow; do not request seed phrases, private keys, passwords, OTPs, or exported session cookies in chat.
7. Execute authorized actions only when their prerequisites are present, and read back the exact account/quest state after changes. Report claimed points only when the site confirms them. State the specific missing prerequisite when blocked rather than repeatedly asking wallet-brand questions that do not resolve access.

## Delivery and safety

- Respond concisely in the user's language; give the outcome and next required input without replaying research.
- Explain that one EOA address can be used across EVM networks, while balances, gas, and quest eligibility remain network-specific.
- Explicitly label a plaintext secret file as unencrypted; filesystem mode 600 does not encrypt it or isolate it from other processes running under the same user.
- Do not automatically connect a newly generated wallet to a service, transfer funds, or edit an existing bot's wallet configuration unless the task authorizes that action.
- Keep wallet identifiers and secret values out of this skill library; they belong in the user's local wallet storage.
