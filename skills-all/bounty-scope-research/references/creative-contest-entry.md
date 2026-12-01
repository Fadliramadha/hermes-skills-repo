# Short-form video ad contests

Use when a brief asks for a vertical video ad, social post, and creator prize. This is a competition, not a security target: never point recon or scanners at the contest host.

## Gate inventory before building

- Save the official page, brief PDF/text, brand guide, and kit manifest. Record deadline in IST/UTC and local WIB, format/length/language/audience, entries per creator, prize split cash vs credits, account/social posting requirements, brand approval, and any paid commercial-rights clause.
- Treat local-model directories as licence references: commercial- or revenue-limited model cards are unusable for a prize entry unless licensed. Generated imagery cannot replace mandatory supplied brand UI or phone renders.
- Compare multiple live challenges before choosing one: prefer the one whose mandatory assets can be produced locally and free over the one with the larger headline prize but account, approval, or payment gates.

## Production workflow

1. Extract the mandatory elements. If a HUD Studio exists, set format/city/stats and export a transparent PNG; verify with `vision_analyze` that logo, circular minimap, health, credits, city name, and fictional-concept label are all present and readable. A vision reader can describe a light HUD as having a white background even when the file is RGBA; check the alpha channel with PIL before treating it as opaque.
2. Build the background from original/local footage only. For a game concept, reuse an original game scene; localize place names and mission text before capture or with image edits. Never use another game's branding, characters, HUD, or footage.
3. Compose 9:16 with a blurred full-frame background, a sharp centered scene, the HUD overlay, and a short hook. Use ffmpeg `drawtext=fontfile=<ttf>:textfile=<txt>` to avoid shell escaping; verify duration/size with `ffprobe` and sample a frame with `vision_analyze`.
4. Keep mandatory HUD elements outside the hook band and verify at thumbnail scale. If vision review reports overlapping markers or placeholder Western names, fix them before calling the video ready.
5. For a second permitted entry, change the concept, format, HUD values and visual treatment — not just the aspect ratio or caption — and re-verify that all mandatory elements remain visible; a resized or subtitled copy of the first video counts as one entry.

## Submission handoff

- Account creation and login need the user's identity. Use `browser_vault`; the identifier can be typed in `browser_exec`, the password cannot. If an auth request is made but no session or redirect follows, report invalid/unverified credentials and ask for verification/reset rather than claiming the account exists.
- On React-based auth pages, dismiss the cookie banner first and open the email form with a full pointer-event sequence (`pointerdown`/`mousedown`/`pointerup`/`mouseup`/`click`) plus a wait; a bare `button.click()` from `js()` can leave the page on the provider-choice screen and make the later `fill_input` fail.
- Verify posted short links resolve and oEmbed responds, then register the canonical destination URL, not the `vt.tiktok.com` short link. Captions hidden behind JS may not be readable from the page, so remind the user to include platform-required mentions and the challenge link.
- After an entry is submitted, additional platform posts can be added with **Edit links** on that entry (one registered post per platform). Collect those links before the cutoff and read back the platform list afterwards.
- For React/Radix multi-step submission wizards, drive each step explicitly: set the file input with `cdp('DOM.setFileInputFiles', nodeId=..., files=[...])` (pass kwargs, not a params dict), select visual-style buttons by their selected class, click `button[role=checkbox]` legal confirmations, and wait through `Uploading`/`Almost done`/success copy before assuming completion. Verify the read-back in My Submissions with exact title, timestamp, status, and registered platform link before reporting success.
- An auth POST or a stale login view is not proof of failure: wait, then re-read the page body and localStorage/session keys; SPAs can switch to the dashboard well after the request.
- Viral-score formulas such as `V + 10L + 25C` are additive weighting, not pass/fail thresholds: zero likes/comments still earn view points, and only relative rank against other entries decides winners.
- Never create multiple accounts, bots, paid boosts or engagement rings to lift a viral score. Use at most one registered post per platform the user actually controls; if the user asks for more entries, make each one a genuinely distinct creative, not a resize, subtitle or cross-post of the same video.
- When the user asks for description text only, output only the caption; when they ask one field at a time, one value per reply.
