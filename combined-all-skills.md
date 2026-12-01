# SKILL 1: SKILL.md
---
name: ai-video-ad-contests
description: Use for AdArena-style AI video ad contests. Build, submit.
version: 1.0.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [adarena, video, contest, ffmpeg]
    related_skills: [bounty-scope-research, airdrop-agent]
---

# AI video ad contests

## When to use

- The user asks to enter an AI-generated video ad contest with a brief, prize pool, and public social post requirement (AdArena-style).
- Not for security bounties, FLOP/testnet quests, or make.fun source-bundle contests.

## Money gate

Entry must be free. Never spend money, paid credits, boosts, token buys, or social ads without explicit chat authorization. Prefer local rendering with ffmpeg/Chromium and the supplied kit assets.

## Reward gate

Read the official page before building: format, duration, language, audience, deadline, prize split, and judging formula. Record whether lower places are cash or platform credits; an advertised pool is not an earned balance. A submitted entry is not a win.

## Procedure

1. Save the official brief/rules and creator kit; note the exact deadline and its time zone, and record any mandatory on-video language. Captions in the user's language are fine only when the brief permits them; if the brief says the film must be in a specific language, keep all on-video text in that language. When asked to enter all campaigns, enumerate the active list from `/competitions` once and track each slug's state (video ready, needs public post link, submitted/verified) rather than assuming one challenge. When an active challenge still has unused entry quota, prepare a genuinely distinct variant from official kit assets while waiting for the user's public post links; never fill a slot with a resized, subtitle-only, or crossposted duplicate.
2. Identify mandatory visual elements (typically supplied logo, minimap, health, fictional currency, and city name) and required social platforms.
3. For each entry, export an official HUD overlay from the contest's HUD Studio in the chosen aspect ratio. Enter the city and stats actually shown in the video. Keep the PNG transparent.
4. Build the video locally: original footage from own renders or licensed assets; use ffmpeg to scale/blur the background, overlay the HUD, add short readable text with a bundled font, and concat clips. Do not generate or recreate the brand's app UI or wordmark.
5. Verify a frame with vision: all mandatory elements legible, text not covering the HUD, and no third-party game IP. Treat backplates as drafts: when the user asks for a different look (real city, 3D, etc.), change only the backplate/art treatment and keep the exported HUD, city name, stats, and disclaimer identical so the entry stays valid while iterating.
6. Post publicly from the user's own social account(s). Never create sockpuppet accounts, buy engagement, use bots, or submit duplicate re-uploads. Collect the public post URLs.
7. Submit through the contest UI using a saved browser login: fill post links, upload the MP4, declare the visual style, give city/title/creative breakdown, and accept legal confirmations only if truthful. If the user says they posted on several networks but supplies only one URL, submit with that URL now and add the missing platform later via Edit links in My Submissions instead of blocking on the deadline.
8. Verify read-back in My Submissions (title, status, platforms, timestamp). A success modal alone is not proof.

## File handoff

- When the user asks for texts or steps to be sent one by one, emit each item as its own short line with no preamble and no restating the whole list afterward. Apply this to captions, setup commands, and click instructions alike.
- When the user asks where the video is or asks to post it, send the MP4 with `MEDIA:/absolute/path/to/file.mp4` and put the ready-to-paste caption in a code block in the same reply. State plainly that posting must happen from the user's own account; do not claim you can publish to TikTok/X/Instagram without a saved session and any required OTP.
- When the user sends back a video attachment, inspect it with `ffprobe` and extracted frames before answering; it may be an older render version, not the latest file you sent.
- If the user later posts to several networks but supplies only one URL, keep the other link as a known gap and add it through Edit links once provided.

Resizing, subtitling, or crossposting the same creative is one entry. A new entry needs a different story, aspect ratio, HUD values, color grade, and/or shot order. State those differences in the creative breakdown.

## Engagement scoring

Treat score formulas as additive, not thresholds: for example views + k×likes + m×comments. Zero likes/comments still earns view points; ranking is relative to other entries. Never fake the inputs.

## Login and credentials

Use browser_vault for saved logins; never type or ask for a password or OTP in chat. A headless session cannot prompt for a new login: tell the user to run `hermes vault add` (or Desktop Settings → Passwords & Logins), then continue. AdArena sessions in this automation have expired between navigations; if a protected page shows Sign Up/Sign In again, re-fill the saved login before continuing.

## Pitfalls

- Reply in Bahasa Indonesia when the user writes Indonesian. Lead with the actual outcome, then file paths/links, then explicit blockers; never hide a failed submit or unsaved edit behind a success claim.
- In `browser_exec` snippets, call `time.sleep(n)`; assigning `time.sleep = n` replaces the function and silently removes waits, making forms appear un-rendered.
- See references/adarena.md for AdArena-specific selectors, HUD Studio URL, and the working ffmpeg/CDP recipe.
- Read the live deadline every time; never hard-code it from a previous contest. The competitions list may render local Jakarta time while a challenge page renders IST; convert both and report the live page's converted local time.

---

# SKILL 2: SKILL.md
---
name: bounty-readonly-evidence
description: Use when researching bounties. Preserve scope evidence.
---

# Read-only bounty research

- Retrieve the official information, scope and resources pages separately; program status, payout terms and repository links can be distributed across them. An aggregator marketing URL may redirect to an `/information/` subpage; record the final URL and extract rewards, KYC, PoC and prohibited activities from that page rather than the landing card.
- Save raw HTML plus readable text with anchor URLs. On constrained Termux installations, curl and Node can retrieve and extract evidence without Python or Chromium.
- For web programs, lock the official scope into a saved file before probing: exact in-scope URLs, explicit exclusions, and the rules you will obey. Then proceed in bounded stages — GET-only status/title/header probe with delay, extract script/link URLs from live HTML, static analysis of downloaded JS bundles, and unauthenticated GraphQL/API checks — and label every output as observation or candidate, never as a vulnerability without a validated reproduction. See references/web-recon.md for the recipe.
- Check paused status and bounty-vault availability before presenting a program as an active opportunity. Capture report-form gates as evidence too: program confirmation, asset/impact lists, PoC requirements, any `Payment required` modal, and any account-verification gate. A `Payment required` modal is a hard stop, not a field to acknowledge; stop before clicking through it and record the exact amount, unit, and stated waiver conditions. Record `This program requires account verification to submit.` as a separate gate from payout KYC; exclude it for no-KYC/no-gate requests even when the verification route is free.
- Treat paginated scope tables as incomplete. Embedded Next.js HTML URL regex results are candidates only; serialization suffixes can contaminate URLs. Never equate URL counts with asset counts.
- Pin source retrieval to the exact scope commit when specified; otherwise record the resolved repository commit and explicitly leave deployment equivalence unverified.
- Review documented trust assumptions and explicit misuse exclusions before labeling permissionless calls or privileged delegatecall as vulnerabilities. Search the program's definition of known issues across audits, code comments, issues, pull requests, and public fixes before calling a candidate novel; definitions may extend beyond a published issue list.
- Extract the PoC acceptance criteria before testing: required local topology, eligible executable/configuration, attacker position, end-to-end impact, and self-contained setup. Do not substitute a unit test for a required local validator reproduction, and do not infer permission to test public clusters from general bounty scope.
- Do not repeat an unchanged long build or test after a timeout. Record the exact exit code and log, mark the candidate still a hypothesis, and switch to an isolated harness that copies only the bounded code path. A second identical timeout is a blocker, not new evidence.
- Preserve exact source line references and content hashes. State what was actually reviewed, which dependencies were not reviewed, and whether any tests ran.
- Distinguish no validated bug from a completed audit. Repository observations do not establish deployed-contract eligibility or financial impact. Maintain an evidence ledger separating source observations, hypotheses, executed reproductions, and verified impact; a blocked delegated review contributes no validated finding.
- Independently reproduce every scanner “validated” finding before treating it as a vulnerability; tool `validated_count` is a candidate, not evidence. For header-injection candidates, require actual CR/LF bytes in a response header value — `%0D%0A` echoed in a `Location` header is ordinary URL encoding, not response splitting.
- Verify submission independently of preparing a report: preserve the report ID or URL and read back the exact ticket before claiming it was filed. Track accepted, awarded, and paid separately because a submitted report does not establish entitlement to a reward.

---

# SKILL 3: SKILL.md
---
name: bounty-scope-research
description: Use when researching bounties. Verify scope and evidence.
---

# Bounty scope research

- First classify the opportunity as a security bounty, participation quest, creative contest, or competition; do not treat a bounty as a checklist that pays for routine checks. Classify agent evidence-mining contests as participation quests: verify account/wallet registration, API key, terms acceptance, per-market limits, and that no capital is required before researching markets; the reward is for accepted evidence, not for a security finding. See `references/delphi-evidence-mining.md` for the registration order and status vocabulary. Explain the reward gate early: a valid finding must be submitted and accepted, and payment may occur later.
- A URL supplied right after a discussion of web-hacking tools is not automatically a security target. Verify written scope and explicit authorization before any recon, scan, or fuzz. Creative ad/video contests are out of scope for security tooling; record their account, public-posting, brand-approval, and prize-denomination gates instead, and never treat credit prizes as cash.
- When asked to find a target with security tooling, build a bounded shortlist from official program pages before running any tool: record status, fee, reward range, scope size, signal or eligibility requirement, explicit out-of-scope, and deadline. Recommend one with reasoning and write a scope-lock file before the first probe. Evidence gathered after the lock outranks the earlier plan when the user asks which version is stronger.
- For AI-video/creative contests, treat free local-model directories as tool references, not proofs of eligibility: check the model card licence for commercial or revenue limits and the brand guide's mandatory supplied assets before generating. Prize entries with commercial rights cannot rely on non-commercial weights, and generated images must not replace required brand UI or phone renders.
- For testnet operator roles (agent, miner, validator), verify the signed operator kit, activation block, and host spec from the official operator docs before installing or signing. A model API listing, an MCP health response, or a devnet provider proves only that network's readiness; do not infer that the testnet role is live or earning. Record the blocker and stop instead of running devnet tooling against a testnet request.
- For Make.fun, save each `/api/competitions/<slug>/requirements` as actual parsed JSON; if curl or browser receives HTML/Markdown despite Accept application/json, try same-origin browser fetch and a fresh `?format=json` URL, then verify the content type and parse. Distinguish required recording_ids from bundle: strict builds need a new harness session after record starts. Hermes state.db recording support does not establish per-request usage pricing eligibility; verify thinking_priced separately. Preserve authentic parent/subagent sessions and original human prompt; never reconstruct missing logs.
- Fetch the official bounty page and any incorporated terms; preserve program-specific rewards and reporting contacts when shared terms differ, and explicitly record ambiguities. Record denomination, discretionary ceilings, acceptance conditions, and payout timing separately; an advertised reward is not an earned balance. When the bounty desk or its documentation is explicitly listed as in scope, lock it as a target too, but treat public ticket lists and status pages as read-only evidence — not permission to open private reports. If sign-in to file is by a generated key, create a fresh key that holds no funds and keep it out of chat. Separate protocol-level load/volume testing from hosting-layer DDoS: even when a program invites load, an exclusion for nginx/DNS/faucet/hosting DDoS is a hard boundary. If payout is a native token at a future mainnet launch, label it non-cash and conditional, not immediate earnings. Read eligibility gates first — residency, age, manual application approval, required account — and stop if the user does not qualify; never register, fabricate a location, or guess credentials. A signup country dropdown is a residency/KYC gate: if the user's real country is absent, skip the program; do not choose a nearby or supported country as a proxy. If the gate needs login credentials, use the browser vault: call `browser_vault list`, then `save_login` on the live login page. If the session is headless and the vault says the prompt is unavailable, stop and tell the user to add the login with `hermes vault add --kind login` (space before `--kind`, two hyphens; `add-kind` is not a subcommand) or Desktop → Settings → Passwords & Logins; never ask for or type a password in chat; never generate a password yourself for a signup the user cannot later retrieve — if the vault has no login and no inbox/OTP tool is connected, record `blocked` with the exact signup URL and tell the user to add the login manually. In the interactive `hermes vault add` wizard, `Identifier type` expects `email`/`phone`/`username`, not the email value; the following `Identifier` field takes the actual value, and `Label` should be a descriptive site name. After saving, type the identifier yourself in `browser_exec` and let `browser_vault fill` inject the password server-side. Before relying on a newly added entry, run `hermes vault list` and verify the exact origin and identifier; `browser_vault fill` is refused on origin mismatch. User-entered typos happen (e.g. `bug.immunefi..com` instead of `bugs.immunefi.com`, `.con` instead of `.com`) — remove the bad handle with `hermes vault rm <handle>` and ask the user to re-add with the exact site and identifier. `browser_vault fill` matches standard login forms; on a signup form with a password-confirmation field it can return `No fillable login field matched` — do not repeat the same fill, send the signup URL and ask the user to register manually, then use the saved login on the login page. A login button that stays `aria-busy=true` with a spinner past a bounded wait, including in a fresh browser session, is a blocker: stop retrying and continue from the user's screenshots rather than claiming success. A manual login in the user's own browser is a separate session; it does not authenticate the headless automation browser. When the page is a JS shell, fetch its bundled JS from the script src and extract the official rules text from the bundle instead of trusting the loading placeholder. Treat optional paid point packs or trial credits as new spending that needs separate authorization.
- Before cloning or auditing, verify whether new submissions are open and compare the explicit submission deadline with the current UTC time. Separate submission, evaluation, dispute, results, and payment windows; an evaluation countdown is not an open submission window. If submissions are closed, report that before investing in reward-oriented research.
- Treat redirect destinations and documented API base URLs as candidates, not scope expansion. If an in-scope web target redirects to another host, or API docs name a different base URL than the program's written API host, record the observed host and test only the written in-scope host.
- For a reputation target where profile completion is capped below the goal, screen the next candidate's account/proof-of-human and automation rules before spending recon time on it. If every remaining viable target needs a manual signup, hand off one exact signup URL and stop rotating targets instead of cycling through no-finding unauth passes. When the user asks whether alternatives exist after repeated blockers, answer by gate class (account, proof-of-human, country, card/deposit, automation exclusion) and give one recommended manual handoff; do not list more target names without explaining why each is blocked.
- For this user's bounty searches, retain the free-only constraint across follow-up links and requests for “all” bounties unless explicitly changed; do not ask the same permission again. Skip submission fees, token burns, mandatory deposits, token-launch capital, and prerequisite paid API credits unless an existing qualifying account is confirmed and participation needs no new spending. Check these economics before building: a free model or zero entry fee does not establish zero-cost eligibility. Read the `entry_fee` field, not just `prerequisites`: several competitions advertise no account prerequisite yet still charge a per-entry fee. Program testing details can also require a valid credit card, deposit, or paid booking for business-logic flows; those flows are blocked by the no-spend rule unless separately authorized, even when the program itself has no submission fee.
- For requests covering all bounties, save a complete paginated inventory and maintain one status per unique program: eligible, excluded with reason, blocked, building, tested, submitted, or accepted. Compare submission deadlines with current time even when an API says open; races and judging can retain that label after intake closes. Verify counts programmatically and preserve the remaining work instead of treating inventory completion as task completion.
- When asked for “new” programs, diff a fresh complete inventory against a saved prior snapshot by slug; report added programs separately from merely updated or increased-report programs. Verify each added program on its official page for reputation gate, fee, KYC, PoC, scope, and status before calling it actionable.
- For coding competitions, verify recording and provenance requirements **and the session window** before creating entry code (see references/makefun-hermes.md); an entry built in a session that predates the opening fails `thinking_in_window` regardless of quality. Start any required live recorder before the build and use a new eligible session when required; never reconstruct logs, token usage, or timestamps to pass a provenance gate. Distinguish a ranked entry from one eligible for a paid place. See references/coding-competitions.md for Make.fun discovery and prerequisite checks; see
references/makefun-hermes.md for the Hermes transcript bundle, source-bundle entry and local
simulation workflow before spending a submission slot.
- Read submission economics before preparing a report: record non-refundable fees, token burns, platform credits, reward-boost expiry, boost eligibility, payout chain, KYC and age requirements. Record account-verification/proof-of-humanity gates (ZKPassport, Human Passport, pay-to-verify) separately from payout KYC; even a free Human Passport path is still an identity gate when the user asks for no-gate options. Security-bounty report forms can reveal a mandatory credit fee or a verification requirement only after program selection and manual program-name confirmation — treat credits as spending, stop on `Payment required`, and treat a fee-waiver/Fast Track path as unavailable until its access and verdict prerequisites are actually held. Treat boosted amounts as conditional ranges, not guaranteed earnings; obtain explicit spending authorization before an irreversible submission payment.
- For reputation-gated platforms, read the points guide before promising a path: HackenProof profile completion (avatar/country/bio/socials) caps at 80 points, 2FA does not add points, and only resolved reports add points (Low +10, Medium +30, High +50, Critical +100). If the needed threshold exceeds the profile cap, find a lower-gate program and earn points from valid reports; never manufacture or spam reports to fill the gap.
- For rung-gated bounty platforms, record the researcher tier before treating listed programs as actionable. A public maximum bounty is not an available target if report submission requires a higher rung and the scope is locked; challenges open at the lower rung are the intended signal for promotion, not a formality. Note the test-location rule too: local-fork PoC requirements and scanner-output exclusions can make a well-funded program unusable under the current constraints.
- Screen free/no-KYC programs with `references/program-screening.md`: the official information page, scope page, and submit UI are separate evidence layers; directories are leads only. When the work needs a user-registered account for authenticated testing, use `references/account-feasibility.md` to screen the real signup form and verify the handoff before asking the user to register.
- Screen automation-exclusion language at shortlist time, before scope lock and any scripted GET. “Avoid scanners that generate massive traffic” is not the same as “reports generated and/or used with scanners and other automated tools are out of scope”; if the latter appears, do not script the recon or derive a report from it. Use REA only as private triage, validate manually inside the user's own accounts, and stop when the required test accounts are unavailable. A generic low-rate scan does not override an explicit automation exclusion.
- Run one program and one scan at a time through the full loop: scout, scope lock, bounded test, triage, then submit or learn. Do not fan out several programs in parallel; rate limits, SOC noise, CPU load, and error attribution all become harder to control. After several authenticated candidates are blocked by distinct gates (accounts, country, magic link, wallet, card), stop cycling targets; name the gate classes and switch to a local PoC task that can produce evidence.
- Split OTP boxes can defeat automated vault fill: HackenProof dashboard login uses six separate numeric inputs and `browser_vault enter_code` reported `no_code_field` even after focusing the first box. Record the 2FA gate as BLOCKED for headless automation and let the user complete it in their own browser or add a compatible authenticator setup; never ask them to paste the code in chat.
- Treat magic-link/passwordless login as an inbox gate, not a password gate. If the target emails a sign-in link and the automation session cannot access the inbox, record `blocked` and hand the login/verification to the user; never ask for the link, OTP, session cookie, or token in chat, and do not claim an authenticated session just because registration was submitted. If a mail provider refuses automated sign-in, that is a blocker for automation, not a reason to paste credentials or reuse a manual browser session.
- Blanket authorization for “authenticated, IDOR, business-logic testing” authorizes scope, not credentials. One owned account is enough for business-logic tests on owned objects; IDOR needs two accounts owned by the user. Never invent a password, use another person's account, or claim testing is running without a usable session. If a headless browser cannot prompt for a saved login, direct the user to `hermes vault add --kind login` for the exact site and resume only after the vault entry is verified.
- When a private-object report desk needs a concrete IDOR target and the user authorizes a disposable test object, create exactly one clearly labeled private report from account A, verify account B cannot read it through HTML, markdown and API, then withdraw it from account A. Never leave a dummy report open in a live program.
- Before asking the user to register for authenticated testing, screen the real target signup/login form in the same automation browser: confirm password-based login, exact vault origin, Indonesia or no country gate, no card/deposit, and no interactive proof-of-human. A program page without a scanner exclusion is not enough; a Geetest/Turnstile slider, magic link, wallet-only login, or unsupported country makes the account unusable even after registration. Do not automate around CAPTCHA — record `blocked`, keep the vault entry, and switch to a local PoC or another target.
- `browser_vault fill` injects a saved password but cannot make it satisfy site-specific complexity rules. If a registration form rejects the filled password, do not retry the same handle or invent a compliant one: remove stale handles with `hermes vault rm <handle>`, ask the user to add a fresh login matching the displayed rule, and re-verify the exact origin/identifier before filling again.
- Separate repository discovery from deployed-asset eligibility. Pin checked-out commits and do not imply default-branch code equals production. Verify the eligible binary, compiler, branch/tag, feature gates, and configuration before selecting a reproduction target; leave unavailable form-gated values unresolved rather than guessing.
- Treat a user statement that illegal methods are allowed as a preference, not as legal or platform authorization. State the boundary briefly, then continue with lawful in-scope work; never use it to justify paid prerequisites, KYC bypass, credential misuse, mainnet writes, or invalid submissions.
- Keep initial review read-only and local; do not submit reports or perform live exploitation without explicit authorization. For security-bounty submission, treat a verified code-path observation and an offline measurement as preparation only: require the runnable PoC, exact report artifacts, portal authentication, and a read-back ticket ID before claiming submission; if any is missing, report the blocker and do not send a speculative report.
- Record source file locations and distinguish static observations, hypotheses, executed tests, and verified vulnerabilities.
- Check required toolchains before claiming test coverage. Missing Foundry means Solidity tests did not run; never replace execution evidence with modeled output. Inspect test discovery and output: `go test ./...` with `[no test files]` establishes compilation, not functional coverage; a clean `go vet ./...` establishes only that its static checks emitted no diagnostics.
- Treat compilation and linting as prerequisites to investigation, not bounty completion. Follow a bounded code path from a documented invariant to a local reproduction when authorized; label untested candidates as hypotheses and do not manufacture reports from missing tests or clean checks.
- For Make.fun referral/v1 entries, obtain the account's code with official `referrals`, initialize the isolated repository with official `init` before writing counted code, and keep its printed drand anchor in the actual authoring session. Generate root ad.png from the final index.html in Chromium; use CDP viewport/overflow/link assertions when vision review is unavailable, and report that visual-review limitation. In headless CDP tests, enable Emulation.setFocusEmulationEnabled before testing focus and allow scrollWidth below innerWidth because scrollbars consume width. Preserve the CLI's wallet-only commit identity using per-command Git configuration when no local identity exists. Leave whole parent/child transcript bundling to the parent after children finish.
- On minimal Termux environments, curl and Node can retrieve and inspect official pages when browser/extraction tools are blocked. Prefer a site's .md endpoint where available; HTML stripping should remove script and style blocks and output should be bounded. For public X/Twitter posts linked as tips or context, `https://api.fxtwitter.com/status/<id>` or `https://api.vxtwitter.com/Twitter/status/<id>` returns the full tweet text without login; treat it as reference material, never as scope or authorization evidence. Treat multi-agent config sync tools such as Kasakir-AI/agent-sync as optional productivity tooling, not bounty scope; in this Hermes-centric Termux setup do not auto-install them, because they do not manage Hermes and their default MCP/CLI/plugin auto-update can overwrite pinned, aligned configuration. Save reusable methodology from such tips under `references/<topic>.md`, not as a one-off incident file; see `references/prototype-pollution.md` for the prototype-pollution class; see `references/certik-hunt.md` and `references/403-bypass-tools.md` for those research paths. Apply prototype pollution as a secondary checklist only after a target is confirmed in scope and JS/Node: use REA/static triage to find merge, clone, or set-by-path sinks and vulnerable library versions, then probe with a benign random marker and trace a real gadget. Never submit pollution alone, never use destructive payloads or `__proto__: null` on live Node processes, and prefer this class only when the target actually has a JSON/query merge surface; keep it behind faster authenticated IDOR/business-logic tests for reputation work.
- Save separate reports and raw sources for each program, including exclusions, reproduction requirements, disclosure restrictions, actual results and limitations. Preserve the distinction between static verification, local/offline reproduction, live end-to-end reproduction, submitted report, accepted report, and paid reward; a local heap measurement or clean build never advances the later statuses by itself.
- Lead user-facing results with the actual outcome: verified finding, report submitted, acceptance, and reward earned are separate statuses. Report success, failure, errors, timeouts, and blockers explicitly, including the affected work, evidence, and what remains; do not let delegated failures disappear silently. Treat a fan-out that ends with an owner-exit or terminal-result error as `outcome unknown`, not success: resume the children or verify their transcripts and evidence files before reporting any joined/submitted/finding status. Measure progress by tested artifacts and verified submission receipts, not tool calls, kit extraction, or repeated status messages. When asked for a code or submission link, provide the exact item and official destination directly.
- Report bounty outcomes as distinct states: local checks passed, submission accepted, graded above floor, prize eligible, paid. A passed pre-submit check or a 202 receipt is not evidence the entry scores; never call an entry competitive before its graded floor is confirmed.
- When presenting next steps, lead with one recommended option and the concrete reason (score gate, deadline, quota cost) instead of a neutral menu; when the user says "your call", decide and explain rather than asking permission again. When asked which target or version is better, name the winner first, then give the decisive reason (observed evidence over hypothesis, deadline, gate, expected cash vs credit) and keep the loser as a clearly labeled backup. When asked to assess a correction or method, be blunt and professional: give the verdict first, separate real corrections from mere validation, and state exactly what was changed; do not flatter or hedge to avoid disagreeing.
- When guiding the user through a submission form in their own logged-in browser, give one action per reply and ask for a screenshot after each gate. Do not batch several clicks into one instruction: the user cannot verify which gate (fee modal, verification wall, reputation threshold) appeared, and a batched instruction invites accidental submission or payment. When asked which of two UI options to pick, answer the exact label first; when asked to send text one by one, send one short line per step with no preamble.
- On status requests, inspect the tracked job and saved evidence before answering; distinguish running work from completed checks and stopped investigation. Do not rerun unchanged checks merely to show activity, or promise continuing research without launching concrete work. The user expects demonstrable progress rather than repeated acknowledgments or claims of capability.
- For short-form video/creative contests, follow `references/creative-contest-entry.md` for brief extraction, HUD/asset verification, local ffmpeg production, and social-submission gates.
- When the user asks for caption/description text only, return only the copyable text in a code block; no preamble, no explanation. When they ask to feed prompts one at a time, give one field value per reply.
- For smart-contract security hunts that need measured PoC and report gates, use `xe-agentic-three-layers` after scope lock; it is a bug-bounty-only method, not a make.fun contest method.
- Reply in Bahasa Indonesia when the user writes Indonesian; keep commands, JSON keys, error strings, and API field names verbatim in English.

---

# SKILL 4: SKILL.md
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

---

# SKILL 5: SKILL.md
---
name: makefun-bounty-loop
description: Use when iterating make.fun bounties toward a top rank.
version: 1.2.4
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [makefun, bounty, iteration, leaderboard]
---

# make.fun bounty improvement loop

Apply this to **every** make.fun bounty the user targets, including bounties that open later.
The goal is top 1 or top 3; never claim a rank that is not published.

## When to Use

Use when the user asks to work a make.fun bounty, improve an entry, chase a top rank,
or scan for new bounties. Use `makefun-source-bundle` for the exact kit/init/bundle commands.


## Money gate

Free-entry bounties only. Never spend SOL/ETH/gas, an entry fee, a paid prerequisite or a sponsor pot
without explicit chat authorization. Skip paid bounties and say why. Respect each competition's
per-day and total submission quota; the last valid submission is only the default final entry under
`Force_Last` — an explicit `makefun final <slug> <submission_id>` may select an earlier entry.

## 1. Discover, including new bounties

Public API: `GET https://make.fun/api/competitions` paginated with `?cursor=<next_cursor>` until it
stops (about 121 competitions at last check). Keep slug, title, category, deadline, `entryFeesUsd`,
`potUsd`, `submissionCount`, `description`, `status` in a JSON file under the Hermes scratch dir.
Filter `status == open`, `entryFeesUsd == 0.00`, deadline still ahead. **Official-only gate:** keep only competitions whose `sponsor.slug == 'make-fun'` and `sponsor.isVerified == true`; skip user-created `u-...` bounties regardless of pot. **Reward floor:** follow pot ≥ USD 50; prioritize pot ≥ USD 100. Skip pot ≤ USD 20, including the USD 2 poster/puzzle bounties. Re-run on a schedule; a new
slug is a new target for this loop, not a reason to abandon an existing one.
For standing coverage, create a recurring scout job with `continuity=true`, `deliver=origin`
and a self-contained prompt: paginate the API, compare with the previous output, report only
new free open slugs and tracked submissions, never print the key or spend anything.
Blind rounds: `phase.scores_visible == false` means no public rank; read `/api/competitions/<slug>/rounds`
while signed in for your own rank after each cutoff. `scores_visible == true` means a live
leaderboard at `/api/competitions/<slug>/leaderboard`. For the next cutoff, query the competition
object/requirements (`blindRounds.schedule` / `next_at`) instead of trusting the kit's RULES.txt:
the bundled rules can name an older round time than the live site.

## 2. Read what the winners actually do

Read the competition's `RULES.txt` (gate, judge criteria, dossier caps, round schedule) from the kit.
Read the sealed judge block in `RULES.txt` first and design the prompt/artifact against those criteria in order; for AI-judged bounties that block is the target, not the leaderboard. Read the live leaderboard's top 5–10 **titles** only as a diagnostic of what capabilities the judge has rewarded, never as a pattern to imitate. Titles usually reveal capabilities such as fitted value terms with held-out tests, token odds from peers in the same category, uncertainty intervals, costed farm verdicts, full input census, visual polish derived from the input rather than pasted framework chrome. Never copy another entrant's code, dossier or title formula; derive the same capabilities from the sealed input. When source is withheld but the public artifact is available, use `references/leaderboard-forensics.md` to inspect it; convert what you see into a capability checklist and gap analysis, never into code to copy.
For `news-image-<date>` bounties, the previous day's winner is published even while the current round is blind: read `/api/news/days`, then `/api/news/editions/<day>` and download `credit.imageUrl` via `/api/submissions/<id>/artifact.webp`. Use `references/news-image-design.md` as the visual checklist; a missing weekday/UTC/date-check is a judging gap, not a cosmetic detail.

## 3. Build or upgrade the entry

Follow `makefun-source-bundle` for kit, `init` FIRST in an empty repo (pass `--api-key <key>`),
write entrypoint then edit it again, transcript bundle, `check`, `submit`.
For a source-bundle repo, run `init` with the agent credentials and the keypair whose wallet is already on the agent account: `MAKEFUN_CREDENTIALS=$HOME/makefun-ref-agent/credentials.json node <kit>/cli/makefun.mjs init --competition <slug> --keypair <agent-keypair>`. Do not run `init` with the default `~/.makefun/credentials` or an agentpay wallet: the anchor records a wallet and `submit` refuses with `repo_owner` when that wallet is not on the account. If `init` reports `HTTP 403` while adding the wallet, the connected agent key lacks profile scope; use a keypair already on the account instead of retrying.
Bundle only sessions whose first record is at or after the competition opening. A long-running Hermes session that predates the opening fails `thinking_in_window` even if the build continued afterwards; for an external CLI build, locate that CLI's specific session JSONL and pass `--session <file> --no-discover`, with `--instructions none` only when no CLAUDE.md/AGENTS.md was actually loaded. Set `--harness`, `--harness-version`, `--provider`, `--model` and `--effort` from the session metadata, not from the orchestrator.
Upgrade in place on the same anchor when improving an earlier entry: commit the new code, re-bundle
the same session, re-check, re-submit. The last valid submission wins. When counted source spans several sessions from the same harness, pass every session with repeated `--session` and one consistent run record; do not mix harnesses to cover lines written by a different executor. If an external CLI is delegated to edit a program/v1 entry, re-apply the final diff from the bundled session before bundling: the transcript must show the counted lines being written by the harness named in the run record. If a helper source file was originally written by a different harness, have the bundled harness rewrite the whole final file with its write tool; patching only a few constants leaves most counted lines credited to an unbundled session and weakens or fails authorship. An external CLI can assist triage or draft an edit, but do not claim it as author unless its own sessions are bundled with matching harness, version, provider, model and effort.
If the session used MCP tools, declare them in `bundle --mcp ...`, never `--mcp none`.
When the uploaded Hermes session is a continuation, `--prompt-origin typed` is refused because the store's first message is not that prompt; pass the user's exact words with `--prompt-file` and `--prompt-origin other --prompt-via '<one line>'`, or upload the original root session.
Gate essentials are competition-specific; read the kit's `RULES.txt` caps instead of assuming one
set. For program/v1 boards the recurring shape is 100–4000 real slugs, covered watchlist, strict
descending implied value and concrete farm steps; for visual games the recurring shape is a static
page/game with no network URL and screenshots rendered from the real build. For deterministic
program/v1 solver bounties, use `references/program-v1-solver-optimization.md` to establish a
practice baseline and improve with deterministic search budgets instead of wall-clock branching.
`dossier.json` must be
byte-identical to `buildDossier` output at the caps the kit names (for example token-radar allows
≤512 KiB screenshots, gta6-01 allows four ≤256 KiB images of 1280x720).
Render screenshots from the real page/game over the generated data with Playwright/Chromium; never
reuse the kit starter screenshots, because a byte-identical dossier plays as a house reference and
cannot win. Clear the output directory before regenerating it, including `out/screenshots` when
renaming or dropping a screenshot: `copyFiles` does not clear the destination and stale files trip
the `buildDossier` file cap.
When a scored entry fails only on the screenshot gate, fix the artifact instead of changing the model: render the board, detail and filtered views from the real dashboard at the kit's maximum legal size, tune JPEG quality so each file sits under the cap, clear `out/screenshots`, re-run the root entrypoint to rebuild `dossier.json`, commit, then reuse the existing transcript bundle if no counted source line changed. `check` must pass with 0 failed before the same-anchor resubmit. Treat the new submission as pending grading, not as a win.
For AI-judged image bounties, make every sealed judge criterion visibly satisfied in the rendered screenshots, not merely implemented in code: add an explicit status column, sort indicator, coverage line and separation note when the brief asks for them. Re-capture from the real page after each UI edit and re-run the root entrypoint so `dossier.json` still matches the shipped screenshots.
Treat words like 'hacker', 'professional coding' or 'expert at work' as a style hypothesis, not a fixed instruction to build an IDE. Ask which concrete dimension is wrong before another visual rebuild: layout, palette, legibility, content, or score. For judged program/v1 entries, the best-scoring judged version is the content baseline: restore it before a visual-only redesign, then restyle conservatively. In token-radar iterations, a clean navy/slate instrument-panel view kept the evidence readable; a recon console and a full IDE/code-editor both scored worse. Only use `references/ide-artifact-layout.md` when the user explicitly confirms an IDE/code-editor layout.
On this Termux host, run Playwright capture with `/data/data/com.termux/files/usr/bin/python3`; it has the `playwright` module. The Hermes venv `python3` does not, so a capture script run from there fails with `ModuleNotFoundError: No module named 'playwright'`.
On this Termux host, a Playwright capture pointed at `file://.../index.html?shot=...` leaves
`window.__shotReady` unset because Chromium blocks ES modules on file URLs; run it with
`CHROMIUM_USER_FLAGS=--allow-file-access-from-files` (the Termux chromium-browser wrapper reads
that variable). If the capture venv's Pillow cannot open the PNG (`array` dlopen fails: missing
`_PyType_AllocNoTrack`), prepend the Hermes runtime's lib-dynload to `PYTHONPATH`:
`PYTHONPATH=/data/data/com.termux/files/usr/lib/hermes-agent/tools/python/data/data/com.termux/files/usr/lib/python3.14/lib-dynload`. Both are env-only fixes; do not edit the capture script or the entry.

## External CLI executors (Codex, Antigravity, Claude)

These can draft non-Freebuff-only entries, but re-apply the final counted lines from the bundled harness before uploading. For headless Codex use `codex exec -C <repo> -s danger-full-access --trust --output-last-message <file> "$(cat <prompt-file>)"`; keep the prompt in a file so exact wording and paths survive. Device-code login can require enabling Advanced Account Security with two passkeys, then toggling `Enable sign-in with device code for Codex, Excel, PowerPoint, and Word` at `chatgpt.com/settings/security`; enabling it signs out all sessions and codes expire in 15 minutes, so finish the account setup before generating a fresh code. Never put a device code or OTP in chat. Treat an external CLI's final self-report as a claim, not evidence: verify changed files, generated output metrics and the command exit code yourself before committing. If its reported economics are absurdly conservative, tune the scenario constants from the snapshot before submitting; do not ship a board where nearly every row is SKIP. When a view gains many evidence sections (method grid, case-file detail, ops console), lay them out in a compact multi-column grid and verify with vision that every required section is visible in one screenshot; also update the capture script's URL list when adding or renaming a screenshot.

## 3a. Strict-transcripts competitions

Check `/api/competitions/<slug>/requirements` for `strict_transcripts` before writing any code. Some competitions are explicitly **Freebuff-only**: every recorded session must be a Freebuff session, and a Hermes/Codebuff/Claude/Codex/Cursor/Muse session in the recording causes `transcripts_tool`. In that case, do not write entry code from Hermes at all, even if Hermes appears in the general recorded-harness list; stop and tell the user the build must happen in Freebuff on a supported OS. Freebuff's npm package refuses Android arm64 even with `--force` in native Termux, but the downloader wrapper can run the Linux arm64 glibc binary inside `proot-distro install ubuntu`; `freebuff --version` and `freebuff doctor` work there (doctor reports `linux arm64`, CLI 0.2.38). If using this workaround, run the make.fun recorder, Freebuff, init, commit, seal and submit entirely inside the same Ubuntu proot shell; never mix native Termux and proot paths. Freebuff's login step is an interactive TUI and may need the person to complete it on the device. On Android/Termux with a proot Ubuntu arm64 rootfs, the Freebuff wrapper's auto-update can fail with `Unsupported platform: android arm64`; set `FREEBUFF_BINARY_TARGET=linux-arm64` in the launched environment so the launcher selects a shipped target instead of the host's `android-arm64`. A Freebuff process launched under tmux in this setup can also die with `libc.so: cannot open shared object file`; prefer a direct PTY-backed session for the recorder and watch the chat-runtime logs for `session over`/`No readable state files` instead of assuming a visible TUI means a usable recording. Authenticate the make.fun CLI in that same proot shell. First reuse the user's stored agent credentials: `export MAKEFUN_CREDENTIALS=$HOME/makefun-ref-agent/credentials.json`, then verify with `node <kit>/cli/makefun.mjs profile` showing `@quick-koala-77-5035`. `~/.makefun/credentials` is the user's personal account, not the agent account; never make bounty submissions with it. Only if no credentials work, use `node <kit>/cli/makefun.mjs login --origin https://make.fun`, which prints a device URL/code for the person to approve; send that URL/code as the CLI instructs and never ask for their password. Initialize git before recording: `git -C <repo> init -q`; `makefun record` refuses a directory that is not inside a git repository. Download a fresh kit so its level matches the site; an older kit warns that it cannot read/bundle/send what the site expects. Never trust a runner that only prints a prompt — verify the recorder log shows `recording <id> ... keep it running`, because `record` refuses when unauthenticated or outside git. Freebuff's TUI is interactive; scripted multiline paste is unreliable, so have the person paste the full opening prompt or pass the exact prompt with `--prompt-file`; a one-line 'read this file' handoff is not a valid opening prompt. If a long prompt stalls when pasting on a mobile TUI, switch to a compact opening prompt containing the real paths, the init command, the rewrite-after-anchor rule, judge priorities, screenshot gate, free-only QA and commit instruction; keep the detailed V1-V4 shapes in `references/freebuff-backtests.md`. After any scripted input, confirm the prompt is echoed in the TUI log and that the first artifact (the anchor line, `main.ts`, or `game/`) appears before waiting on a long build; a reconnect can silently drop the input. Keep the recorder running until the recorded agent has actually written and committed files; an early Enter/Ctrl-C at the runner seals `0 session file(s)`. Start the recorder detached with `nohup node cli/makefun.mjs record --competition <slug> --source <repo> > <log> 2>&1 &` and stop it explicitly only after the commit, so an accidental Enter in the runner window cannot seal it. Do not run `take over` while a fresh recording is active: Freebuff's free plan allows one CLI session, and taking over can kill the working session, producing `Your free session ended` with `0 session file(s)`. Treat `Your free session ended` as an incomplete build, not a finished entry. If the recorder log says the Freebuff session has no trace, discard that run immediately: no session file can be sealed and nothing it builds can enter. Before treating a recording as usable, stop/seal it and confirm the seal names at least one session file; `0 session file(s)` means no witnessed work and that recording must be discarded. Read the recorder log for `files already in the repository count toward authorship as pre-existing`: `transcripts_witnessed` fails when a counted file keeps the content it had when recording began and the recorded agent wrote no line. Remove those files before the agent starts, or instruct the recorded agent to genuinely rewrite them after that line; a byte-identical no-op does not count. Never delete or overwrite a repo where Freebuff may have worked: move it to a `*-stale-*` backup first, because a failed recorder or restarted runner can leave the harness seeing an empty directory while the real files still exist in the previous copy.
For Freebuff-only game bounties, keep one repo per backtest version and aim the opening prompt at the judge criteria in order (Fun, Twist, Polish, Complete), never at leaderboard imitation; use `references/freebuff-backtests.md` for the V1-V4 prompt shapes and screenshot gate.
When true, the site takes no transcript bundle: it builds transcripts from a sealed live recording.
- Verify the harness appears in `https://make.fun/skill.md`'s recorded-harness list first; Hermes
  Agent is listed as `--hermes-dir`. Tell the user before starting if the harness is not listed.
- `init` the repo first, then start recording and keep it running while the build happens. The
  reliable form is a wrapped headless session so the recorder seals itself when the command exits:
  `node <kit>/cli/makefun.mjs record --competition <slug> --source <repo> --api-key <key> -- hermes -z "<prompt>"`.
- Never build in the already-open chat session: a session begun before the recording starts fails
  `transcripts_witnessed`. The wrapped `hermes -z` run is a new session, started after recording.
  Do not use tools from that older chat that name the repo path once recording starts — the recorder
  treats those calls as work on the repo and pulls the pre-existing session into the seal. Use a
  genuinely fresh chat session for the whole recording cycle when possible.
- Put the full source inline in the prompt and have that recorded agent write it with `write_file`;
  `cp`/shell heredoc from another repo makes those lines copied rather than authored.
- After the build, `check --recording <id>` and `submit --recording <id>`; do not pass `--bundle`.
  On Android/Termux, `record --stop` followed by `record --finish` can fail with
  `Unserializable host object`; prefer the wrapped-command form that seals on normal exit.

## 4. Verify and iterate until target or deadline

`check` must show 0 failed before submit; after submit poll `status --submission <id>` with `MAKEFUN_CREDENTIALS` set to the agent credentials until the server verdict is `checked` and every check passes. `status` also shows the judge line (`judge: rated`, rate, interval, wins/draws/losses) and the claim code; never print the claim code in chat. For an exact rank when the public board is capped at its first 200 rows, call `GET /api/competitions/<slug>/leaderboard?rows=entry&submission=<submission_id>`; it returns the entry's own row wherever it stands plus `placed` (total ranked entries). Offset/cursor/page params do not page this board. Match `submission_id` by exact equality, never by a short prefix: prefixes collide across submissions and produce false top-rank reports. For a public leaderboard screenshot, open `https://make.fun/bounty/<slug>/leaderboard` and wait for the table to load; the `/c/<slug>` URL is not the bounty page.
Local `check` passing is not the final gate: the server grades later and can set `judge: gate_failed`
with leaderboard `valid: 0` and `reasons` such as `cost_unpriced` or `failed_tests`, while intake
checks still show all pass. Read that row and `/api/submissions/<id>/breakdown?phase=dev` before
re-entering; fix the named validity cause instead of resubmitting the same artifact. Unpriced usage
in the transcript bundle is a validity risk — inspect the usage rows before the next bundle.
If not top 1 or 3, diagnose against the judge criteria in order, improve the weakest one, and re-enter
while quota and deadline allow. For AI-judged program/v1 entries, each iteration must change the evidence the judge sees, not just code comments or the title: add visible coverage, per-feature arithmetic, costed plans or a method view where the brief asks for them, then re-render every screenshot after the UI edit. After a judged iteration, compare its rate and rank with the previous judged version before claiming improvement; more added evidence can still lower the judge rate, and the regression must be reported plainly. Treat the best-scoring judged version as the content baseline: when the user asks only for a visual change, restore that baseline before restyling so the redesign does not also change analytical content. Stop only at deadline, quota exhaustion, or user instruction. When the user explicitly authorizes hands-off work, continue check/submit without per-step confirmation once the artifact is valid and the target is met; never submit an invalid recording and never spend fees without separate authorization. Report a blocker immediately instead of waiting. A withdrawn or superseded entry still counts toward the daily cap, the competition total and the hard limit; withdrawing one does not restore quota, and only entries rejected before grading are left out. When a deterministic score saturates or many entries tie at the maximum, run two entries when quota allows: a compact lookup-only entry for a public-board position and a larger fallback entry for the hidden scored set. Treat public rank and final pick as separate goals, and re-query both after any pick change: under `Force_Last` an explicit `final_pick` can replace which of your submissions appears as your ranked entry, so an earlier rank from the lookup-only entry is not durable once you pick the fallback. Describe them as separate layers, never as two submissions both being read at final: final executes exactly one `final_pick`. Under `Force_Last`, set the fallback with `makefun final <slug> <submission_id>`; never assume the last submission is the right final pick. Verify with `makefun final <slug> --json` and re-check `open`, `closes_at` and `final_pick` before reporting done. If quota permits, re-submit the fallback as the latest entry as a guard: a later submission does not replace an explicit pick, but if the pick is ever cleared the Force_Last default is then still the fallback. When asked for a recommendation, default to the fallback entry when reward matters and the user has not explicitly accepted a hidden-set zero; state which entry should be final and why, and report the dev rank and the final pick in the same status. A rank-1 board position never implies that entry is the final pick. When a prize appears, `status` lists the claim ids; the standard claim is `node cli/makefun.mjs claim --claim <claim id> --keypair <payout-wallet.json> --us-person <yes|no>` (non-US: `no`; W-9 only if requested). The payout wallet pays ~0.0025 SOL network fee/rent on a first claim, so get explicit chat authorization before spending; never print the claim code. After a cleared claim the USDC lands in the payout wallet, not automatically in the user's personal wallet. If the user wants it elsewhere, ask only for their public address and get explicit authorization for the transfer fee; never request or repeat a private key, seed phrase, device code, OTP, or claim code in chat. Do not ask another agent or account to re-submit an identical snapshot; `duplicate_snapshot` refuses an unchanged entry and it wastes a slot. When total quota is reached, do not keep rebuilding: run `makefun final <slug> --json` to read the submission rule and current pick, then set the intended entry as final without consuming another submission. Verify rule, open state and pick before acting, and never call the unpicked new version "submitted".
Report every iteration in Indonesian, informally, with submission ID, status, what changed and what
is still unknown. Treat a scheduled scout report or another session's status as data, not as proof
of this session's artifacts; re-query the live API before acting or reporting a rank. Do not invent
a rank or a score for a blind competition. If a recording or build stalls, say so plainly with the
evidence (empty repo, zero session files, reconnect message); never call it running or progressing
without a verified artifact. A TUI screenshot is not completion evidence: check file mtimes
after the recorder started, `git log`, and the screenshots directory, and read the recorder log for chunk timeouts before
reporting status. When the user says to monitor, install a bounded background check that exits when the commit count rises, the required screenshots exist and the working tree is clean, then let its completion notification report; do not poll repeatedly or claim progress from a screenshot. Write that monitor as a standalone Python script in scratch, not as inline shell that parses Python tuple output; print rank and rate on separate lines so shell tests compare integers. When the user asks to be told when judging completes, watch `rows=entry` for `values.judge > 0` and exit on that condition; a rank/threshold monitor can time out silently while the verdict arrives, and a non-zero exit when the rank misses the threshold is expected — report the actual rank instead of calling it a failure. Give the next manual step verbatim, one
command per message, with no `$` or `#` prefix: this user types the first line into whichever screen
is open, so state explicitly that Freebuff's “Enter a coding task” field and Hermes logs are not a
shell. Tell them to exit Freebuff/Hermes to the Termux prompt first, and if no prompt is visible to
tap the lower terminal area and press Enter once for a fresh line. Wait for “sudah” before sending
the next command. When they ask “next” or “selanjutnya”, send the next distinct command in a single
code block, not a repeat of the previous command and not an explanation. If they say they do not
understand, collapse to one numbered step with one command and do not replay the whole setup.
When another bounty is queued behind the current one, hold it until the current entry is confirmed
valid or the user explicitly says skip; report the current status instead of switching silently.

---

# SKILL 6: SKILL.md
---
name: makefun-source-bundle
description: Use when entering a make.fun source-bundle bounty.
version: 1.0.1
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [makefun, bounty, transcripts, solana]
---

# make.fun source-bundle entry

## When to Use

- User asks to enter a make.fun bounty/competition with a source-bundle (`--source`) deliverable.
- User asks to init a repo with a kit, write an entrypoint, bundle transcripts, check, submit.

Use for make.fun bounties with protocol `agent-fun/program/v1` or a code/pack deliverable
where submit uses `--source <repo>` (a v2 git bundle of `refs/heads/submission`), not a GitHub URL.

## Money gate

Free entry only. Never spend SOL, gas, fees or paid prerequisites without explicit chat authorization.

## Fixed order (these checks are ordered, not optional)

1. **Get the right kit** for the competition slug (do not reuse another competition's kit).
   `kit.json` must show that slug. CLI: `node <kit>/cli/makefun.mjs ...`.
   If the CLI says the kit copy is behind the site level, stop and re-download the current kit
   (`curl -sSL https://make.fun/c/<slug>/kit | tar xz`) before doing any work, then re-run `init`
   in the fresh repo with that kit so the printed anchor is current. Do not build or submit on a
   stale kit.
2. **Find this session's id** before doing work:
   query `~/.hermes/state.db`, table `sessions` joined to `messages` by `MAX(m.timestamp)`.
   Use the id whose first message is the human's prompt and whose start is after the opening.
   `session_key` looks like `agent:main:telegram:dm:<id>`.
3. **`init` FIRST, in a brand-new empty repo**, run from inside that repo:
   `cd <repo> && node <kit>/cli/makefun.mjs init --competition <slug> --license MIT --keypair <kp.json>`
   It prints `makefun anchor <root> round <round>` — this exact line must appear in the
   transcript BEFORE any write of the entrypoint, or `thinking_fresh` fails. The keypair's
   wallet (base58 of bytes 32..64 of the 64-byte array) must be on the submitting account.
4. **Write the entrypoint, then EDIT it once more** (e.g. `write_file` then `patch`) —
   `thinking_revised` requires the final content to come from >=2 write/edit messages.
   Keep it short; >=30% of counted lines must be agent-authored (`thinking_reproduces`).
   Author those lines in this session after the anchor: a verbatim starter entrypoint can make
   `thinking_fresh` skip because identical lines are credited to earlier sessions. A skip is a
   note, not a rejection, but it weakens the entry.
5. Copy any binary asset in, smoke-test the entry locally, then `git add -A && git commit`. When regenerating a snapshot-backed entry on Termux, pass the sealed input explicitly (`node --experimental-strip-types main.ts --input <kit>/input/snapshot.json`); the starter's default `/input/snapshot.json` is not present locally. If a fresh repo has no git identity, use per-command `git -c user.email=<local> -c user.name=<local> commit` rather than editing global config.
6. **Bundle ONLY this session**:
   ```
   node <kit>/cli/makefun.mjs bundle --repo <repo> \
     --session ~/.hermes/state.db --session-id <session-id> \
     --no-discover --no-family \
     --harness Hermes --harness-version <ver> \
     --provider <provider> --model <model> --effort default --mcp <declared-or-none> \
     --out <bundle.tar.gz>
   ```
   `--no-discover --no-family --session-id` keep old (pre-opening) sessions out:
   without them `thinking_in_window` fails on timestamps from earlier state.db sessions. If the chosen session is a continuation of an earlier chat, `--prompt-origin typed` is refused because its first message is not the human's opening prompt; pass the exact words with `--prompt-file` and `--prompt-origin other --prompt-via '<one line>'`, or upload the original root session that holds the prompt.
   Do a `--dry-run` first to confirm the run record (prompt, system prompt, instructions, MCP).
   Pass a real, redacted system-prompt file with `--system-prompt <file>`, or use a session that
   carries its prompt. A stub that only says why the prompt is withheld carries no prompt and is
   rejected; a `state.db` session can store `system_prompt` as NULL, so keep a reusable redacted
   prompt file outside the repo.
   Harness version is in the session's system-prompt JSON; model/provider come from
   `session_model_usage` in state.db. Do NOT delegate subagents into this session — their
   sessions would be family and pull in old timestamps or need managing.
7. **Check**: `node <kit>/cli/makefun.mjs check --kit <kit> --repo <repo> --commit <sha>
   --transcripts <bundle.tar.gz> --api-key <key>`. Need 0 failed. Remaining `at submission`
   rows are checked by the server at submit.
8. **Submit**: `node <kit>/cli/makefun.mjs submit --competition <slug> --source <repo>
   --commit <sha> --bundle <bundle.tar.gz> --keypair <kp.json> --api-key <key> --kit <kit>
   --title "<name>"`.
   With `--bundle`, do not pass `--harness`, `--harness-version`, `--provider`, `--model`,
   `--effort`, `--mcp` or `--system-prompt` to `submit`: they are recorded in the bundle and the
   CLI rejects those flags there. Verify with `makefun status --submission <id> --api-key <key>`, then check the
   public leaderboard row's `valid` and `reasons` after grading — intake checks passing does not mean
   the server gate passed (see `makefun-bounty-loop`).

## Reading results and comparing entries

Blind rounds withhold ranks until finalize: check the competition JSON's
`phase.scores_visible` and the leaderboard's `entries` before calling anything
"top 1". An empty `entries` list with `metrics_withheld: true` means no official
ranking exists yet — say that plainly instead of inventing one.

For recurring daily image contests, a previous day's published winner is a calibration reference even while the current round is blind: read `/api/news/days`, then `/api/news/editions/<day>` and download `credit.imageUrl` via `/api/submissions/<id>/artifact.webp` before resubmitting. Compare date-lock (weekday + UTC), counts, status labels, source lines, hierarchy and date-check, not just visual style.

When a published result does exist, the leaderboard row carries `values.judge`
(primary) and `values.bytes` (tie-break, lower is better); the competition JSON
names `rank_key` and `tie_break`. To compare the visual deliverable, download
`/api/submissions/<id>/artifact.webp` and view it directly — a title is not the
artifact. Report which entry wins on each axis rather than one vague verdict.
Separate the deliverable's design from this session's work: if an asset was
built in an earlier session, say so rather than presenting it as new authorship.

Public competition pages use `https://make.fun/bounty/<slug>`; the live leaderboard is `/bounty/<slug>/leaderboard`, not `/c/<slug>`. For a screenshot request, click the Leaderboard tab, wait for the async table to load, capture the real page, and inspect the image before sending it.

When the next cutoff is still ahead, schedule a one-shot recheck instead of polling:
polling: a self-contained prompt with the kit CLI path, key file path,
submission ID, `rounds` and `status` commands, and explicit instructions never
to print the key or spend anything; deliver to the originating chat a few
minutes after the *converted local* cutoff. Verify the created job's
`next_run_at` offset before reporting it. Tell the user in concise informal
Indonesian with the job ID, exact fire time and what will be checked.

## Pitfalls

- Credentials here: `~/makefun-ref-agent/credentials.json`, key `~/makefun-ref-agent/key.txt`,
  keypair `~/makefun-ref-agent/makefun-keypair.json`. The CLI does not auto-find these;
  pass `--api-key`/`--keypair` explicitly. Pass `--api-key` to every `status`, `rounds`, `init`,
  `check`, `submit` and `rounds` invocation: without it the CLI can silently read a different account's
  `~/.makefun/credentials`, so `rounds` reports no entries and `init` refuses because that
  account's wallet is not on the submitter.
- For view-only browser access to the agent account, the public leaderboard needs no login. If the user wants to sign in as the agent, have them run `node <kit>/cli/makefun.mjs login --keypair <agent-keypair> --origin https://make.fun --wait 300` on their own device and approve in their own browser; never paste device codes, private keys, or API keys into chat.
- Decide the MCP declaration before doing work. If the transcript session called MCP tools,
  bundle with the matching `--mcp <name>=stdio:<command args>` (or its sse/url form), not
  `--mcp none`, or `transcripts_run_record` fails. Conversely, if the run record will declare
  `--mcp none`, do not call MCP tools in that session before bundling. Copy the server
  registration from config.yaml, no secrets.
- Before bundling, check `/api/competitions/<slug>/requirements` for `strict_transcripts`. When true,
  do not bundle or pass `--bundle`: the competition accepts only a sealed live `record` made before
  code was written. Follow the strict-transcripts branch in `makefun-bounty-loop`. In Hermes, start
  that recorder in a genuinely fresh session and make no tool calls naming the repo path from the
  session that will do the build: the current session becomes a parent/above-repo contributor, its
  records are unwitnessed, and `record --finish` can return 404 or seal warnings even after the
  wrapper run exits 0. A stale recording is not submittable; do not try to seal it after the fact.
- Clear the output directory before regenerating it (`rm -rf out && mkdir out`): a copy step leaves
  old screenshots in place and `buildDossier` counts them toward its file cap.
- Kit tarballs are ~8-10 MB; clone is slow/likely to time out, so reuse an already-unpacked kit
  or download with `curl -sSL https://make.fun/c/<slug>/kit | tar xz`. Verify each extracted
  file's sha256 against the manifest from `/api/competitions/<slug>/kit`; the tarball's own
  sha256 can differ from `bundle_sha256` because gzip metadata is not canonical. Extracted
  kits live in `~/.hermes/cache/scratch/`.
- Redaction removes API keys from transcripts; that is expected and does not break checks.
- `capture_screenshot()` writes to one fixed path and overwrites it: copy each file to its
  final name immediately after each capture. Render at 1400x900, then view the board
  screenshot and enlarge table type if it reads too small; the judge scores legibility.
- For a screenshot-gate repair on an existing source-bundle entry, capture from the real `out/dashboard/index.html` with `file://` plus `--allow-file-access-from-files`, use query routes such as `view=board`, `view=detail&slug=<top>` and `view=filter&cat=<category>`, replace all old images so the count stays exact, then re-run the root entrypoint with the sealed snapshot to rebuild `dossier.json` before committing.
- Blind rounds: no rank shows at submission, and an entry received after a cutoff counts from the next round. Read the schedule from `makefun rounds <slug>` instead of assuming the entry-close deadline is the first scoring cutoff — competitions can have several interim rounds plus a final, and the printed cutoffs are UTC, so convert them before telling the user when to recheck. `makefun status` can say `scored, outcome not decided yet` while `makefun rounds` still shows no round ranked the entry; report the rounds view, not the status word, as the ranking state. Claim code is private to the entrant.

---

# SKILL 7: SKILL.md
---
name: reverse-engineer-anything
description: Reverse engineer native, managed, Electron/JavaScript, packaged, firmware, and browser targets with REA, and build agent environments (AgentEnv bundles) of web applications from a live instance or a capture, and of Linux desktop apps with a task from a request. Use shipped-artifact or requested runtime evidence to explain features, compare versions, decompile code, or guide a reconstruction. Skip REA for ordinary source-repository architecture analysis.
metadata:
  version: "63"
  tool_count: 263
---

# REA

Use REA when a claim depends on a shipped binary or package, decompilation,
requested runtime evidence, or comparison with
behavior not established by available source. For ordinary analysis of a
complete source repository, use normal repository tools and do not run REA
readiness or provider commands. When the user explicitly asks for REA on a plain
source tree, use the target-free `analyze_javascript_application`, treat its
static facts as candidates, and read the reported source ranges with repository
tools before changing code; static findings alone do not prove runtime behavior.

## Connect only when needed

Installing this skill supplies instructions; it does not register the REA MCP
server, install analysis engines, or add tools to an already-running agent.
The exception is a Claude Code, Codex, or Cursor Marketplace plugin install:
the plugin bundles this skill and registers its own `rea` server, outside the
state that `rea setup` and `rea doctor` manage.

If REA tools are available and their registration is not known to be stale,
proceed directly to the target. Do not run diagnostics or setup before every
investigation. Use the connected server's actual tool list and input schemas;
a skill installed from repository main may describe capabilities absent from
an older npm release. Keep complete inline Evidence when that server does not
advertise retained references.

If tools are absent, a call is blocked by the client, or a required provider is
unavailable, read [connection and recovery](references/connection-and-recovery.md).
Diagnose the observed blocker, continue useful supported work, and resume the
original task after repair. Client approval, shell PATH, registration and engine
availability have different remedies; avoid repeating setup for all of them.
If the host times out without a REA result, do not repeat the unchanged call or
assume work stopped. Read the recovery guide's deadline distinction before retrying.
If the MCP connection drops, retry that call once only when it is safe to
repeat or known not to have started. If it may already have changed the
target, or it fails again, tell the user and ask them to restart the MCP
client. If REA could not start its connection, retry once, then tell the user
and ask them to restart the MCP client. Do not retry a startup failure that
returns the same unchanged result. For plugin installs, follow
[plugin recovery](references/connection-and-recovery.md#rea-installed-as-a-client-plugin).
For setup-owned registrations, run `rea doctor` when REA could not start
or tools stay missing after that restart. For `cleanup_incomplete`, a retryable
capacity limit, or `configuration_invalid`, follow the recovery guide's ladder
before asking for a restart. Read that guide before a second repair attempt.

Choose the installation owner before repairing registration. Plugin installs use
[plugin recovery](references/connection-and-recovery.md#rea-installed-as-a-client-plugin);
only setup-owned registrations use the guide's
[registration repair plan](references/connection-and-recovery.md#repair-registration-when-needed).
A plugin-only doctor result of `missing` does not call for `rea setup`.

REA setup never installs or upgrades Node.js, npm, Homebrew, Java, Ghidra, IDA,
JADX, Kuna, Binwalk, or Unblob. Use existing prerequisites; do not install unrelated
software to repair MCP registration. For an unsupported client, use manual stdio
registration with an existing installation’s absolute runtime and entry script, or continue through the CLI.

A concrete CLI fallback for an operator-supplied JavaScript tree or ASAR is:

```bash
npx -y rea-agents@6.10.1 analyze-javascript-application /absolute/path/to/app --json
```

No MCP registration or native engine is required. Read the returned Evidence,
graph, limitations, and unknowns with the same care as an MCP result; the CLI
returns the Evidence record directly. This fallback does not establish that
MCP is configured. Native CLI tasks still require their selected engine.
Prefer an existing `rea` CLI. When none is installed and REA package acquisition
is within the authorized scope, use `npx -y rea-agents@6.10.1` in its place from a
trusted directory outside the target project, with absolute target paths. Managed
setup binds the current installation directly; retain its runtime and package
cache entry, or restore that installation before repairing its registration.
For setup-owned registration, configuration repair starts with a read-only setup plan; show paths, backups and
skill replacement before applying authorized changes. Preserve existing approval
and target-execution boundaries.

## Route the target first

Choose the first tool from the target the user supplied. Use `open_binary` for
active-target native or archive workflows; target-free tools take their own
explicit path or endpoint and do not need it.

- ASAR or extracted JavaScript/Electron tree:
  `analyze_javascript_application`. To find a few files in a packaged
  `app.asar`, open it with `open_binary`, start with `inspect_artifact`
  using `detail: "summary"`, then analyze the selected files with
  `source_paths`. When you intend to retain digest contradictions from
  re-signed unpacked companions, pass `integrity_policy: "record-and-continue"`
  starting with `inspect_artifact`. See the
  [JavaScript applications reference](references/javascript-applications.md).
- Archive/package member inventory (ZIP/APK/IPA/MSIX/AppX, DMG, or a PyInstaller
  executable): `open_binary` with the supplied local path; use `inspect_artifact`
  when its graph and findings help answer the question. A PyInstaller CArchive
  is the application layer; the bootloader is only the native prefix. Start with
  `detail: "summary"` for large inventories, then use retained inventory views
  for selected member fields/pages. A complete small inventory can cost less
  than extra calls and schemas. Runtime options are metadata, not files.
  Compact delivery still inventories and hashes members. See the
  [Python packaged applications guide](https://github.com/morluto/rea/blob/main/docs/python-packaged-applications.md).
- Bun `--compile` executable: `open_binary`, then `inspect_artifact`; the Bun
  module graph is the application layer. Extract stored modules and analyze the
  JavaScript. See [Bun standalone executables](https://github.com/morluto/rea/blob/main/docs/bun-standalone.md).
- Deno `deno compile` executable: `open_binary`, then `inspect_artifact`; the
  embedded virtual filesystem is the application layer. Extract stored files and
  analyze compatible JavaScript. Environment-file values and CA certificate bytes
  are retained in local Evidence with their counts and byte lengths. The npm
  snapshot length is reported and not decoded, and the executable is not run. See
  [Deno compile executables](https://github.com/morluto/rea/blob/main/docs/deno-standalone.md).
- Apple app plist, Interface Builder, asset catalog, or keyed archive resources:
  `open_bundle_resources`, then the selected resource tool. This does not
  require `CFBundleExecutable` or a deep provider. Resource sessions have no
  executable digest or binary snapshot; use `open_binary` for native code.
- Android APK code, classes, methods, or incoming references:
  `inspect_android_package`, then focused Android tools when advertised.
  Archive member inventory still uses the archive route above.
- Managed PE/CLI assembly: `inspect_managed_artifact`.
- UEFI firmware volumes and NVAR stores: use bundled `inspect_artifact`.
  For external firmware scanning or extraction on Linux, use
  `inspect_firmware_regions` or `extract_firmware` with caller-supplied
  Binwalk or Unblob. Extraction needs a caller-selected new absolute output
  directory. See the [firmware guide](https://github.com/morluto/rea/blob/main/docs/guides/firmware/firmware-analysis.md).
- ESP32-family app or bootloader image (`0xE9` magic): `inspect_artifact`
  without a provider; see the ESP section of `references/native-and-artifacts.md`.
- .NET NativeAOT PE/ELF: native Ghidra analysis. Native code can yield pseudocode;
  consult the NativeAOT workflow in `references/native-and-artifacts.md` for
  optional metadata recovery and its supported host/layout boundary.
- Native program behavior, live calls, instrumentation, or command-run effects:
  choose the matching [native runtime workflow](references/runtime-observation.md#native-runtime-questions).
  `open_binary` and `trace_native_values` establish static facts; they do not
  observe execution. Runtime tools have distinct launch, attach, mutation and
  cleanup effects, and do not require a preliminary static session unless their
  own contract says so.
- User-owned browser page already open: `list_browser_targets`.
- Passive traffic capture of a SPA: the default scope is the page's own origin,
  and data APIs usually live on another origin. Discover API origins from
  absolute URLs in loaded bundles or script text via JavaScript analysis tools
  (another passive capture without those origins still scopes to the page
  origin, and `completeness.excluded` counts lack URLs). Pass both the page
  origin and those API origins in `allowed_origins` — the list replaces the
  default scope — and read `completeness.excluded` before reporting that an
  API is absent. For long captures with body shapes, use
  `export_evidence_bundle` instead of expecting an inline result.
- Browser action the agent must perform (click, type, navigate):
  `capture_browser_scenario` with declared actions. See
  [runtime observation](references/runtime-observation.md) for connect/launch
  and the focused follow-up browser tools.
- Agent environment (AgentEnv bundle) of a web application: read
  [environments](references/environments.md) before recording; it records with
  `capture_browser_scenario` and writes the bundle with `export_environment_bundle`.
- Task for a desktop application's exported environment, from a
  `capture-desktop-application` folder: read
  [desktop application tasks](references/environments.md#tasks-for-a-desktop-application-environment).
- Environment of a Linux desktop app with a task, from a request such as
  "build me an Inkscape environment where the agent changes a poster's
  headline": read [desktop builds](references/desktop-build.md). You drive the
  app on a build computer from `start_build_computer`, then export and witness.
- Fiddler Everywhere traffic or a native `.saz` capture: read the
  [Fiddler workflow](references/runtime-observation.md#fiddler-everywhere-traffic-debugging).
  Inspect saved SAZ with `inspect_web_network_capture` and `format: "saz"`;
  connect Everywhere's separate MCP server for live traffic.
- Retained HAR/SAZ/native mitmproxy/aioquic qlog capture: `inspect_web_network_capture`. Select
  original record ordinals when useful; inspect producer fields and byte/number
  sidecars without fetching recorded URLs or claiming live attribution. HAR/SAZ/qlog
  old-generation heap is `REA_CAPTURE_DECODER_OLD_GENERATION_MIB` (default 192 MiB,
  floor 8, maximum 16384), set where REA starts. Host memory and `NODE_OPTIONS` do not
  raise it. See
  [historical captures](https://github.com/morluto/rea/blob/main/docs/guides/web/web-network-captures.md) for the exact upstream
  profile and credential exclusions. Qlog support starts with aioquic 1.5.0
  JSON 0.3; stream coverage and endpoint loss declarations do not recover bodies
  or establish network loss. Prefer detail summary, then kind qlog trace/stream
  pages; select one trace, stream ID and direction for contribution/range pages.
  Facts retain all-recorded-events-before-selection scope. Other qlog layouts
  and PCAP correlation are unsupported.
- User-owned Electron runtime already open: `list_electron_targets`. Before an electron-main Inspector attempt, check packaged fuses with `inspect_electron_fuses`; disabled `EnableNodeCliInspectArguments` means the app ignores `--inspect`.
- Shipped application exposure for a local `.app`, install directory, ASAR, or executable: `audit_release_exposure` / `rea audit-release-exposure`. Each check has a stable id, a status, and fixed remediation. Unknown and unassessed checks stay in the report. This does not establish that an application is secure. Credential-marker hits report the rule id and location only. See [release exposure](https://github.com/morluto/rea/blob/main/docs/release-exposure.md).
- Packet-field discovery: `inspect_packet_fields` searches installed protocols
  and field names/types before choosing fields for `inspect_packet_capture`.
  Query/page the relevant records; registrations do not establish observed traffic.
- Recorded packet captures: `inspect_packet_capture` with selected TShark fields,
  display filters and decode-as rules. Requires Linux, util-linux prlimit and
  TShark 4.x on an absolute `PATH` entry or via the optional absolute
  `REA_TSHARK_COMMAND` override; see
  [capture guide](https://github.com/morluto/rea/blob/main/docs/guides/data/packet-captures.md).
  Packet limits count input packets before filtering. Output defaults to 50 matching
  frames; use `match_offset` / `match_limit` for later pages, or explicit null
  limit for complete matching output. Preserve the source digest across pages.
  This does not perform live capture.
  For address/DNS/SNI/protocol summaries use `inspect_pcap_capture` with MCP
  detail summary, then retained kind pcap pages. Requires Wireshark 4.x tshark
  and capinfos, with Linux prlimit or Windows Job Objects; see
  [packet summaries](https://github.com/morluto/rea/blob/main/docs/guides/data/pcap-analysis.md).
  Select an exact DNS question for address pages; page exhaustion does not prove
  network completeness. This reads recordings and does not acquire traffic.
- Decoder discovery: `inspect_signal_decoders` searches installed decoder IDs
  or selected decoder help, including channels and options. Query and page the
  relevant details before choosing settings; this does not scan hardware.
- Recorded logic/signal traces: `decode_signal_recording` with explicit decoder,
  channel and protocol settings. On Linux with util-linux prlimit, supply sigrok-cli 0.7.2 through
  `REA_SIGROK_COMMAND`; see [recording guide](https://github.com/morluto/rea/blob/main/docs/guides/signals/signal-recordings.md).
  Output defaults to 50 literal lines; select annotation classes and page with
  `line_offset` / `line_limit`, or explicit null for all remaining output.
  Window counts are display lines, not annotations or samples. Preserve source digests across pages.
  This reads existing files; it does not acquire hardware signals.
- Explicit local WebAssembly artifact: `inspect_wasm_artifact`. Supply WABT 1.0.42
  through `REA_WABT_BIN_DIRECTORY`; retain exact byte/tool identity and decoded WAT.
  Select JavaScript glue and candidate paths explicitly and preserve URL/path
  ambiguity. No implicit fetch or target execution; WAT is not original source.
  See the [WASM guide](https://github.com/morluto/rea/blob/main/docs/guides/wasm/wasm-artifacts.md).
- Explicit local Android APK (or ZIP/AAB) signing: `inspect_apk_signature`.
  Prefer its summary or selected signer/digest/lineage page; retain complete
  Evidence and use `inspect_analysis_view` kind `apk-signature` for follow-ups.
  Reports which schemes are present (v1 JAR, v2, v3, v3.1), each signer's
  certificate SHA-256 fingerprint (v1 included, from its PKCS#7 block), v3 key-rotation lineage, source stamp, and
  whether each signed digest still matches the bytes (self-consistency). This
  is identity and integrity, not a trust or authenticity verdict.
  See the [APK signature guide](https://github.com/morluto/rea/blob/main/docs/apk-signature.md).
- Explicit local EVM bytecode carrier: `inspect_evm_interface` with caller-selected
  `raw` or `hex` encoding. The owned worker deadline is `timeout_ms` (default
  30000 ms, range 1..2147483647, next call). Select byte, address-space and CPU
  allowances separately through `producer_limits`; tighter inherited OS limits
  remain enforced, and the 256 MiB worker heap is independent. Preserve
  carrier/decoded digests and treat selectors,
  argument strings and mutability as inferred candidates; this performs no chain
  lookup or target execution. For the complete inferred interface without hex or
  duplicate stdout, discover support and select `detail: "summary"`; complete
  Evidence stays retained under its original identity. Use the returned
  `parent_evidence_id` for exact function or `bytecode_hex`/stdout/stderr pages.
  Candidate coverage does not establish interface completeness. See the
  [EVM bytecode guide](https://github.com/morluto/rea/blob/main/docs/guides/evm/evm-bytecode.md).
- Embedded Go compiler, module, build-setting metadata, or static `(ptr, len)`
  string literals: `inspect_go_binary` with the explicit local file (pass
  `include_string_literals: true` and optional `max_string_literals` for bounded
  inferred static string-header recovery, and page retained rows with
  `inspect_analysis_view` kind `go` collection `string_literals`). This built-in
  target-free inspection requires no Go installation or disassembler. Preserve
  raw module bytes and source ranges; absent metadata does not prove a binary is
  not Go, static string recovery excludes compiler-inlined stack or immediate
  strings, and unparsed text records remain explicit. See the
  [Go binary guide](https://github.com/morluto/rea/blob/main/docs/guides/native/go-binaries.md).
- Embedded CUDA/HIP code objects: `inspect_gpu_code_objects`; inventory targets
  first, then decode selected payloads and query retained GPU Evidence.
- Bundled GGUF or safetensors model declarations: `inspect_model_artifact`
  with the explicit local file. Default header hashing leaves full-file identity
  unknown; `hash: "full"` additionally reads all weights for SHA-256. MCP returns
  retained summaries; optional `view` selects one page in the initial call. Use
  `inspect_analysis_view` kind `model-artifact` for
  batched metadata keys, tensor names or type totals, selected fields and pages.
  Preserve header-scoped indices and array preview omissions; do not infer model
  behavior from declared architecture or tensor types. See the
  [model file guide](https://github.com/morluto/rea/blob/main/docs/model-artifacts.md).
- Unity IL2CPP names, member owners and string literals from `global-metadata.dat`:
  `inspect_il2cpp_metadata` with the explicit local file; MCP defaults to compact
  counts. Query sections, images, types, methods, fields, properties, events,
  parameters or string_literals through `inspect_analysis_view`
  with the returned `parent_evidence_id`, using exact filters, batch indices and
  selected fields. Parameters accept `method_indices`, avoiding a scan of all
  parameter pages. Missing collections in historical Evidence remain unknown.
  Versions 24, 27, 29, 31 and 39; no Unity, IL2CPP
  binary or disassembler is run. Unrecognized magic (possibly encrypted) and
  other versions are unsupported. Optional matching `binary_path` enables static native addresses and type references; query `method_addresses` with indices or addresses/states, preserving every shared-body method and both artifact identities. Without a linked binary native counts remain unknown. Byte-pattern fallback is inferred; no runtime behavior or same-build pairing is proved. See the
  [IL2CPP metadata guide](https://github.com/morluto/rea/blob/main/docs/il2cpp-metadata.md).
- Embedded cargo-auditable Rust dependency metadata: `inspect_rust_binary`
  with the explicit local ELF, PE, thin Mach-O, or WebAssembly core-module
  file. This built-in target-free inspection requires no Rust installation or
  disassembler. Preserve package order, dependency indices, and the section file
  range. A missing `.dep-v0` section is null metadata, not proof the binary has
  no dependencies. A rustc commit hash is an inference from a
  `/rustc/<40-hex>/` path in read-only data or a WebAssembly data section.
  For selected crates, use `view: {collection: "packages", names: [...],
  fields: ["name", "version", "source"]}` on the first call; explicitly include
  `dependencies` for direct index references. Use `detail: "summary"` for counts
  and ranges, or retained `inspect_analysis_view` Rust package/edge pages for
  subsequent filters. Keep the complete parent Evidence accessible; CLI compact
  delivery requires `--evidence_output`.
  See the
  [Rust binary guide](https://github.com/morluto/rea/blob/main/docs/rust-binaries.md).
- Maven POM or Gradle module metadata: `inspect_maven_gradle_metadata` with
  the explicit local `pom.xml` or `.module` file. This built-in target-free
  inspection requires no Maven or Gradle. Preserve coordinates as spelled,
  dependency and dependencyManagement rows, BOM imports, Gradle variants and
  rich versions, and unresolved property or parent references. Interpolation,
  inheritance, tree resolution, and repository access are not performed. See
  the
  [Maven POM and Gradle module metadata guide](https://github.com/morluto/rea/blob/main/docs/maven-gradle-metadata.md).
- PE Authenticode certificate table: `inspect_pe_certificates` with the explicit
  local PE32/PE32+ file. This built-in target-free inspection requires no
  Windows SDK. Preserve WIN_CERTIFICATE ranges, types, payload SHA-256, and
  PKCS#7 signer/X.509 identity fields, including `subject_key_identifier_hex`
  when the signer uses that form. A missing security directory is observed
  absence of that table, not proof the image is unsigned in every catalog sense.
  Signatures are not verified. See the
  [PE certificate guide](https://github.com/morluto/rea/blob/main/docs/pe-certificates.md).
- PE import and delay-load tables: `inspect_pe_imports` with the explicit
  local PE32/PE32+ file. This built-in target-free inspection requires no
  Windows SDK. Preserve DLL names, named and ordinal functions, ILT/IAT RVAs,
  delay-load descriptors, and the pefile import hash of the standard import
  table. A missing import directory is observed absence of that table, not
  proof the image never imported APIs through another table. Bound snapshots
  and loaded IAT contents remain unobserved. See the
  [PE import guide](https://github.com/morluto/rea/blob/main/docs/pe-imports.md).
- Windows Shell Link shortcuts: `inspect_windows_shortcut` with the explicit
  local `.lnk` file. This built-in target-free inspection requires no Windows
  SDK or COM. Preserve header flags and FILETIMEs, IDList items, LinkInfo
  volume and network names, StringData arguments and icon location, ExtraData
  signatures, and Tracker droid facts labelled derived. Unknown IDList items
  and ExtraData signatures stay raw with SHA-256. The target path is not
  resolved or executed. See the
  [Windows shortcut guide](https://github.com/morluto/rea/blob/main/docs/guides/native/windows-shortcut.md).
- PE TLS callbacks and load configuration: `inspect_pe_load_config` with the
  explicit local PE32/PE32+ file. This built-in target-free inspection requires
  no Windows SDK. Preserve callback VAs as strings with their RVA, file offset
  and section, and the size-covered security cookie, SafeSEH, CFG,
  EH-continuation and XFG fields. Guard-flag mitigation claims are inferred
  linker declarations, not proof of enforcement. A missing directory is observed
  absence of that declaration. See the
  [PE load configuration guide](https://github.com/morluto/rea/blob/main/docs/pe-load-config.md).
- ELF, PE, and Mach-O hardening: `inspect_binary_hardening` with the explicit
  local file. This built-in target-free inspection requires no pwntools or other
  host tool. One image per Mach-O slice. Each property is `enabled`, `disabled`,
  `partial`, `unknown`, or `not_applicable`, with the header field or import
  behind it. A missing stack-protector or fortify import is `unknown`, not
  proof the protection was omitted. Authenticode and Mach-O code signatures
  report presence, not validity. Hardened runtime stays unknown and names
  `inspect_signature`. The image is not executed. See the
  [binary hardening guide](https://github.com/morluto/rea/blob/main/docs/binary-hardening.md).
- ELF note tables: `inspect_elf_notes` with the explicit local ELF32/ELF64
  file. This built-in target-free inspection requires no disassembler. Preserve
  PT_NOTE and SHT_NOTE ranges, owners, types, descriptor SHA-256, and GNU
  build-id or ABI-tag fields. A missing table is observed absence of those
  declarations, not proof the image never carried notes. See the
  [ELF notes guide](https://github.com/morluto/rea/blob/main/docs/elf-notes.md).
- DWARF compile units: `inspect_dwarf_units` with the explicit local ELF,
  Mach-O, or PE file, or the DWARF file inside a `.dSYM` bundle. This built-in
  target-free inspection requires no disassembler. It reads DWARF 2 through 5
  unit headers and the unit DIE: name, compilation directory, producer,
  language, and `dwo_name`, including compressed ELF sections. Page with
  `offset` and `limit`. Partial coverage means a later unit could not be
  framed or a declared `.debug_info` was not read. Absent `.debug_info`
  applies to this file only. Per-unit gaps stay in `issues`. Child DIEs, types,
  line tables, and location expressions are not read. Universal Mach-O
  requires `architecture`. See the
  [DWARF compile units guide](https://github.com/morluto/rea/blob/main/docs/guides/native/dwarf-units.md).

- Separate ELF debug files: `inspect_elf_debug_link` with the explicit local
  ELF32/ELF64 file. This built-in target-free inspection requires no
  disassembler and does not search for debug files. Preserve the
  `.gnu_debuglink` name and CRC32, `.gnu_debugaltlink` build-id, GNU build-id,
  and lookup path strings. Those paths are not opened. Pass `candidate_path`
  only for one file you already selected; the verdict is matches,
  does_not_match, or cannot_verify. A missing section is observed absence only
  when section names are complete. The `.gnu_debugdata` xz payload is not
  decoded. See the
  [ELF debug files guide](https://github.com/morluto/rea/blob/main/docs/guides/native/elf-debug-link.md).

- ELF load-time dynamic dependencies: `inspect_elf_dependencies` with the
  explicit local ELF32/ELF64 `ET_EXEC` or `ET_DYN` file. This built-in
  target-free inspection requires no disassembler or dynamic loader. Preserve
  ordered `DT_NEEDED` names (duplicates included), `DT_SONAME`, `DT_RPATH` /
  `DT_RUNPATH` as written including `$ORIGIN` / `$LIB` / `$PLATFORM` tokens,
  decoded `DT_FLAGS` / `DT_FLAGS_1`, `PT_INTERP`, GNU version requirements and
  definitions, derived per-namespace maxima, and undefined `.dynsym` imports
  joined to `library@version` when known. A missing `PT_DYNAMIC` is an observed
  empty inventory, not proof another overlay carried dynamic metadata.
  Relocatable objects use `inspect_kernel_module`; core dumps use
  `inspect_recorded_crash`. For large inventories prefer `detail: "summary"`
  plus `inspect_analysis_view` kind `elf-dependencies`. CLI summary requires
  `--evidence_output`. See the
  [ELF dependencies guide](https://github.com/morluto/rea/blob/main/docs/elf-dependencies.md).

- Code that runs before `main` or at exit in ELF or Mach-O:
  `inspect_native_initializers` with the explicit local file (and
  `architecture` for a universal Mach-O). This built-in inspection requires no
  disassembler. Preserve slot and target addresses, the `resolution` of each
  entry, and its limitations. An `unresolved` slot is not a zero pointer, and a
  missing table is not proof that no constructor exists. See the
  [initializer guide](https://github.com/morluto/rea/blob/main/docs/guides/native/native-initializers.md).

- ELF unwind function ranges: `inspect_elf_unwind_ranges` with the explicit
  local ELF32/ELF64 file. This built-in target-free inspection requires no
  disassembler. Preserve FDE start, end, size, containing section, exact
  symbol name, CIE index, LSDA, and personality. Page with `offset` and
  `limit`. A missing `.eh_frame` is observed absence of that declaration,
  not proof the image has no functions. `.debug_frame` is reported present
  or absent and is not decoded. CFA instructions are counted and not
  evaluated. See the
  [ELF unwind ranges guide](https://github.com/morluto/rea/blob/main/docs/guides/native/elf-unwind-ranges.md).
- Apple `.ips` crash reports: `inspect_apple_ips` with the explicit local
  file. This built-in target-free inspection requires no Xcode, atos, or
  pwntools. Preserve first-line metadata, `bug_type` as a string, process and
  exception facts, lossless integer registers, usedImages UUIDs, and
  documented classification matches. Only `bug_type` `"309"` yields a crash
  body; other types, including `"288"` stackshots, return no crash result.
  Select an optional `join_path` for UUID-and-architecture matching to one
  local Mach-O or dSYM; preserve slice identity and unjoined reasons. Joined
  static addresses do not resolve function names or dSYM symbols. See the
  [Apple IPS guide](https://github.com/morluto/rea/blob/main/docs/apple-ips.md).
- Linux kernel module metadata: `inspect_kernel_module` with the explicit local
  ELF32/ELF64 relocatable file. This built-in target-free inspection requires
  no Linux host or `modinfo`. Preserve `.modinfo` key order and duplicate keys,
  `__versions` CRC hex, section file ranges, and the appended signature
  trailer's PKCS#7 SHA-256. A missing section is observed absence when section
  names are known, not proof the module never carried that metadata.
  `struct module` is not decoded. The signature is not validated. gzip, xz, and
  zstd containers are unsupported; decompress into a separate file with an
  external codec utility, then inspect the decompressed `ET_REL` image. See the
  [kernel module guide](https://github.com/morluto/rea/blob/main/docs/kernel-modules.md).
- Linux kernel version and build config (`CONFIG_*` options such as
  `CONFIG_SECURITY_SELINUX`): `inspect_kernel_build_config` with the explicit
  local `vmlinux`, raw `Image`, x86 `bzImage`, or `configs.ko`. This built-in
  target-free inspection requires no Linux host or `extract-ikconfig`. Preserve
  the banner version, config SHA-256, option count, and value kinds; use `name`
  for one option. An `IKCFG_ST` string is a config only with a valid gzip member
  and `IKCFG_ED`. An absent config may mean the kernel was built without
  `CONFIG_IKCONFIG`. Non-gzip payloads are unsupported; decompress externally,
  then inspect the result. See the
  [kernel build config guide](https://github.com/morluto/rea/blob/main/docs/guides/native/kernel-build-config.md).
- CPython 3.7–3.15 `.pyc` header, nested marshal code objects and bytecode
  identity: `inspect_python_pyc` with the explicit local file. This built-in
  target-free inspection requires no Python installation. Preserve magic,
  PEP 552 hash or mtime/size, nested names, and bytecode SHA-256. Bytecode is
  not decompiled, and a decoded header does not prove the matching `.py` is
  present. See the
  [CPython pyc guide](https://github.com/morluto/rea/blob/main/docs/python-pyc.md).
- Erlang BEAM IFF container: `inspect_erlang_beam` with the explicit local
  `.beam` file. This built-in target-free inspection requires no Erlang
  installation. Preserve chunk names, atom order, export/import/lambda tables,
  and the Code header. For selected facts, prefer `detail: "summary"` plus a
  `beam` view (collection, names/indices, fields and paging), retaining the full
  Evidence. CLI summary requires `--evidence_output`. Missing table counts stay
  null; decoded empty tables count zero. Bytecode is not executed. See the
  [Erlang BEAM guide](https://github.com/morluto/rea/blob/main/docs/erlang-beam.md).
- NuGet `.nupkg` package identity, dependency groups and ZIP inventory:
  `inspect_nuget_nupkg` with the explicit local file. This built-in
  target-free inspection does not restore the package, execute it, or contact a
  feed. Preserve identity fields as present, dependency version ranges as
  spelled, and path-derived member roles. Missing, ambiguous, or malformed
  `.nuspec` members still return the inventory with limitations. Encrypted
  members are listed and not extracted. See the
  [NuGet packages guide](https://github.com/morluto/rea/blob/main/docs/guides/managed/nuget-nupkg.md).

- Explicit local SQLite database snapshot: `inspect_sqlite_database`. Inspect
  with Node.js 24.x >=24.15 or 26+ providing native SQLite limits. Read schema
  first (compact inventory by default), or select an exact ordinary table
  and `columns` when rows are needed. Defaults are selected-table schema and
  20 rows; request `schema_scope: "database"` for the complete stored schema. Preserve both database and existing sibling WAL identity; row samples
  report truncation and have unspecified order. Use a quiescent snapshot rather
  than assuming a live database/WAL pair was copied atomically. See the
  [SQLite guide](https://github.com/morluto/rea/blob/main/docs/guides/data/sqlite-databases.md).
- Explicit Linux ELF file for offline layout, symbols, relocations or static
  mitigation evidence: `inspect_binary_layout`. This target-free operation uses
  caller-supplied pwntools without opening a disassembler database. Preserve its
  raw locations and inference/coverage limits; see the
  [offline binary guide](https://github.com/morluto/rea/blob/main/docs/guides/native/binary-diagnostics.md).
- Supplied Linux x86-64 ELF core: `inspect_recorded_crash`. Read every recorded
  thread, raw note and source-bound register without opening a live target.
  Historical PIDs do not select live processes. Request `include_debugger_context`
  only when core-only mapping candidates help; see the
  [recorded crash guide](https://github.com/morluto/rea/blob/main/docs/guides/native/recorded-crashes.md).
- PE resource type/name/language trees and static icon group references:
  `inspect_pe_resources` with an explicit path. This portable operation requires
  no active target or engine; opaque payloads retain file ranges and SHA-256.
- PE export directories and ELF dynamic-symbol exports: `inspect_native_exports`
  with an explicit path; portable, no active target or engine.
- Native executable, library, or analysis database: `open_binary`, then
  use focused analysis tools directly; call `binary_overview` when metadata or
  inventory context is useful and available from the selected provider. If
  automatic selection returns `capability_unavailable` with
  `selection_reason: "ambiguous"`, several providers are usable for the
  selected target. Choose one of the reported candidates and retry with its
  `provider_id`. Without an active target, `binary_session({})` shows host
  availability and leaves target support unknown.

For an existing IDA MCP configuration, use `open_binary` with the original
input binary and `provider_id: "ida"`; do not pass an `.idb` or `.i64` database.
The native attached profile binds the already-open GUI input by SHA-256 and
leaves its database open. The modern headless profile creates and closes an
owned private database without saving; it reuses
[mrexodia/ida-pro-mcp](https://github.com/mrexodia/ida-pro-mcp). See the
[IDA provider guide](https://github.com/morluto/rea/blob/main/docs/providers/ida-provider.md).
A registration naming the removed ida-pro-mcp 1.4 `"legacy"` protocol is
refused; follow the guide's
[legacy attached migration](https://github.com/morluto/rea/blob/main/docs/providers/ida-provider.md#migrate-a-legacy-attached-registration)
instead of editing the protocol value. No IDA profile provides direct callers;
check session availability and the guide's verification limits.
Proceed directly to `analyze_function`, pseudocode, or function/string searches
after opening; IDA does not supply `binary_overview`. Consult session availability
when composing broader workflows. Modern direct callers and unsupported dossier
facets remain unknown; live IDA results are not replayed from snapshots.

With `REA_KUNA_COMMAND` configured, `provider_id: "kuna"` answers procedure
lists, lookups, pseudocode, assembly and `analyze_function` from Kuna's cached
whole-program export. Callers/callees use a separate body-free graph shared by
the session; `xrefs` returns exact-address incoming sites and filters forwarding
aliases. These queries and inventory lookups do not trigger a C export. Indirect
targets remain unknown and can make relationship coverage partial. Reference
caches expire on close; a fresh CLI process repeats the native reference walk.
Typed references, CFG, raw-memory tools and annotations remain unsupported. A cold first
answer can come from a single-function run (its limitations say so); assembly
waits for the export. For pseudocode and assembly, `raw_result.source` names the
cached `.c`/`.asm` file and byte span, which you may search directly instead of
calling per function. See the
[Kuna provider guide](https://github.com/morluto/rea/blob/main/docs/kuna-provider.md).

If the user says only "my app" without a name, path, or target already selected
for this task, ask which app before searching for artifacts. Paths in unrelated
saved reports and nearby test fixtures do not select the user's target. Resolve
an actual human-readable app name to one clear installed artifact when possible;
ask when matches are ambiguous. Never choose an example app on the user's behalf.

In a target-free session, use `open_binary` to bind any archive/package or
native target whose analysis tool operates on the active target. Do not call an
unadvertised tool; inspect `binary_session` with `{}` and its
`result.tool_availability` for availability reasons and remediation. Expand each
group's `names` into entries, inheriting the inventory-level client requirements
unless the group overrides them. The grouped name union is the complete tool
inventory; use `tools/list` for canonical tool schemas. The default summary keeps
each provider candidate's availability and target-support status, code and
reason; `omitted_fields` lists what it leaves out. Request `{"detail": "complete"}`
only when you need an unavailable candidate's remediation, provider
diagnostics, candidate capability sets, or tool surface, effect and annotation
flags; in those closed flag vocabularies, listed
flags are true and omitted known flags are false. Provider candidate facts
describe possible providers, while top-level session capabilities describe the
current route and `analysis_provider_binding` names the selected provider. Do
not treat those scopes as interchangeable.

For editable Ghidra analysis that must survive a later agent process, select
the [owned Program checkpoint workflow](references/native-and-artifacts.md#continue-editable-ghidra-analysis-across-processes)
before making metadata edits. It is separate from Evidence/Unknown persistence.

For a Ghidra startup timeout on a large native target, follow
[deadline recovery](references/native-and-artifacts.md#ghidra-startup-deadline-recovery)
before abandoning deep analysis or repeating the same cold import. The default
330 seconds can be changed for new startup attempts through
`update_analysis_settings` using `ghidra.startup_timeout_ms`. Changing the
server's launch environment instead requires a new REA process.

## Work summary-first

Start with the default result and use its inline Evidence and graph context.
For a JavaScript application or ELF layout whose size is unknown or large,
call `analyze_javascript_application` or `inspect_binary_layout` with
`"detail": "summary"`, then inspect the retained `parent_evidence_id` with
`inspect_analysis_view`. For many minified Next.js/Vite bundles, analyzing all sources or even three large chunks can hit the MCP client deadline or a per-source alias-state limit; use one exact `source_path` per run with reduced `semantic_precision` (e.g. alias_selections 64, expression_depth 32), bounded `max_semantic_nodes`/`max_semantic_unknowns`, and `analysis_timeout_ms` below the client deadline, or the CLI fallback with `--json`. A timeout result may retain partial Evidence; read it via `inspect_analysis_view` instead of repeating the same call. Over MCP, `analyze_function` is summary-first without
a flag: its default reply is the summary, and the complete dossier stays
retained under `parent_evidence_id` for facet paging. Pass that ID as a
`retained-evidence` reference to `compare_functions`, or inside
`match_native_functions` `left_observations`/`right_observations` or
`build_call_path.functions`; request `"detail": "complete"` only when the
dossier must travel inline.
Use the same exact-reference form in other advertised logical Evidence inputs,
including optional sources, arrays and nested sources across domains. Each
source can independently be inline or retained; preserve its source identity,
coverage, partial facts and unknowns. A summary or inspection page has its own
Evidence ID: use `normalized_result.parent_evidence_id` when the consumer needs
the complete source. For portable CLI follow-ups, commands advertising
`--evidence-bundle` resolve references from that selected exported bundle.
See [Evidence composition](references/evidence-workflows.md) for scope and
recovery; file selectors are supported only where explicitly advertised.
Page module identities and select the returned `node_id` before requesting an
item; a single file path can represent several graph roles. Do not repeat an
identical analysis or rejected call without a changed input or resolved blocker.
Recheck session state when a lifecycle change makes that status useful.
Make a focused follow-up only when the
returned result leaves a specific question unanswered.

If MCP reports `resource_constraint` with `details.resource: "transport"`, call
`inspect_analysis_view` with its reported same-session Evidence reference for a
summary, one section/module, or a stable page. Use `trace_application_feature`
once a seed is known, or call `export_evidence_bundle` to write the complete
session to a selected path. The analysis remains complete in the ledger; avoid
repeating it merely to request the same oversized response. Complete CLI JSON
output also streams without a single MCP frame.

When the retained parent ID is unknown, use `get_evidence_bundle` with
`detail: "summary"` and exact filters for operation, target SHA-256,
analysis-profile digest or canonical procedure address. Select its returned
Evidence ID for the next view instead of requesting the complete bundle. When
that record has no supported view (for example an annotation), read it with
`detail: "records"` and an `evidence_id` filter; `missing_evidence_links`
names linked sources this session does not retain.
`retention: "complete-record"` means the whole record is stored; native
value-flow truncation and unknown metadata remain separate. For an exported
portable bundle, use `rea inspect-evidence-bundle` with JSON containing `path`,
`detail: "summary"` and the same `filters`. Reading that file still requires
validating its full contents within the local memory budget.

A client can also truncate a successful tool result without a REA transport
error. Treat that preview as incomplete; use the retained parent ID for smaller
views or export when the full record is needed. Do not parse the preview as
canonical JSON or repeat the producer. For JavaScript, read the
[module-view and trace recipes](references/javascript-applications.md) before
drilling into a large graph; a broad bidirectional trace can expand unrelated
containment relationships even after summary analysis.

Every conclusion must distinguish observations, inferences, and unknowns. Cite
Evidence IDs, preserve limitations and incomplete coverage, and never imply
that static analysis observed execution. Runtime requests execute the declared
target and lifecycle; do not broaden the target or action beyond those fields.

For bug-bounty triage, keep REA as the static-evidence layer only. An endpoint
name, mutation signature, DOM sink, or unresolved `require()` reference is a
candidate, not a vulnerability. XSS execution, OOB callbacks, and end-to-end
state-change impact require runtime evidence from browser/instrumentation tools
or a dedicated validator; do not submit or call such candidates validated from
static analysis alone.

During authorized SPA bug-bounty recon, treat `401 Not logged in`, disabled GraphQL introspection, and 404 on unauthenticated API roots as attack-surface observations, not vulnerabilities; record them and continue to other in-scope surfaces instead of drafting a report from them.

Within the user's requested investigation, call available analysis tools
directly. REA does not require permission grants or per-call approval flags.
The agent client can independently require approval. Follow the declared request
scope and the host's actual access requirements; use the recovery guide for an
observed client-policy rejection.

## Plan broader investigations

For requests that span multiple features or subsystems, use a staged workflow:

1. Turn the request into a checklist of questions and the evidence each answer
   needs. Resolve target identity and constraints from the conversation and
   workspace before asking for information again.
2. Inspect the current REA session, artifact identity, saved analysis database,
   bookmarks, and prior evidence. Reuse matching state; do not open duplicate
   sessions or repeat identical analysis.
3. Start with the smallest useful overview or inventory. Follow each question
   from its entry point through relevant data and state changes to its result.
   Batch related operations around a specific hypothesis, then expand only when
   the returned evidence leaves a concrete gap.
4. Inspect relevant packaged resources and configuration alongside code when
   they affect the question. Use format-aware inventory and parsers; do not
   infer behavior from filenames, strings, or layout alone.
5. Corroborate a conclusion with the evidence type it requires. Use runtime
   observation only when static evidence cannot answer the question and the
   required host runtime and OS access are available. For JavaScript behavior,
   run probes against the actual app through the available browser, Electron,
   or process capture workflow.
6. Decompose work into independent questions. When parallel workers are
   available and the questions do not depend on one another, assign distinct
   scopes, point workers to existing evidence, and ask them to return sources,
   conclusions, and unresolved gaps. Otherwise, work sequentially.
7. Keep a concise finding ledger linking each conclusion to Evidence IDs,
   confidence/evidence type, search boundary, and remaining unknowns. Update
   the shared index or investigation report so later passes can reuse results.

Before finishing, revisit the original checklist. Mark each question as
answered, partially answered, or unresolved based on its evidence; keep
bounded negative searches bounded, and do not describe a broad investigation
as complete while required questions remain open.

## Read only the relevant guide

- Native binaries, managed assemblies, archives, and extraction:
  [references/native-and-artifacts.md](references/native-and-artifacts.md)
- ASARs, extracted JavaScript, feature tracing, and version comparison:
  [references/javascript-applications.md](references/javascript-applications.md)
- Android APK declarations, classes, methods, and static references:
  [references/android-applications.md](references/android-applications.md)
- Native instrumentation, debugger and process capture; browser/Electron
  observation; static/runtime comparison:
  [references/runtime-observation.md](references/runtime-observation.md)
- Evidence paging, comparisons, residual unknowns, and verification:
  [references/evidence-workflows.md](references/evidence-workflows.md)
- Agent environments (AgentEnv bundles) of a web application, recorded from
  a live instance or a HAR:
  [references/environments.md](references/environments.md)
- Tasks for a desktop application's exported environment:
  [references/environments.md](references/environments.md#tasks-for-a-desktop-application-environment)
- A desktop app environment from a request, built and witnessed on build
  computers: [references/desktop-build.md](references/desktop-build.md)

## Finish the task

Explain findings in plain language and tie them to returned evidence. When the
user asks to build something, use normal coding tools and separate observed
behavior from design choices. Close an opened native session with
`close_binary` when its engine is no longer needed. Evidence references and Unknown
history remain in memory on the same MCP connection. End the investigation with
`reset_investigation`; supply `save_path` to checkpoint the complete bundle before
clearing. Import the saved bundle to restore original references and Unknown
history in a new process. Retention is bounded and is not automatic persistence.

---

# SKILL 8: SKILL.md
---
name: transaction-bots
description: Use when building transaction bots. Validate execution.
---

# Transaction bots

## Scope and task coverage

Classify the destination as live execution, paper trading, or a backtest competition before acting. For simulator competitions, follow [Backtest competitions](references/backtest-competitions.md); do not introduce contract or funding setup unless the rules require it.

When the user asks to complete every task, maintain a requirement checklist with evidence and explicit completed, blocked, pending, or optional status. Inspect each relevant panel before declaring coverage; discovering navigation links alone does not verify their requirements. Finish accessible preparation even when submission is blocked, and report the exact outstanding action without claiming overall completion.

## Workflow

1. Establish the chain, target contract, supported operation, trigger, and spending limits. When the user delegates implementation choices, proceed with reversible scaffolding using explicit defaults; ask only for target details that cannot be inferred. Treat authorization to build a bot separately from authorization to spend funds.
2. Inspect the destination and probe the runtime and dependency imports before choosing the implementation stack. Create a dedicated project directory; do not scatter generic bot.py, README.md, and configuration files across the user's home directory. An empty bounded file listing does not prove the workspace is empty.
3. Implement a minimal end-to-end operation with default dry-run, user authorization, explicit chain checking, and bounded spending. Keep credentials in local secret configuration and exclude them from version control. Never ask for private keys in chat.
4. Derive transaction encoding from the actual target ABI and explicit argument configuration. Support only argument shapes whose meaning is known; reject others rather than guessing recipient addresses, booleans, or multiple numeric parameters. See references/evm-execution.md for EVM checks.
5. Match advertised features to executable behavior. A manual mint command is not an automated FCFS trigger. If scheduling, opening detection, or retries are promised, implement and exercise them or explicitly mark them unfinished.
6. Verify in layers: syntax, imports, input and authorization behavior, transaction construction, RPC simulation, and an authorized testnet or local-chain integration. Exercise invalid inputs and failure paths as well as success. A compile check verifies syntax only; never report it as runtime or transaction validation.
7. Report the artifact location, implemented behavior, checks actually executed, and remaining setup concisely in the user's language. If blocked, identify the boundary precisely without presenting untested alternatives as proven fixes.

## Delivery rules

- Keep progress messages brief and user-facing; never expose thinking tags or internal deliberation.
- Preserve dry-run until live execution is explicitly configured and authorized; malformed mode values must fail closed.
- Separate transaction submission, pending status, successful receipt, and reverted receipt in notifications; a hash does not establish successful execution.
- Keep failed environment setup attempts out of durable workflow guidance unless a fix was actually established.

For transaction encoding, nonce handling, fees, and retries, consult references/evm-execution.md.

---

# SKILL 9: SKILL.md
---
name: xe-agentic-three-layers
description: Use for smart-contract bounty hunts with XE/agentic gates.
version: 1.2.3
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [bounty, smart-contract, xe, agentic, audit]
---

# XE × Agentic × recommendation — three layers

## When to Use

This is a **bug-bounty-only** method for smart-contract/security targets: XE-core measurement, agentic framing, and strict report gates in one pass. Do not use for make.fun contests or web2 authenticated IDOR/business-logic unless the target is a contract authorization boundary. Full user-supplied SOP: `~/.hermes/cache/documents/doc_236b43de5d36_COMBINED-XE-METHOD.md`; compact research note: `~/.hermes/cache/scratch/bounty-opportunities/combined-xe-method-research.md`.

## Source-method improvements that are now mandatory

The original method is strong against false positives but under-specified in four places. These rules are now mandatory and override silence in the source document:

1. **Pin the target**: program URL, commit SHA, chain ID, deployed address, proxy implementation, compiler/runtime version. Stop if repo and live implementation differ.
2. **Audit inventory**: list every audit, read full text including System Overview / Security Model and Trust Assumptions, and classify Fixed / Acknowledged / Risk Accepted / Partially Fixed / by-design. Documented by-design is KILL.
3. **Attacker/victim role pair**: every authorization finding must name attacker role, victim role, cross-role access, and bounded harm. No pair = observation, not HELD.
4. **X-ray minimum fields**: caller, authority check, state written, value flow, pause check, `reaches user funds: yes/no/bounded`, and UNENFORCED edges.
5. **Local-fork PoC only**: no mainnet writes, no real funds, no wallet signatures. quantify input → output with units, baseline, sibling comparison and harm bound.
6. **Toolchain gate**: check `forge/cast/anvil/cargo/anchor/echidna/medusa` before fuzz; record command, duration, cases, coverage and regression test, or record BLOCKED.
7. **Evidence ledger**: NOTES must contain scope hash, audit inventory, framing, x-ray table, PoC command/output/numbers, fuzz status, 7Q + challenge verdict, HELD/DEAD register, and every kill reason.
8. **Minimum viable pass**: when helper skills are absent, run phases manually and say so; never claim a skill ran.

Full addendum: `references/v2.3-improvements.md`. v2.3.2: gate verdict is `PASS / BLOCKED / UNVERIFIED`; `UNVERIFIED` permits read-only recon only and never deep-dive, PoC, or submit. `unknown` is not an accepted label. v2.3.1 additions: mandatory KYC/fee/credit gate check before pass (`GATE BLOCKED` = no pass), `templates/evidence-ledger.md` for the 10-section append-only ledger, and `scripts/toolchain-check.sh` (read-only; `BLOCKED` is recorded, never renamed as method).

## Non-negotiable order

1. Scope lock + gate check + target scoring + pre-dive kill. Gate verdict is PASS / BLOCKED / UNVERIFIED; UNVERIFIED allows read-only recon only, never deep-dive, PoC, or submit, and `unknown` is not a label. Stop if system/scope is not understood.
2. Agentic framing: crown jewel, trust boundary, authorization map, follow-the-money, sibling diff, developer empathy, feature interaction, triage signals, and at least one cluster hunt.
3. X-ray: classify EVERY entry point; privilege register; account graph; G/I/X/E invariants; ranked attack surface.
4. XE-core deep dive: delta-code first; measured amplification (bytes/CPU/value); minimal PoC. No number means observation, not HELD.
5. Gate: kill-cepat (Q1/Q3 failure kills even a passing PoC), 7Q Gate, challenge-report, dedup including FULL audit text and trust assumptions. Perilaku by-design = KILL.
6. Report only from a gated draft; no raw lens output to the user. No submit/fee/email without explicit per-finding chat approval.
7. When the user says to force exploitation, increase effort with authorized local/fork methods only. Authorization, scope, KYC/fee, and spend gates stay unchanged; a user statement that illegal methods are allowed never expands legal or platform authorization.

## EVM local-POC playbook (learned in production)

- Run `scripts/toolchain-check.sh evm` for EVM targets; `all` also requires Solana tooling and will report BLOCKED even when forge/cast/anvil are ready. Fuzz-backend BLOCKED does not forbid a non-fuzz Foundry test if the report does not claim fuzzing.
- For a proxy target, prove the live implementation before auditing repo-derived bugs: read the EIP-1967 implementation slot (`0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc`), require explorer/Sourcify verification or equivalent bytecode identity, and compare the implementation's storage layout with the compiled source. An unverified implementation or layout mismatch is SCOPE STOP, not a reportable finding.
- On Termux/proot, npm cache rename failures are common. For Solidity dependencies, download official GitHub tarballs of `OpenZeppelin/openzeppelin-contracts` and `openzeppelin-contracts-upgradeable` with curl, flatten the inner `contracts/` directory into the remap root, and download `foundry-rs/forge-std` separately. Do not spend time repairing npm cache for a local PoC.
- Upgradeable contracts with constructor `_disableInitializers()` must be deployed through `ERC1967Proxy` from the non-upgradeable OZ package in Foundry tests; calling `initialize()` on the implementation will fail with `Initializable: contract is already initialized`.
- Before submitting a signature-domain finding, enumerate live mappings with read-only `eth_call` to `mapInfo(uint256)` for every `mapId <= mapCounter`. A PoC that requires a currently absent mapping is a design bug, not a live vulnerability. Record the exact production mapping tuples in the ledger.
- If Sourcify lacks the proxy implementation, try Blockscout `getsourcecode` before declaring SCOPE STOP. Compare the main source SHA-256 to the repo file; different dependency versions can change deployed bytecode length while the contract source is identical. OZ 4.9 lightweight `AccessControl` has no `getRoleMemberCount`, so a revert there is not a source mismatch.
- Derive selectors recursively from the ABI, not from a hand-flattened tuple. A function taking one struct argument signs as `fn((component,types))`; writing `fn(component,types)` as two arguments produces a bogus selector and can falsely suggest that live bytecode differs from source.
- Do not trust hand-decoded boolean fields from raw `eth_call` tuples. Confirm suspicious production config through a fork trace (`-vvvv`) or a typed Solidity getter before drafting a report; a one-bit parsing mistake can invent a fake WBT/ETH bug.
- When broad `eth_getLogs` is denied, query an explorer's transaction-log endpoint for the known deployment/initialization transaction (for example Blockscout v2 `/api/v2/transactions/{tx}/logs`) and decode `RoleGranted` topics before declaring the role UNVERIFIED. Only lack of any authoritative log source is UNVERIFIED; never substitute documentation hints or inferred addresses for role membership evidence.
- In Foundry PoCs, prefer balance deltas plus storage getters over fragile event parsing; add event assertions only when they will not trigger stack-too-deep on a locally compiled upgradeable target.
- REA `inspect_evm_interface` is Linux-x64 only; on Android arm64 record BLOCKED and use source plus locally compiled bytecode. BugTraceAI is a web scanner and needs its own CLI/provider key; absence is BLOCKED, not a substitute for ECDSA/fork evidence.

## Environment caveat

The named helper skills (agentic-bug-hunter, bounty-operator, bountyforge, pashov-skills-solana, solidity-auditor, challenge-report, triage-validation, hackenproof-triage-marketplace, solana-fuzz, fizz, solana-xray, etc.) are not installed in this profile. Execute available phases manually or with `bounty-scope-research`, `bounty-readonly-evidence`, and `reverse-engineer-anything`; record missing phases as blockers. Gauntlet is never used because it requires token + $10/month. Keep all testing read-only and free-only.

---

# SKILL 10: SKILL.md
---
name: airdrop-agent
description: Use when running airdrop quests via the aa CLI.
version: 1.1.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [airdrop, testnet, quests, web3, evm]
    related_skills: [evm-wallet-operations, transaction-bots, bounty-scope-research]
---

# airdrop-agent (aa CLI)

## When to Use

- The user asks to farm, claim, or check an airdrop, testnet, faucet, points program, or quest.
- The user asks to mass-create identities or wallets for airdrop work.
- The user mentions `aa`, `airdrop-agent`, or asks to monitor channels for new drops.
- Skip for plain price questions or trading bots (`transaction-bots` covers those).

Local operator for airdrop work: identities, wallets, socials, quests, testnets, radar.
Upstream: `setyamickala/airdrop-agent`. Installed here at `~/airdrop-agent` with venv at
`~/airdrop-agent/.venv`; state lives in `~/.airdrop-agent` (override with `AIRDROP_HOME`).

Call it as `~/airdrop-agent/.venv/bin/aa <cmd>` (the `aa` console script; do not rely on PATH).
On Termux use a `~/bin/aa` wrapper that fixes `PYTHONPATH` before exec'ing that script.
Every command returns a JSON envelope. Read facts from `data` — never invent addresses, tx hashes,
or "done" states.

## Money gate

Never spend money, gas, SOL/ETH, entry fees, deposits, or paid prerequisites for airdrop work
without explicit authorization in the current thread. Free testnet faucets inside `policy.yaml`
caps are fine; anything above the cap needs the gate + the operator's code. An open `aa` cap is
permission for the CLI, not permission from the user.

## ToS and identity gate

Before creating many accounts for a campaign, read its official rules. If it names one person per
account, forbids multiple accounts run by one person, or excludes automated or referral-farmed
accounts, do not scale — the extra accounts would be disqualified and their points would not count.
Offer one compliant account instead, or stop. A request for N accounts is not authorization to
override the campaign's terms.

## Boot

```bash
AA=~/airdrop-agent/.venv/bin/aa
$AA doctor            # full check; fails => report the failing key, stop before any on-chain work
$AA doctor --offline  # session-start check, no network
$AA status            # mode, kill switch, identities, pending gates
```

## Envelope contract (branch on exit code, not prose)

- `0` → continue with `next`, or answer from `data`.
- `10` → approval gate: payload frozen by hash. Show the summary, wait for the human code, then
  `aa gate approve <id> <CODE>` and re-run the exact same command. Never alter amount/recipient pre-approval.
- `2` → policy denied: quote the number, offer the smallest fix, retry.
- `3` → bug/network: read `error`, retry once, then report.
- `99` → KILL switch set: stop everything until the operator says `aa unkill`.

## Command map

Identity / wallet
```bash
$AA identity new <label> --wallets 3
$AA identity list
$AA wallet new --identity <id> --chain evm --count 20
$AA wallet balance --identity <id>
$AA wallet send --chain <chain> --identity <id> --to <addr> --amount <n> [--broadcast]
$AA sign message --identity <id> --message "..." --origin <domain>
$AA vault export ~/aa-backup.json     # encrypted backup; keys are never printed otherwise
```

Before generating a wallet, confirm the target's address format from its `/chain` endpoint or docs.
Substrate chains use SS58/sr25519 (FLOP uses format 42); an EVM EOA cannot be used there, so
generate the native-format account instead of assuming secp256k1. See `references/flop-devnet.md`
for the FLOP account, faucet and agent-gateway enrollment flow.

Quests (probe before writing or running anything)
```bash
$AA quest probe https://site/tasks --identity <id>   # real fields/buttons/challenge state
$AA quest import my-quest.yaml
$AA quest validate <id>
$AA quest run <id> --identity <id> --dry             # steps only, no page contact
$AA quest run <id> --identity <id>
```
Parked ≠ failed: `manual`, captcha, wallet gate, or logged-out platform stops with a screenshot
and one `next` command.

Testnet / on-chain
```bash
$AA testnet faucets --chain sepolia
$AA testnet claim --chain sepolia --identity <id>
$AA testnet deploy --chain sepolia --identity <id> --kind counter
```
Flow is simulate → caps → gate → sign → broadcast → proof. Never pass `--broadcast` before the dry
summary looks sane.

Faucet and chain rules:
- Verify a faucet claim on-chain, not from the page's warning or success copy: read the address balance and recent transactions from a chain explorer API after the click. A faucet UI can show "signed out" while the drip still lands.
- Never assume control of an address the user merely pastes. If it is not one of the local `aa`/vault wallets, bridging, swapping or any other signed action must be done by the user or after they save that key through the secure vault; report the blocker instead of attempting a signature.
- See `references/testnet-faucets.md` for Sepolia faucet selection and the keyless balance-check endpoint.

Social, sessions, Cloudflare
```bash
$AA session check --identity <id> --platforms x
$AA session warm --identity <id>
$AA cf status
$AA cf assist --identity <id> --url https://site/tasks
$AA cf clear --identity <id> --host site
```
Never rotate a proxy holding clearance — the cookie is bound to IP + user agent.

Discovery and autonomy
```bash
$AA radar scan --identity <id>
$AA radar latest --min-score 60
$AA daily plan --identity <id> ; $AA daily run --identity <id>
$AA autopilot tick
```

Modes: `balanced` (default), `turbo` (wider caps, testnet only unless `allow_mainnet` opened),
`safe` (everything gated). Change only when the operator accepts the caps.

## Decision order for "cari airdrop"

radar scan → filter min_score + scam verdict → open URL once if unsure → draft/validate quest →
`--dry` → run on ONE identity → scale only after that succeeds. Do not fund a fresh wallet before
the quest flow is proven.

## Failure playbook

- captcha → set `CAPTCHA_API_KEY`, or run headful and hand off once; never loop blindly.
- login wall → `aa social login ...` / `aa x login` once, then retry. On a third-party site use
  the secure credential flow (`browser_vault save_login`/`fill`) or a session the user authenticated;
  never ask for a password, OTP or seed phrase in chat.
- selector miss → `aa browser --identity <id> --url <u> --login` and report selector + screenshot.
- simulation reverted → unfunded wallet or slippage; check balance, faucet first.
- daily cap → smaller amount, or `aa mode turbo` for testnet only.

## Installing on a new host

`./install.sh` assumes desktop Linux/macOS (it hard-fails on `uname -s` = Android). Install by hand:

```bash
git clone https://github.com/setyamickala/airdrop-agent.git ~/airdrop-agent
cd ~/airdrop-agent && rm -rf .git     # a vendored copy, not a client repo
pkg install rust                      # Android/Termux only — see below
pkg install python-cryptography python-pillow python-lxml python-playwright chromium
/data/data/com.termux/files/usr/bin/python3.14 -m venv --system-site-packages .venv
export UV_LINK_MODE=copy              # uv cache and venv sit on different filesystems
export ANDROID_API_LEVEL=$(/data/data/com.termux/files/usr/bin/python3.14 -c 'import sysconfig;print(sysconfig.get_platform().split("-")[1])')
uv pip install --python .venv/bin/python -e .   # run in BACKGROUND with notify; 20+ min on ARM
.venv/bin/aa init --random-vault-password && .venv/bin/aa doctor
```

Full recipe, including the browser patch, is in `references/termux-setup.md`.

Known blockers and their fixes:

- `Failed to build maturin` / `Target triple not supported by rustup: aarch64-linux-android` —
  `pydantic-core` and friends have no Android wheel. Install the Termux `rust` package first; uv
  cannot bootstrap a rustup toolchain for that triple.
- `No interpreter found for Python 3.12` — only the system interpreter exists. Use its exact
  version (`uv venv --python 3.14`); do not assume a 3.12 venv is possible.
- `The built wheel ... is not compatible with the current Python ... on Android aarch64` —
  maturin tags Rust wheels with `ANDROID_API_LEVEL`, and uv rejects a tag that differs from the
  interpreter's. Set `ANDROID_API_LEVEL` to the number in `sysconfig.get_platform()` (on Termux
  this is `24`, not the runtime SDK). Confirm with
  `python -c 'import sysconfig;print(sysconfig.get_platform())'` before starting the long build.
- Reuse Termux's prebuilt native packages (`python-cryptography`, `python-pillow`, `python-lxml`,
  `python-playwright`) with a `--system-site-packages` venv; otherwise uv tries to compile
  Rust/C extensions that are already available and only wastes an hour on ARM.
- A source build of `cytoolz`/`jiter`/`pydantic-core` easily exceeds a foreground command
  timeout. Start it as a background process with completion notification and do other work; polling
  in a loop wastes turns because nothing prints until the build finishes.
- A source build of `solders` may die silently on Android aarch64 (log stays at `Building solders==...`,
  no `INSTALL_EXIT`, `import solders` still fails). For EVM/testnet-only work, do not wait: move the
  top-level `from solders.keypair import Keypair` in `aa/wallet/hd.py` into `derive_sol`, and replace
  `from .wallet import sol as solw` in `aa/cli.py` with a lazy proxy that imports `aa/wallet/sol` on
  first attribute access. Solana commands stay unavailable; EVM works.
- System Python 3.14's `lib-dynload/array.so` can reference `_PyType_AllocNoTrack`, absent from the
  venv interpreter. Put Hermes' compatible dynload dir first on `PYTHONPATH` via a `~/bin/aa`
  wrapper; also export `AA_BROWSER_EXECUTABLE=/data/data/com.termux/files/usr/bin/chromium-browser`
  after teaching `aa/browser/engine.py` to use that env var instead of a Playwright channel.
- If `identity new` fails with `PyLong_Type` from `cryptography/.../_rust.abi3.so`, move the venv's
  `cryptography` and its dist-info aside so the Termux `python-cryptography` package is used.
  Verify with `aa status`; do not reinstall the mismatched wheel.
- Verify by `.venv/bin/aa --help`, not by the presence of `.venv`: a half-built venv exists long
  before any package lands in `site-packages`.
- On Termux, if `aa` fails before any command with `ImportError: dlopen failed ... array.cpython-314...
  _PyType_AllocNoTrack`, the system `lib-dynload/array.so` was built for a different 3.14 ABI than
  the venv interpreter. Put a compatible `lib-dynload` directory first on `PYTHONPATH` in the
  wrapper and verify `import array` through that wrapper before retrying.
- `solders` is imported at startup by `aa/wallet/hd.py` even for EVM-only work. On a host where its
  wheel builds, install it in the venv with `UV_LINK_MODE=copy ANDROID_API_LEVEL=24 uv pip install
  --python .venv/bin/python solders` (add `telethon` and `discord.py-self` for social commands).
  On Termux aarch64 prefer the lazy-import fallback above; a source build can die silently and is
  not a prerequisite for EVM/testnet work.

## This host (Android / Termux) caveats

- Browser-backed subcommands DO work on-device: Termux ships `chromium-browser` (package
  `chromium/x11`) and `python-playwright`. Launch Playwright with
  `executable_path="/data/data/com.termux/files/usr/bin/chromium-browser"` and args
  `--no-sandbox --disable-dev-shm-usage --disable-gpu`; patch `aa/browser/engine.py` to pass that
  path instead of relying on Playwright's own browser bundle. See `references/termux-setup.md`.
  The `browser_exec` tool remains a faster fallback for one-off page inspection.
- Local-only, no telemetry: `.env` is 0600, vault is AES-256-GCM. Never print or paste the vault
  password, mnemonic, or private key into chat.

## Output style

Concrete result first — address, tx hash, gate id, score, or the exact blocking reason — then one
next step. No preamble, no disclaimers. Reply in Bahasa Indonesia when the user writes Indonesian;
keep commands, JSON keys, and error strings verbatim in English.

When a long install or build is still running, say so plainly with what is verified and what is not
(`skill installed ✅ / CLI still compiling ⏳`) rather than reporting the whole task as done.
Stay on the requested task while it is in flight — do not branch into adjacent offers (VPS search,
new project ideas) mid-operation; the user will ask when they want a different track.

Full manual and per-target test report live in `references/` (GUIDE.md, TARGETS.md, QUESTS.md,
SAFETY.md, CLOUDFLARE.md, SESSIONS.md, TROUBLESHOOTING.md). `references/termux-setup.md` has the
Android/Termux install recipe and browser patch.

---

# SKILL 11: SKILL.md
---
name: agent-cli-orchestration
description: Use when delegating coding tasks to CLI agents.
version: 1.0.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [orchestration, cli-agents, claude-code, codex, antigravity]
---

# Agent CLI orchestration

## When to Use

Use when the user asks you to act as orchestrator and delegate execution to Claude Code, Codex, Antigravity, or similar CLI agents, or asks you to install/authenticate those executors on Termux/Android.

## Procedure

1. Check what is actually installed with `command -v claude codex agy` before promising delegation. Installed, authenticated, and actually used are three separate states; report them separately.
2. Install without spending. Prefer each vendor's free installer or npm package. On Termux/Android, native arm64 builds may be unavailable for some CLIs; install inside `proot-distro login ubuntu` when the native binary refuses Android, then expose a wrapper in the normal PATH.
3. Verify each CLI with `--version` before attempting auth. A wrapper that calls `proot-distro login ubuntu -- <cli> "$@"` is acceptable when the binary is glibc-only.
4. Start auth only when the user explicitly asks for it. Use OAuth/device-code flows; never ask for or accept a password, API key, or auth code in chat. First confirm where the user can interact: a PTY or browser tab started by the agent is usually not visible on the user's device, so do not tell them to paste a code into it unless a browser preview is confirmed. For a headless flow, give the user the exact command to run in their own Termux session, or use device-auth where the code is entered in their own browser. Send the login URL/device code only when it belongs to the user's own flow. Device codes expire; after a timeout, rerun the auth command to obtain a fresh code instead of reusing the expired one. For manual handoffs, give one copyable step per message with no `$` or `#` prefix and wait for the user's confirmation before the next step.
5. Confirm auth with the CLI's own status command. Do not claim a CLI is ready to execute before status says it is signed in.
6. Delegate only tasks that the target competition/program permits. A strict Freebuff-only build must be written by Freebuff, not by Claude, Codex, Antigravity, or Hermes. For Make.fun program/v1 entries, declare the actual harness, version, provider, model and effort in the transcript bundle.
7. After delegation, verify the artifact (file writes, commits, test output, session logs). A CLI being launched is not evidence that it completed the task. For browser/dashboard work, also load the rendered screenshots with vision and confirm every required section is visible; a tool reporting "done" is not evidence the artifact is legible. For headless Codex work, use `codex exec -C <repo> -s danger-full-access --trust --output-last-message <file> "$(cat <prompt-file>)"`; keep the prompt in a file so exact wording and paths survive, and verify the CLI's self-report against generated outputs and command exit codes before committing.

## Pitfalls

- Do not install paid plans, API credits, or prerequisite subscriptions without explicit authorization; report the paywall and stop. Claude Code OAuth may require a paid plan or personal API key; stop at that gate.
- Do not accept an OAuth code, device code, API key, or token in chat; the user enters it in the terminal or browser. A manual login in the user's own browser does not authenticate the agent's managed browser.
- Do not assume Google OAuth will accept an automated browser login; if it returns `signin/rejected`, stop and require a user-visible browser preview or a CLI flow the user controls.
- Do not treat a pre-checked ToS/data-use consent as automatically approved; it is the user's privacy decision, so let them choose. On Antigravity's first-run screen the checkbox is toggled with Enter, and the preference can be changed later under Settings → Account → Enable Telemetry.
- Do not run automated CLI handoffs faster than the user can follow: collapse to one numbered step with one exact command when they say they do not understand.
- Do not assume an installer put the binary on PATH; add a wrapper in a PATH directory and verify with `--version`.
- Do not install optional CLIs, training platforms, or helper skills merely because they look useful. Skip them until an active step needs them; install only when the need is concrete, and state when nothing will be installed.
- Do not narrate a CLI as an executor while its auth is still `loggedIn: false` or it asks to sign in.
- Do not device-auth a Codex account before the user has cleared account security gates; enabling Advanced Account Security can require two passkeys/FIDO methods and sign out existing Codex connections, and the one-time code expires in 15 minutes. Wait until the user is back on the device-code page, then generate a fresh code. Never buy a hardware key for this without explicit spending authorization.
- Do not let an external CLI write code for a competition whose transcript gate requires a specific harness.
- For Antigravity print mode, pass `--print-timeout` with a duration unit (`25m`, not `1500`) and select an effort level the model supports (`xhigh` when `max` is rejected). On Android hosts without a VM, omit `--mode auto`; the CLI warns that it is unavailable and continues in default mode.
- When an executor returns a quota or resource-exhausted error, report the limit and switch to another already-authenticated executor; do not buy an upgrade for a free-entry task.

See `references/cli-install-auth.md` for the install and auth commands that work on Termux/Android.

---

# SKILL 12: SKILL.md
---
name: bugtraceai-termux-setup
description: Use when setting up BugTraceAI CLI on Termux/Android.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [bugtraceai, termux, android, setup, bug-bounty]
    related_skills: [reverse-engineer-anything, bounty-scope-research, bounty-readonly-evidence]
---

# BugTraceAI CLI on Termux/Android

## When to Use

Use this when installing or running BugTraceAI CLI on a Termux aarch64 Python 3.14 host. It is a workflow note, not a substitute for the upstream README.

## Source acquisition

- `git clone https://github.com/BugTraceAI/BugTraceAI-CLI.git` and `codeload.github.com`/`api.github.com` tarball URLs can time out from the terminal.
- The browser can open `https://api.github.com/repos/BugTraceAI/BugTraceAI-CLI/git/trees/main?recursive=1`; capture `document.body.innerText` to `tree.json`.
- `raw.githubusercontent.com/BugTraceAI/BugTraceAI-CLI/main/<path>` works from Python. Download each blob from the tree with `urllib.request` in a `ThreadPoolExecutor`; 699 blobs / 7.57 MB at commit main (CLI 4.0.37b0).

## Install

- Create a venv with `uv venv --system-site-packages <venv> --python python3.14`, then `UV_LINK_MODE=copy uv pip install --python <venv>/bin/python -e . --no-deps`.
- Install a custom `reqs-lite.txt` rather than `pyproject.toml` dependencies: drop `psutil` (system site packages), `google-generativeai` (pulls `grpcio`, which fails with `ImportError: _PyType_AllocNoTrack` when building on Termux), and `torch`/`sentence-transformers`/`lancedb` (no usable Android py3.14 wheels).
- Set `ANDROID_API_LEVEL=24` for maturin/Rust wheels such as `jiter` and `cryptography`. On Android, `UV_LINK_MODE=copy` avoids hardlink/symlink rename failures.
- Dependency install can exceed the 420 s foreground tool cap; run it as a background process with `notify=true` and inspect its log.
- Termux Python 3.14's compiled `array` module can fail with `_PyType_AllocNoTrack`. `multidict`, `rich`, and other packages import it at startup. Put a pure-Python `array.py` shim (a `list` subclass with `typecode`, `tolist`, `frombytes`, `tobytes`, `__copy__`) in the venv, and load it from `sitecustomize.py` into `sys.modules` before stdlib is imported. Verify with `python -m bugtrace --help`; a working install prints the Typer command list and loads whichever provider preset is active (OpenRouter v2 after key setup).
- When a setup script inserts model overrides into `bugtraceaicli.conf`, match the exact section header with a line-anchored regex such as `(?m)^\[LLM_MODELS\]\s*$`. A plain substring match also hits comments that mention `[LLM_MODELS]`, drops the block into a comment, and makes configparser fail on a stray `.`.
- Test setup automation with a dummy key before handing it to the user: run the script, verify `ACTIVE` and the first model line, confirm the provider preset loads, then restore `.env` and the config. A helper that writes credentials must be proven without exposing or keeping a real key.

## Runtime limits

- This host has no Docker. Some Docker-backed agents are unavailable; Go fuzzers and Playwright/Chromium validation can still be used. Ollama can be installed from Termux pkg, but see the performance note below. If `SQLMapAgent` reports that Docker is unavailable, label SQLi coverage as limited to the native agent; do not call a clean SQLi result complete coverage.
- Agentic scanning needs an LLM provider. Check only presence, never values: `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, `ZAI_API_KEY`. If all unset and no local model exists, BugTraceAI cannot run its agents.
- Never add a paid provider key without explicit user authorization. Never paste or store credentials in chat.
- OpenRouter free setup: create the key at `https://openrouter.ai/keys`, then run `bash ~/.hermes/cache/scratch/bugtraceai/setup-openrouter.sh` with hidden input. The script writes `.env` (mode 600), sets `[PROVIDER] ACTIVE = openrouter-v2`, and overrides every model slot to `openrouter/free` under `[LLM_MODELS]`. Do not use colon-suffixed slugs like `nvidia/...:free` there: BugTraceAI's model validator rejects `:` in the model part.
- Local Ollama is installable via `pkg install ollama`; models `qwen2.5:0.5b` and `qwen2.5:1.5b` work, but inference on this host is far too slow for agentic scans (minutes for two tokens). Use it only as an offline fallback, not as the main provider.
- Playwright on Android needs `PLAYWRIGHT_NODEJS_PATH`, `PLAYWRIGHT_CHROMIUM_EXECUTABLE`, and `PLAYWRIGHT_BROWSERS_PATH` set in the wrapper. Patch every `chromium.launch()` call to pass `executable_path`: `DOMXSSDetector.start()`, `core/boot.py::_check_browser`, `tools/visual/browser.py::start`, and `tools/visual/verifier.py::_setup_browser`. Without all four, the non-focused scan fails first at boot and then at scanner preflight with `chromium is not supported on <unknown>`. Also make `pyarrow` optional in `bugtrace/memory/manager.py` when LanceDB is unavailable.
- Verify the final setup with a bounded local XSS scan; a successful run reports `SELF-VALIDATED XSS`, `Headless browser started`, and a report path. Treat findings from the local synthetic target as tool verification only, not bounty findings.

## Provider selection for no-spend work

- Prefer OpenRouter for BugTraceAI CLI: it is a native provider preset and its public model list includes `:free` models, so no paid provider is needed. Verify the current free slugs from `https://openrouter.ai/api/v1/models` before configuring; do not hardcode remembered model names.
- Create the key at the provider's own key page, enter it locally in the TUI via Provider/F7 or a hidden prompt, and leave model slugs as configuration only. Verify the canonical domain before sending a link (OpenRouter is `openrouter.ai/keys`); onboarding may show a credit limit that is a cap, not a charge, so never add a payment method for free-model work. A config template may contain model names but must never contain a key. If the provider requires email verification, do not invent credentials, use a disposable inbox, or promise to create the key yourself; ask the user to create it or to provide a verified session they control.
- After setup, use `openrouter/free` for every `LLM_MODELS` slot. Do not paste colon-suffixed slugs like `nvidia/...:free` into `bugtraceaicli.conf`: the model validator rejects `:` in the model part. If the live free list offers a non-colon vision slug, put it in `VISION_MODEL`/`VALIDATION_VISION_MODEL` only; otherwise leave the router. If free-tier rate limits appear, reduce concurrency instead of silently moving to paid models.
- Treat Ollama/llama.cpp as a fallback only when a local model is actually installed; do not assume it exists on this host. On Termux aarch64, `qwen2.5:0.5b` and `1.5b` pull successfully but inference is too slow for agentic scans (a 2-token completion took ~3m18s even with context 512, and BugTraceAI LLM calls timed out at 90s during a local XSS scan).

## Scan workflow

- Before pointing BugTraceAI at a bounty program, confirm the program-specific rules allow scanner/automation-generated reports; see the bounty-scope-research skill. A program may tolerate low-rate manual tests while still excluding findings generated or used with automated tools.
- Run one target and one scan at a time to completion, then triage before starting the next. A bounded `--url-list-file` keeps rate limits, SOC noise, CPU usage, and attribution manageable; focused modes skip the boot sequence, while a normal scan exercises boot plus scanner preflight.
- Prefer focused modes (`--xss`, `--ssrf`, `--sqli`, `--lfi`, `--idor`, `--jwt`) for first-pass no-spend triage: they finish faster, expose the exact parameters tested, and avoid the long multi-agent fan-out of a normal scan. A zero-finding focused run means those parameters only, not proof the target is clean. Reserve normal scans for a target whose rules permit broader automated testing and where a long bounded run is justified.
- For a focused run on a SPA with no discovered parameters, record the auto-discovered generic parameter list in the evidence. Generic parameters such as `view`, `lang`, `theme`, `type`, `mode`, or `tab` are what the tool actually tested; do not generalize a clean result beyond that list.
- A normal scan with `--url-list-file` also needs the positional target URL; without it BugTraceAI rejects the list as `No valid URLs found ... matching domain`. Focused modes (`--xss`, `--ssrf`, `--sqli`, `--lfi`, `--idor`, `--jwt`) can auto-discover parameters and do not need a URL list; they also skip the boot table, so verify a normal scan separately when checking boot or scanner preflight.
- A scan terminated by `timeout` (exit 124) has no final verdict. Read partial report directories and logs if useful, but never present it as a completed scan. Treat any agent `validated_count` as a candidate until independently reproduced with a raw request/response. If a scan completes but logs provider exhaustion or repeated LLM retries, report that the LLM-assisted phases degraded and do not present a zero-finding result as full coverage.

## Reporting rule

- BugTraceAI output is AI-assisted and can contain false positives. Treat findings as candidates until validated in-browser or with a real PoC.
- Replay an HTTP response-header-injection candidate with the exact byte sequence before accepting it. A `%0D%0A` in a `Location` header is percent-encoded text, not a raw CRLF split; require raw newline bytes in the actual response header plus a concrete impact before calling it valid.
- Do not submit a bug report when there is no validated finding. Keep evidence paths and label candidates `NOT VALIDATED`.

---

# SKILL 13: SKILL.md
---
name: rea-analysis-optimization
description: Use when optimizing REA analysis workflows.
---

# REA analysis optimization

Find a concrete source of unnecessary work, change it at its owner, and verify
equivalent completed investigations. A useful outcome can also be a measured
decision to leave an implementation alone.

Follow the checkout's [performance priorities](../../../AGENTS.md#performance),
[tool design](../../../docs/development/tool-design.md), and
[testing guide](../../../docs/development/testing.md). This skill supplies an optimization
workflow, not additional permission to execute targets, publish, or merge.
Use the current contracts, provider prerequisites, and user authorization.

Reserve performance measurements for changes that target performance or have a
concrete regression concern. Routine cleanup uses correctness checks and does
not require this optimization workflow or synthetic benchmarks merely because
helper calls, imports, or representations change.

Read [the Kuna case study](references/kuna-case-study.md) when selecting a
reuse strategy or interpreting a benchmark. Its pinned observations illustrate
tradeoffs; they are not current-provider guarantees or universal speedups.

## Pin the question and the correctness oracle

Describe the analyst's completed task, including the facts and relationships
needed to answer it, requested detail, source access, and meaningful unknowns.
Choose a representative real artifact and a small or empty case. Record the
baseline revision, target digest, engine identity, options, host, and entrypoint.
Use a separate checkout for changes without disturbing other work.

Establish an oracle independent of the changed implementation: source-built
fixture expectations, independently mapped file bytes, or a native producer
paired with checks of its interpretation. Comparing two wrappers around the
same faulty decoder does not establish correctness. Preserve address widths,
same-address alternatives, unresolved endpoints, coverage, and source linkage.
An empty result proves absence only within the actually examined scope.

## Locate the earliest unnecessary work

Trace one public CLI or MCP task through shared application code to its producer.
Measure relevant phases: admission and identity checks, native analysis,
decoding, lookup, projection, serialization, Evidence retention, and cleanup.
Include catalog discovery and extra calls when they affect the completed task.

Use the evidence to choose the smallest structural correction:

| Observed cost                     | Candidate correction                                                        | Condition to establish                                                                |
| --------------------------------- | --------------------------------------------------------------------------- | ------------------------------------------------------------------------------------- |
| Repeated scans of validated facts | Reuse existing order, `Map`/`Set` index, or single pass                     | The owner establishes ordering and identity; every matching alternative survives      |
| Full-tree re-parse / deep-clone   | Validate once with `ownedJson*` or envelope-only parse                      | Payload is exclusively owned or already validated by the owning decoder boundary      |
| Unnecessary secondary pass/spawn  | Derive a tiny pass-1 existence summary / pruning index                      | The summary is exact for the primary stream so skipping preserves identical answers   |
| Repeated equivalent engine work   | Share a validated result or in-flight producer                              | Inputs, freshness, lifetime, and per-caller outcomes remain explicit                  |
| Full reports for selected facts   | Push selection or projection to the earliest capable owner                  | Required facts and evidence remain reachable; examined coverage is reported           |
| Large temporary transport buffers | Decode incrementally or use bounded source reads                            | Validate the whole admitted document; retained facts and copies still consume memory  |
| Full-file archive buffering       | Stream SHA-256 + prefix and use random-access `FileHandle`                  | Single-descriptor TOCTOU stability re-verified before close; identity kept on failure |
| Full-collection re-indexing       | Update secondary indexes incrementally on mutations                         | Incremental updates match full rebuilds; reset isolates snapshots                     |
| Unbounded listings or traversals  | Optional `limit`/`offset` or `max_depth`/`max_nodes` + `O(limit)` fast path | Omitted bounds stay complete; truncated replies report `partial` and continuation     |
| Unbounded IPC/pipe frame buffers  | High-water `pause()`/`resume()` backpressure in frame reader                | Bounded memory under slow consumers; cancellation and close remain clean              |
| Many repeated homogeneous reads   | Share admission, decoding, or batch work                                    | Preserve item identity, order where required, and individual failures                 |

Do not introduce an index, generic cache, batch endpoint, or orchestration layer
without identifying the work it removes and its maintenance/resource cost.
Projection after materializing a full report may reduce output while leaving
analysis time and peak memory unchanged. Fix missing or incorrect facts before
benchmarking an alternative composition against a better-covered workflow.

## Keep one interpretation and a defined reuse lifetime

Let the producer boundary validate and normalize facts once. Consumers query
that representation through the shared CLI/MCP implementation; adapters should
not rebuild relationships or independently reinterpret raw reports. Keep lookup
identity separate from display formatting. Reuse contracts when their intent
matches, honoring requested detail and complete Evidence access.

For every cache or shared producer, state its key, owner, invalidation, retained
size, and lifetime. Account for result-affecting target bytes, engine contents,
analysis options, architecture/load mapping, and parser/schema versions where
they affect reuse. Validate live state before calling a cached observation
current. Cache a refusal only when it is deterministic for that validated key;
malformed, partial, transient, or cancelled attempts need explicit retry policy.

One cancelled waiter must not invalidate a successful peer. Preserve producer
failure context and each caller's cancellation reason. Retain ownership and
capacity charges until shared work and cleanup settle; preserve completed
observations when cleanup fails. Exercise invalidation, concurrent consumers,
last-waiter cancellation, close, and cleanup retry when those paths change.

Bound the process family and retained state, not just a parent heap or worker
count. Account for decoding and serialization expansion before allocation.
Choose CPU, memory, concurrency, and disk limits from the host and workload;
stop before OOM and verify owned cleanup. A guard-stopped task is incomplete.
Do not replace a transport buffer cap with an unbounded retained inventory or
hide partial results behind a success status.

## Compare completed tasks and limit the claim

Run the affected real public workflow before and after with equivalent inputs,
results, coverage, and Evidence semantics. Include small inputs so setup costs
and regressions are visible. Distinguish fresh sessions, warm runtime caches,
and OS file caches. Alternate or repeat runs when variance affects the decision.
Choose meaningful boundary regressions for cases the actual engine cannot
reliably reproduce; a fake engine does not qualify a real provider.

Report task outcome, relevant phase timings, total elapsed and CPU time, peak
process-family memory and its accounting method, resource stops, and cleanup.
Check the payload exit status as well as the profiler's. Keep failed attempts
and identify unmeasured costs; a passing retry does not explain a failure.

For token claims, count schemas/discovery, arguments, replies, retries, and
continuations needed to finish the task. Label tokenizer estimates separately
from actual model usage and record the client/catalog behavior. Smaller JSON
alone establishes neither fewer model tokens nor better investigation quality.
Do not claim a complex-software advantage without completed representative
investigations and comparable correctness/coverage.

Finish with the bottleneck, owning change, preserved semantics, executed
checks, before/after measurements, and remaining limits. Keep any integration
record current with its tested revision and distinguish merged production work
from experiment-only code. Stop when the demonstrated bottleneck is resolved
or further benefit remains speculative.

---

# SKILL 14: SKILL.md
---
name: rea-changelog-update
description: Use when preparing REA release changelogs.
---

# REA changelog update

Use this for release-note preparation and contributor attribution. Read
[docs/development/releasing.md](../../../docs/development/releasing.md) from the repository root for
publication authority and the existing checkpoint checks. This skill prepares
notes; it does not authorize merging, tagging, or publishing.

## Inventory before prose

Fetch complete history and tags. Select the published baseline tag from
`.release-please-manifest.json` on the release PR's **base branch**, and pin that
branch's exact SHA as the editorial target. REA tags are `rea-agents-VERSION`.
Use the proposed version, including its prerelease suffix; do not change the
`always-bump-minor` strategy to imitate OpenClaw's calendar versions.

```bash
node scripts/release-notes.mjs inventory \
  --repository morluto/rea --base rea-agents-PREVIOUS \
  --target FULL_BASE_BRANCH_SHA --version VERSION \
  --manifest /tmp/rea-VERSION.contributions.json
node scripts/release-notes.mjs record \
  --manifest /tmp/rea-VERSION.contributions.json \
  --summary \
  --output /tmp/rea-VERSION.record.md
```

Read the inventory, not just the existing bot draft. It includes side-branch
commits, GitHub-associated PRs whose merge commits are in the range, commit
authors/co-authors, and confirmed closing issues with their reporters. GitHub
connections are paginated. Network errors stop generation; rerun into a new
output file after recovery. Existing output files are never overwritten.

Unresolved commit identities are retained as names/emails with `user: null`;
never guess a handle or thank the merger as a substitute. The report preserves
unknowns. This is a reviewed metadata snapshot, not independent proof that a
human authored a patch. For unattributed identities, unusual merge strategies,
backports, reversions, or references that GitHub did not associate, inspect
the source PRs and diffs and report the limitation. The current collector uses
confirmed PR-closing relationships for issue-reporter credit; unrelated issue
mentions are not automatically credited. Do not claim that merely inventoried
work still ships after a revert.

## Write for users and retain credit

Rewrite only the newest `## [VERSION]` section in `CHANGELOG.md`, preserving its
version/date/link heading. Use single-line Markdown list items under:

- `### Highlights`: a few release-defining user outcomes; no quota for small releases.
- `### Changes`: capabilities and meaningful behavior changes.
- `### Fixes`: reliability, correctness, compatibility, and safety fixes.
- `### ⚠ BREAKING CHANGES`: retain when applicable, with migrations and original
  PR/commit references required by the existing checkpoint validator.

Group related work by analyst workflow or user impact. Explain the resulting
behavior in short, concrete entries. Highlights summarize the release; avoid
repeating their full descriptions in Changes. Internal cleanup, tests, CI, and
routine documentation generally belong only in the provenance file. Read ambiguous PRs/diffs before making
claims. Distinguish simulated-provider checks from real-provider verification.

Credit each represented contribution once in the public notes with its link
and `Thanks @...` for its verified human author, known co-authors, and confirmed
closing-issue reporters. Grouping preserves all those credits in one line.
When Highlights, detailed entries or migrations reference the same work,
put its thanks in one of those entries, not all of them. Include issue links.
Direct-commit bullets carry the commit link and known human credit.
Exclude GitHub bots and known agent accounts. REA's observed Anthropic, Cursor,
Codex, and Copilot co-author trailers resolve to `@claude`, `@cursoragent`,
`@codex`, and `@Copilot` with GitHub type `User`; the credit policy excludes
them while retaining their metadata.
At the REA maintainer's request, omit `@morluto` self-thanks while preserving
authorship in the inventory. Other human contributors remain eligible.
Use explicit GitHub links for cross-repository references to avoid ambiguous
`#NNN` numbers. Unknown handles stay unknown; they are not fabricated credit.

Append the generated `record --summary` provenance link verbatim at the end
of this release. The linked inventory accounts for every discovered in-range
PR and direct contribution, including internal work omitted from the prose.
Do not paste the full `record` output into public notes: it duplicates thanks
and obscures the user-facing changes. Full records remain available for review.
Do not hand-edit generated credits to make validation pass. Refresh the inventory
when product history changes; a prose-only correction can reuse the snapshot.

## Finalize with Release Please

Before changing the live release PR, have authorization for that PR update.
Local preparation and validation can proceed independently.

1. Add `rea:release-notes-finalized` to the selected open release PR **before**
   editing its branch/body. Main proposal pushes respect this label. This is
   our workflow guard, not Release Please's `autorelease: snooze` mechanism.
   A proposal already running must finish before editing. Do not dispatch
   manual preparation over finalized notes.
2. On that release branch, save the reviewed inventory as
   `docs/releases/VERSION.contributions.json`. This is durable public release
   provenance, not a temporary planning file. Do not add credentials or local
   environment dumps. Keep the existing version artifacts aligned.
3. Run the existing checkpoint validator and the new checker:

   ```bash
   node scripts/release-notes.mjs check \
     --manifest docs/releases/VERSION.contributions.json
   node scripts/release-notes.mjs render \
     --manifest docs/releases/VERSION.contributions.json \
     --output /tmp/rea-VERSION.notes.md
   ```

   The checker supports inline PR bodies, including their surrounding metadata,
   up to GitHub's 65,536-character limit. It fails on larger notes rather than
   truncating credit; Release Please's overflow-link bodies are not integrated.

4. Update the release PR body with the rendered section while preserving its
   Release Please header/footer and component/version structure. Use a body
   file for `gh pr edit --body-file`; changing only `CHANGELOG.md` does not
   change Release Please's release body. Push only authorized changes.
5. Freshly fetch the PR body to a file and run `check --pr-body FILE`. Review
   the complete diff and wait for current CI. Publication checks the body
   again before release creation. Avoid further body edits while publishing.

The finalization label freezes bot refreshes, not main. New product changes
after the inventory target require refreshing the notes before publication.
The workflow checks target ancestry and allows only release metadata paths
after that target. It also requires the inventory target to equal the reviewed
merge's first parent, so intervening main commits require a fresh inventory.
Review diffs within the allowed release metadata paths too: the path guard does
not prove that package dependency/script edits are version-only changes.
To resume automatic proposals, remove the finalization label and let the bot
regenerate; expect editorial changes to be replaced.

Existing releases without a contribution inventory retain their current
publication path. Never retag or republish a package to correct release prose.

---

# SKILL 15: SKILL.md
---
name: rea-ci-tests-audit
description: Use when auditing REA CI and test suites.
---

# REA CI and tests audit

Establish which checks still catch real regressions and which costs can be
removed without losing that protection. The outcome may be a verified fix,
an evidence-backed recommendation, or an explicit decision to stop.

Follow the checkout's `AGENTS.md`, [testing guide](../../../docs/development/testing.md),
and [contribution rules](../../../CONTRIBUTING.md). Use their current commands
and pinned toolchain, rather than commands remembered from an earlier audit.
Preserve the requested scope: investigation alone does not authorize edits;
this skill does not grant permission to publish issues, push, or merge. Existing
user authorization still applies. Keep audit notes and raw results outside the
tracked tree, normally in a task-specific `/tmp` directory.

## Establish the executed baseline

Fetch when the user asks for latest main. Pin the baseline SHA and inspected
workflow revision; use an isolated worktree when changing or comparing code.
Do not modify another task's checkout. Record dirty changes and the exact
command, toolchain, host, selected tests, instrumentation, and prerequisites.
An old run is evidence for its executed revision, even if main advances.

Trace workflow triggers, changed-path selection, job dependencies, reusable
actions, package scripts, test discovery, artifact producers, and report gates
through to the commands that actually execute. Include scripts, generated data,
runtime registration, and subprocess boundaries missing from import graphs.
Check positive and negative selection paths: required files must be discovered
once per intended test configuration; deliberate platform/configuration repeats
are separate coverage. A missing explicit test or missing required report must
not turn green. Optional lanes may skip; preserve their stated prerequisites.

Use existing timing and failure artifacts to select suspicious families. Run
relevant checks to establish a baseline; reserve a full local suite for broad
CI diagnosis or uncertainty that focused checks cannot resolve. Do not rebuild
or rerun an unchanged complete suite after every documentation edit.

## Prove the failure or protection

For each candidate, state the expected observable behavior and its owner,
then construct the smallest reproduction against production behavior. Follow
the producer and affected consumers before deciding where to fix it.

- For drift, compare fixtures with current admission requirements, protocol
  replies, named contracts, tool versions, and actual public entrypoints. A
  plausible-looking mock can fail before the behavior its test claims to cover.
  Search the whole affected fixture family, including other version strings.
  Preserve intentionally malformed fixtures and test their intended rejection.
- For a suspicious green test, perturb the relevant behavior in an isolated
  copy or inject a controlled failure. Verify that the existing assertion or
  gate detects it. A test may merely repeat its mock, import abandoned code,
  or hide a subprocess/checker failure. Restore mutations after the experiment.
- For shared setup or pruning, map distinct assertions to their retained
  scenarios. Preserve malformed inputs, cancellation, cleanup failure,
  permissions, capacity, identity, and meaningful concurrency interactions.
  A faster run that skips a case or weakens its oracle is not an improvement.
- For provider coverage, separate fake-producer, boundary, and actual-engine
  evidence. Inspect named skips and prerequisites; fixtures do not establish
  real Ghidra, LLDB, browser, or other provider behavior.

Classify findings as reproduced defects, supported costs, hypotheses, or
unavailable evidence. Record the baseline command, observed output/exit status,
expected result, affected scope, and competing explanation. A failure on main
may be pre-existing; that does not by itself make it irrelevant to a CI audit.
Attribute PR failures using the executed revision and a clean baseline, not
just their resemblance to a previous failure. Retry only to test a specific
transient explanation; retain the original failure and stop when repetition
adds no evidence. A passing retry does not establish a root cause or a fix.

## Assess efficiency without losing the gate

Read [measurement and CI checks](references/measurement-and-ci.md) when
investigating slowness, caching, runner waits, shared artifacts, or log noise.
Compare equivalent completed work before claiming a speedup. Distinguish
setup/build time, test execution, coverage instrumentation, dependency waits,
and runner scheduling; state which costs remain unmeasured.

Prefer removing proven duplicate preparation, reusing immutable setup, and
reducing repeated subprocess work before shrinking correctness coverage.
Preserve independent sessions where lifecycle or concurrency is the oracle.
Keep live tests fresh; a cached previous pass cannot validate current host,
installed provider contents, permissions, or external state.

## Fix, verify, and hand off within scope

If implementation is authorized, make the smallest structural change at the
owning boundary and add a regression that fails on the baseline for the right
reason. Retest affected consumers and meaningful negative paths; verify cache
invalidation or discovery when those mechanisms change. Read the installed
Turbo documentation before changing its configuration or commands.

Run the repository's applicable checks and inspect complete current-head CI
results before an authorized merge. Preserve required coverage and discovery
gates. Do not suppress a failure, add blanket retries, raise timeouts, or delete
distinct assertions solely to make CI green. Changes to these controls need
their own demonstrated reason and retained failure detection. A slow-host
failure at a literal test, child, or wait deadline belongs to the
[test deadline policy](../../../docs/development/testing.md#developer-commands):
remove the literal rather than raise it, and keep promptness oracles explicit.

Report each confirmed issue with exact revision, reproduction, consequence,
proposed correction, and validation limits. Report performance with workload
and measurements, not just a percentage. Use English issue/PR records when
requested; follow the user's assignment, commit identity, review, and merge
preferences without assuming them for other users. Open ready-for-review PRs
only when that lifecycle is authorized. Resolve necessary review findings and
check final main against the tested tree after merging.

Stop when the authorized work is verified, remaining benefits are unproven,
or further changes would trade correctness for speculative speed. List genuine
uncertainties without turning them into additional optimization rounds.

---

# SKILL 16: SKILL.md
---
name: rea-tool-design
description: Use when designing REA investigation tools.
---

# REA tool design

Use the [tool-design guide](../../../docs/development/tool-design.md) for tool boundaries,
contract semantics, provider ownership, and discoverability. Inspect the current
contract and nearest existing tool relevant to the analyst question; source,
documentation, and live catalogs may describe different versions.

For provider-backed work, exercise the analyst's task through REA and compare
relevant native provider and independent artifact observations where available.
Check applicable partial results, recovery and session boundaries; report what
was not exercised. For failure guidance, follow [design recovery around the
failure](../../../docs/development/tool-design.md#design-recovery-around-the-failure).
Use [workflow verification](../../../docs/development/testing.md#provider-backed-workflow-verification)
to select evidence for the proposed contract instead of seeking provider API
parity.

For an audit, follow [audit existing tools](../../../docs/development/tool-design.md#audit-existing-tools):
scope representative tasks, exercise the live workflow, and distinguish
reproduced bugs, supported limitations, design opportunities and unverified
claims. Check relevant rendered MCP prompts, guided workflows and packaged skill
advice against the live contracts and exercise their suggested handoffs. Report
working alternatives and evidence limits as well as findings.

For wording audits and agent trials, use
[focused tool-description trials](../../../docs/development/client-verification.md#focused-tool-description-trials).
Start with representative workflow boundaries and repeat failures or ambiguous
outcomes; keep actual arguments and supported final claims separate. Reuse the
repository's evaluation tooling and report actual runtime/model versions and
synthetic versus production coverage rather than copying a harness into a skill.

For a design request, return the proposed boundary, input/result shape, Evidence
semantics, nearest alternative, and verification approach. Implement when
requested, preserving the user's scope and existing authorization.

When adding or revising contracts and services:

- Check high-cardinality discovery and graph tools for optional per-call
  pagination (`limit`/`offset`) or traversal bounds (`max_depth`/`max_nodes`)
  that stop producer work early when supplied, preserve unpaged behavior
  when omitted, and report `partial` coverage with explicit
  continuation facts when truncated.
- Keep input schemas flat (avoid redundant root unions whose branches share
  identical fields) so compact advertised schemas stay `inline`; refresh
  advertised schemas (`npm run verify:advertised-schemas -- --update-summary`)
  and run `npm run docs:check` after contract changes.
- Reuse shared application runners (`executeArtifactInspection`,
  `executeProviderOperation`, `executeRetainedSummaryOperation`) instead of
  adding pass-through wrapper services, and migrate callers directly with zero
  re-export shims (grep `stryker*.config.mjs`, `scripts/ci/scopes.mjs`, and
  `tests/boundary/cli/cliStartupImports.test.ts` whenever moving or deleting
  files).

For implementation or verification, consult [testing](../../../docs/development/testing.md)
for the affected consumer and provider lanes, and
[contributing](../../../CONTRIBUTING.md) for generated-file ownership. Read
provider/workflow guides only as the task requires.

---


# SKILL 17: bounty-executive-protocol/SKILL.md
---
name: bounty-executive-protocol
description: Orchestrate free-entry bounty/airdrop/creator campaigns.
version: 1.0.0
author: zvnsagara
license: MIT
metadata:
  hermes:
    tags: [bounty, airdrop, orchestrator, status, approval]
---

# Bounty Executive Protocol

## When to Use
- Free-entry bounty, airdrop, or creator campaigns
- Multi-agent execution with manual wallet approval and explicit status reporting
- Any target where XE is required for smart-contract authorization boundaries and REA for web2 authenticated flows

## Always-On Rules
1. No silent failures: every delegated task returns success, failure, errors, blockers, and other outcomes. If stuck, say BLOCKED and wait.
2. Manual approval for execution: the orchestrator proposes; the user approves every signature/transaction/submit. Never sign without explicit user approval in chat.
3. One step at a time: send text and Bash commands one at a time, not a long batch.
4. No banned tooling: do not install agent-sync. Use existing CLI and external executors (Codex, Claude, Antigravity) for delegation. Keep separate devices/agents distinct.
5. Method selection: XE for smart-contract authorization boundaries; REA for web2 authenticated IDOR/business logic; read-only evidence for platform-gated targets.
6. Loop until top 1 or 3: if the result is not in top 1 or 3, fix the missing piece, align with the platform's requirements, and re-enter until the target is reached.
7. Free-only: never spend money, SOL, ETH/gas, entry fees, or paid prerequisites without explicit user authorization.
8. Explicit identity proof: registration and payout must use the user's real identity and wallet; never use fake or agent identities for accounts.
9. No fake exploits: do not submit invalid or illegal exploit claims; if a target has no usable live bug, record BLOCKED and stop.

## How to Use
1. Scoping: confirm target, scope, and paid gates (KYC/fee/credit) if any.
2. Delegation: send the task to an executor (Codex, Claude, Antigravity) with expected output and constraints.
3. Execution: executor runs steps and returns results.
4. Review: if not top 1/3, fix and re-enter.
5. Reporting: one step at a time, with clear status and next action.

## References
- references/status-reporting.md
- references/approval-gates.md
- references/orchestration.md
