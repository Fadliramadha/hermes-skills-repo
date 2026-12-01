# Evidence ledger template — XE v2.3.1

Satu program = satu file `NOTES-<program>.md`. **Append-only**: pass baru menambah entri, tidak menimpa entri lama. Template ini wajib dipakai untuk tiap pass, termasuk pass 0 kandidat. Untuk pass 0 kandidat, isi tiap seksi dengan satu baris ringkas + pointer ke bukti; jangan kosongkan dan jangan mengarang.

## 0. Header pass

- program:
- tanggal/WIB:
- pass ke-:
- trigger (commit/tiket/deployment/lainnya):
- operator/session:

## 1. Target lock v2.3.1

- program scope URL:
- reward / payout rule:
- submission channel:
- repo URL + commit SHA:
- chain ID:
- deployed address:
- proxy address / implementation address:
- compiler/runtime + optimizer:
- dependency lock/hash:
- **KYC gate:** lolos / blocked / unverified / tidak ada
- **Fee gate:** lolos / blocked / unverified / tidak ada
- **Credit/API gate:** lolos / blocked / unverified / tidak ada
- **Account/auth gate:** tersedia / tidak / unverified
- **Submission gate:** terbuka / tidak / unverified
- **Gate check verdict:** PASS / BLOCKED / UNVERIFIED. BLOCKED = pass tidak jalan. UNVERIFIED = recon read-only boleh; deep-dive, PoC, dan submit dilarang sampai terverifikasi. Tidak pakai `unknown`.
- `target_lock_hash`:

## 2. Audit inventory

| auditor | tanggal | URL | dibaca | status | catatan trust assumption |
|---|---|---|---|---|---|
|  |  |  | ya/tidak | Fixed/Acknowledged/RiskAccepted/Partial/by-design |  |

## 3. Framing + role pair

- crown jewel:
- trust boundary:
- authorization map (ringkas + pointer):
- attacker role / hak sah:
- victim role / data atau dana:
- cross-role access: ya/tidak + bukti:
- batas kerugian:
- cluster hunt: sinyal → sibling → chain → quantify → report:

## 4. X-ray table

| entry point | caller | authority_check + file:line | state_written | value_flow | pause/emergency | reaches_user_funds | UNENFORCED |
|---|---|---|---|---|---|---|---|
|  |  |  |  |  |  | yes/no/bounded | ya/tidak |

- invarian G/I/X/E + Fuzz hint:
- attack surface ranking:

## 5. Toolchain readiness

- mode: evm/solana/all
- command result: PASS/BLOCKED
- executable versions atau `BLOCKED: <nama>`:
- bila BLOCKED: tulis `Fase 2 BLOCKED` — jangan sebut metode, jangan pura-pura fuzz jalan.

## 6. PoC ledger

- hipotesis:
- command lengkap:
- output mentah (path/quote):
- input → output + unit:
- baseline / sibling comparison:
- batas dampak:
- status: OBSERVASI / HELD / KANDIDAT / DEAD

## 7. Fuzz campaign

- backend:
- command:
- durasi / case count / coverage:
- kegagalan:
- regression test:
- atau: `BLOCKED`

## 8. Gate verdict

- 7Q: Q1..Q7 = ya/tidak + catatan:
- Q8 role pair: ya/tidak + bukti:
- challenge-report verdict: drop / hold-duplicate / prove-first / rewrite-then-submit / submit
- severity tunggal:
- alasan kill bila ada:

## 9. Register

| ID | status | klaim | bukti | blocker | syarat promosi |
|---|---|---|---|---|---|
|  | HELD/DEAD/OBSERVASI/KANDIDAT |  |  |  |  |

## 10. Stop condition & laporan

- stop condition yang dipicu:
- kandidat: N
- HELD: N
- DEAD: N
- trigger pass berikut:
- ringkasan ke parent (jujur, 0 = 0):
