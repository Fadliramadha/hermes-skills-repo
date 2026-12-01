# Testnet faucets and keyless verification

Use when claiming faucet tokens or proving that a testnet claim landed.

## Sepolia faucet selection

- Google Cloud Web3 faucet: no mainnet-balance requirement, but needs a signed-in Google session. A click can show a "You are signed out" warning while the drip is still broadcast, so never conclude failure from that message alone.
- Alchemy faucet: no account, but eligibility requires at least 0.001 ETH on Ethereum mainnet plus real mainnet activity and a low testnet balance. Do not plan around it for a fresh airdrop wallet.
- PoW/captcha faucets: keyless but slow; treat them as a fallback when no Google session and no mainnet activity exist.
- `aa testnet faucets --chain sepolia` lists configured faucets and cooldowns; read the note field for the login requirement before trying one.

## Keyless balance and transaction proof

Public RPC endpoints may be Cloudflare-blocked or require a paid plan. A Blockscout explorer API is a keyless alternative:

```sh
curl -sS --max-time 40 \
  'https://eth-sepolia.blockscout.com/api/v2/addresses/<address>' | head -c 800
curl -sS --max-time 40 \
  'https://eth-sepolia.blockscout.com/api/v2/addresses/<address>/transactions' | head -c 2000
```

Read `coin_balance` in wei and confirm an incoming `coin_transfer` with the expected value and `status: ok`. Report the exact tx hash and balance only after this read-back.

## Bridge readback mismatch

If a bridge UI shows `0 available` but a keyless explorer read shows the expected balance, do not conclude the faucet failed or keep re-claiming. The bridge's RPC or anti-bot layer may be misreading the account. Check whether the destination chain has its own native faucet that pays directly into the same EVM address; use that instead of debugging the bridge. Bridging is a convenience, not a prerequisite, when a direct faucet exists.

## Signing boundary

A faucet only needs a public address. A bridge, swap, launch or any other state-changing action needs the private key for that address. If the user pastes an address that is not in the local `aa` identity or Hermes vault, do not attempt to sign: ask them to perform the bridge in their own wallet or save that key through the secure vault first.
