# CertiK Hunt — access and eligibility quick reference

## Access ladder
- Challenger: security challenges only.
- Sentinel: challenges + full bug-bounty program detail page (scope/assets/reward ranges).
- Vanguard: report submission and the whole report pipeline. Bug-bounty reports require Vanguard.
- Access comes from an approved application with a verified CertiK email or a manual invite code (starts at Challenger). Promotions are manual; no published automatic threshold. Strong challenge results are the intended signal.

## Hard rules
- Never test on mainnet or public testnets against deployed code. Smart-contract/DLT PoC must run on a local fork; Web/App needs reproducible steps plus screenshots, recording and/or HTTP traces.
- Scanner output without demonstrated impact is out of scope. Automated finding reports cannot be submitted as-is.
- Universal exclusions include social engineering, phishing, physical attacks, third-party contracts/oracles, known issues, theoretical impacts, best practices, DoS/DDoS, self-XSS, and CAPTCHA OCR without impact.
- First valid report of a root cause wins. Duplicates earn nothing.
- KYC is program-specific at payout; Alchemix says no KYC, Goldfish says KYC required. Do not assume other programs are KYC-free.
- Eligibility: 18+, not in a comprehensively sanctioned jurisdiction/OFAC SDN, not a project insider.
- Limits: up to 8 active reports and 5 new reports per 48 hours.

## Program triage for a web/JS tester
- Web/App programs are the best fit: CoinDepo ($20k) and Webacy ($1k) before smart-contract programs requiring local Solidity forks.
- Goldfish ($250k), stake.link ($250k), Alchemix ($150k), Concordium ($10k), ONE ($10k), WEMIX ($10k) need Vanguard and hidden scope.
- If a Vanguard application is needed, the user handles email/identity; never paste credentials in chat.
