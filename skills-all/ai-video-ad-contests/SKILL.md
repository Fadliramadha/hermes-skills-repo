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
