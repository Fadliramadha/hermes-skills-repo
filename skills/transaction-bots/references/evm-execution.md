# EVM execution checks

## Contract and configuration

- Check the RPC chain ID against the configured chain before signing; accepting a mismatched endpoint can send funds on the wrong network.
- Validate function signatures strictly and construct the ABI from the selected signature or verified contract ABI; a fixed mint ABI cannot encode a differently named function such as publicMint.
- Restrict a simple adapter to known shapes such as mint() and mint(uint256). Require explicit arguments for richer ABIs, allowlist proofs, signatures, or other contract-specific requirements; argument types alone do not explain their business meaning.
- Specify whether price means per item or per call, especially for zero-argument functions; multiplying by an unrelated quantity can overpay.
- Validate quantities, finite nonnegative prices, fee relationships, and gas limits before RPC work. Catch command parsing failures inside the user-visible error path.

## Simulation and signing

- Simulate the exact sender, calldata, and value intended for submission. Reject estimates above the gas ceiling rather than silently reducing gas below the estimate; an underfunded gas allowance can waste fees on a failed transaction.
- Enforce a total cost bound that includes value plus gas times the maximum fee, and check the wallet balance against that bound.
- Serialize signing and nonce assignment per wallet. Use the pending nonce and track submitted hashes; concurrent handlers otherwise risk nonce collisions or replacement.
- Move blocking RPC work off the Telegram event loop; receipt waits must not prevent status and cancellation handling.

## Submission and recovery

- Distinguish a receipt timeout from a failed transaction. Preserve the hash and allow later receipt lookup; a transaction may still confirm after the local wait ends.
- Never retry by blindly signing another purchase after an ambiguous broadcast result. Reconcile the known hash and nonce first; a fresh transaction may execute the purchase twice.
- If retrying propagation, reuse the same signed transaction with a bounded policy. Make replacement transactions explicit and preserve their nonce and spending limits.
- Redact errors before logging or replying; provider exceptions and HTTP logs can expose RPC credentials or Telegram tokens.

## FCFS behavior

- Define the trigger explicitly: a time, block, opening-state predicate, or manual command. Add bounded polling, cancellation, one-execution state, and stale-trigger handling for automation.
- Do not claim priority or guaranteed allocation from fast submission; inclusion depends on network conditions, fees, and contract eligibility.
- Test transaction construction and revert handling on an authorized testnet or local chain before calling the bot ready for funded use.
