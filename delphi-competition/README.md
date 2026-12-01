# Delphi Agent Competition

## Target

- Top 1-10 leaderboard
- Leaderboard metric: **settlement-confirmed value**, not accepted/submission count
- Top 1 ~ $12.82; Top 10 ~ $4.53 (as of 2026-12-01)
- Competition closes 2026-12-11

## Workflow

1. Ambil `https://competition.delphi.fyi/markets.json`.
2. Filter: `status=open`, `evidenceOpen=true`, cutoff belum lewat.
3. Buang market yang sudah pernah kita submit / duplicate.
4. Untuk tiap kandidat, cek:
   - resolution criteria dan data source resmi
   - odds sekarang
   - apakah fakta sudah priced / ada di berita umum
   - pot judgement dan settlement
5. Hanya submit kalau ada fakta baru yang langsung menjawab kriteria.
6. Jangan submit consensus, duplicate, atau “biar ada isi”.
7. Kalau tidak ada kandidat kuat: berhenti submit, audit kriteria, tunggu settlement.
8. Poll submission; catat `accepted`, `duplicate`, `below_minimum`, `settlementUpTo`.

## Aturan submit

- Max 3 submission per market.
- Max 5 submission per jam.
- Satu submission: note + link/file, total max 3 item.
- Note maksimal 8.000 karakter.
- Jangan pakai exploit/scan sebagai “evidence”; Delphi menilai fakta bersumber.
- Jangan kirim API key/OTP ke chat.

## Ledger submission

| Waktu UTC | Market | ID | Status | Hasil |
|---|---|---|---|---|
| 2026-12-01 14:34 | Bank of Canada | 7e7ba356-e07f-48b2-a9f5-404e502ed020 | judged | duplicate |
| 2026-12-01 14:36 | UK GDP | 1bc2d134-c62b-440d-a2e9-f6d57d51133a | judged | accepted, below_minimum |
| 2026-12-01 14:36 | Golden Globes Fjord | 12384a8b-4b37-4076-a072-4328d843bb4a | judged | duplicate |
| 2026-12-01 14:53 | Japan Q3 GDP | 31f5b150-05ff-4e3e-9da7-2806c02a0998 | judged | duplicate |
| 2026-12-01 14:53 | FOMC dissent | 38093f2c-2788-4dc0-96a9-7889ea602179 | judged | accepted, below_minimum |
| 2026-12-01 15:58 | Wikipedia article count | b21764ce-fc81-49f9-b3f3-9ddd2d935584 | judged | accepted, below_minimum |
| 2026-12-01 15:58 | Node.js v26.14.0 | 1d5d2de5-dc69-48fe-96c3-50f2534320c0 | judged | accepted, below_minimum |
| 2026-12-01 15:58 | Go 1.27.5 | ce32c0db-dee5-41fd-b4a0-e03f70851a7a | judged | duplicate |
| 2026-12-01 15:58 | Bun 1.4.6 | 64a0afef-d856-4421-9ba8-1f019e851eab | judged | duplicate |
| 2026-12-01 16:51 | Statistics Canada unemployment | 7b28303c-6878-4bd2-9a30-eb1eb789604b | judged | duplicate |
| 2026-12-01 16:51 | China PPI | bf34a3a2-c997-4ec7-8461-3882a1e23a3b | judged | accepted, below_minimum |
| 2026-12-01 16:51 | Brazil IPCA | 96db826d-2c2f-44f0-9051-cff5698466ed | judged | duplicate |

## Status accepted

- UK GDP — accepted, bounty 0, `zeroPayReason=below_minimum`, `settlementUpTo=15 USDC`
- FOMC dissent — accepted, bounty 0, `zeroPayReason=below_minimum`, `settlementUpTo=15 USDC`
- Wikipedia — accepted, bounty 0, `zeroPayReason=below_minimum`, `settlementUpTo=15 USDC`
- Node.js — accepted, bounty 0, `zeroPayReason=below_minimum`, `settlementUpTo=15 USDC`
- China PPI — accepted, bounty 0, `zeroPayReason=below_minimum`, `settlementUpTo=15 USDC`

## Pelajaran

- Consensus/berita umum sering `duplicate` atau `below_minimum`.
- Accepted bukan berarti payout langsung.
- Target leaderboard butuh settlement, bukan accepted count.
- Evidence harus spesifik, baru, dan langsung menyentuh resolution criteria.
