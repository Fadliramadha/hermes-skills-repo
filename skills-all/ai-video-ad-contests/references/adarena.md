# AdArena contest specifics

## Pages and gates

- Challenge pages: `https://adarena.app/challenges/<slug>`; read the live page for deadline, format, prizes, and required post platforms.
- HUD Studio for THE CITY IS YOURS: `https://adarena.app/competitions/the-city-is-yours/v1/hud-studio.html`. Other challenges may have a different studio URL — follow the live challenge page.
- Score rule published for THE CITY IS YOURS: `V + 10×L + 25×C`. X video views count, not impressions. One registered URL per platform per entry. Organic activity only.
- Instagram: invite `@adarena.app` as collaborator; a pending invitation qualifies. TikTok/X: mention AdArena, use the challenge hashtags, and include the challenge link.
- Legal confirmations are part of the submit step: content/music rights, likeness, and participation terms. Check a box only when the statement is true for the produced video.

## HUD export

In HUD Studio, set the format (e.g. 4:5, 9:16, 16:9), city name, health, and fictional credits, then export the transparent PNG. If a vision check claims a white background, confirm the alpha channel directly with PIL before rejecting the export.

## ffmpeg recipe

```sh
# Per clip: blurred cover background + sharp centered scene + HUD + drawtext
ffmpeg -y -loop 1 -i scene.jpg -i hud.png \
  -filter_complex "[0:v]scale=W:H:force_original_aspect_ratio=increase,crop=W:H,boxblur=18:2[b]; \
  [0:v]scale=W:H:force_original_aspect_ratio=decrease[s]; \
  [b][s]overlay=(W-w)/2:(H-h)/2[bg];[1:v]format=rgba[h]; \
  [bg][h]overlay=0:0:format=auto, \
  drawtext=fontfile=<licensed-font.ttf>:textfile=<clip-text.txt>:fontsize=<size>:fontcolor=white:\
  x=(w-text_w)/2:y=<safe-y>:box=1:boxcolor=black@0.55:boxborderw=18,format=yuv420p[v]" \
  -map '[v]' -t <seconds> -r 30 -c:v libx264 -crf 21 clip.mp4
# Then concat with a concat list and stream copy.
```

Keep text out of the HUD panels. Use a font licensed for the contest use (Inter is safe). Verify with `ffprobe` and a vision check before upload.

## Browser submission quirks

- Resolve `vt.tiktok.com` short links with `curl -sIL | grep -i '^location:'`, then confirm with `https://www.tiktok.com/oembed?url=<resolved>` and a screenshot/vision check that the frame matches the intended entry before submitting. A short link alone is not proof of which video was posted.
- Dismiss the cookie banner (`Got it`) before clicking any form button; React buttons may ignore a plain JS `.click()`. Dispatch `pointerdown`, `mousedown`, `pointerup`, `mouseup`, `click`, or use `click_at_xy` after reading the bounding rect.
- Before filling a form after navigating between challenges, check that the header shows the account avatar rather than `Sign Up`; if it shows Sign Up, reauthenticate with `browser_vault` first. A stale pre-login submit button can redirect to `/auth/login` after fields are filled.
- After clicking `Continue with Email`, wait for React re-render; `#email` may not exist immediately. Fill the email identifier, then let `browser_vault` fill the password on the exact origin.
- If a submit button click appears to do nothing, `document.querySelector('form').requestSubmit()` may trigger the action. Wait before concluding login failed: a redirect to the dashboard can land after the page still looks like login.
- After clicking `Next`, React can keep the previous step's text on screen briefly. Verify the new step by the presence of its expected control (`input[placeholder*="tiktok.com"]`, `input[type=file]`, `textarea`) rather than by the `Step N of 4` text alone; filling a selector from the stale screen fails and looks like a broken form.
- My Submissions paginates entries. After a successful submit, check the total-entry count and click `Next` when needed; entries on page 2 are easy to miss when verifying.
- Visual style declaration: official supplied footage/stills with local compositing is `VFX Only`; a fully procedural 3D/typography film is `Animation`. Keep the statement consistent with the creative breakdown and never claim generative AI tools that were not used.
- File upload via CDP: `cdp('DOM.getDocument')`, `cdp('DOM.querySelector', nodeId=..., selector='input[type=file]')`, then `cdp('DOM.setFileInputFiles', nodeId=..., files=[absolute_path])`. Pass kwargs, not a positional dict. A hidden `input[type=file].hidden` can make `fill_input` appear to succeed while `files.length` stays `0`; check `files.length` immediately and then verify page text (`<filename>` and `Ready to go`). The file input may be removed later, so a stale-node error after upload does not mean the upload failed.
- React-controlled `textarea` fields may not be set by a nth-of-type selector. Set the value with the native setter and dispatch an `input` event: `Object.getOwnPropertyDescriptor(HTMLTextAreaElement.prototype,'value').set.call(el, text); el.dispatchEvent(new Event('input',{bubbles:true}))`. Verify `value.length` before clicking Next.
- Legal checkboxes are `button[role=checkbox]`; enumerate their ids on the live form instead of assuming fixed names. Observed ids include `contentConfirmed`, `likenessConfirmed`, `entry-terms-accepted`, and `ipTransfer` (rights transfer). Verify `aria-checked === 'true'` for each before submitting.
- The Edit links modal uses input ids `ig`, `tt`, `yt`, and `x-link`. Fill only the platforms the user actually posted to, then reopen the modal and read the saved `value` rather than trusting the success toast.
- Some contests show two `Review & Sign` agreements before the submit button unlocks. Each modal has `button[role=checkbox]#read-agreement`; check it, click `Sign Agreement`, and wait for `View signed copy` before closing. Then tick the three legal confirmations. If a React checkbox ignores synthetic clicks, use `click_at_xy` on its bounding rect; if its rect is outside the viewport, call `scrollIntoView({block:'center'})` first — clicking an offscreen rect lands on the page and can close the modal.
- After editing social links, reload My Submissions and reopen Edit links to verify the value persisted; the modal can stay open or show a stale value even when the `update_submission_social_links` RPC did not save. If it will not persist from automation, tell the user the exact URL and let them add it manually rather than claiming success.
- Upload can take minutes. Poll the modal text until the success message appears, then open My Submissions and confirm the entry title, timestamp, and platform links.

## Deadline display

The `/competitions` directory may render deadlines in the viewer's local zone (Jakarta/UTC+7) while a challenge page renders IST. Convert both before telling the user the cutoff, and trust the live challenge page over a remembered value. A "closes in N days" countdown is not a stable fact.

## Gated creator kits

If `Download brand kit` points at a files.com/gated page, a bare `curl` returns an HTML gate page, not the ZIP. Use the authenticated browser session that opened the challenge page to download it, or extract the kit URL from the page's own assets. Do not treat the small HTML response as a valid kit.

## Text-only and RTL briefs

For a Hebrew/RTL or other bidi brief where generating realistic people is not feasible, use typography-only slides and avoid human figures entirely rather than generating fake faces. Render text through local HTML with `dir="rtl"` in Chromium at the target resolution and `capture_screenshot()` — PIL/ffmpeg `drawtext` has no bidi shaping. Verify the screenshot via DOM text and CSS direction; a vision model reading the RTL line left-to-right may falsely call it reversed. Keep the university/brand name visible in the typography so the ad identity is clear.

## Backdrop art direction

- For a "real city" look, use a licensed real-photo backdrop (e.g. Unsplash License images downloaded via the photo's `/download?force=true` redirect) and overlay the official transparent HUD; keep the fictional-game disclaimer visible and name the photo licence in the creative breakdown.
- If the user rejects photoreal and asks for "3D", switch to procedural isometric low-poly plates drawn locally (PIL polygons with extruded building faces, roads, cars, rain, neon glow) rather than stock photos; keep the same HUD and update the disclaimer to "3D procedural render".
- Change only the backplate when iterating on visual direction; keep the exported HUD, city name, stats, and disclosure identical so the entry stays valid.

## Do not

- Generate or redraw the brand's app screens, logo, or wordmark; use the supplied kit.
- Use non-commercial or revenue-limited models/weights for a prize entry without checking the licence.
- Use copyrighted or trending music, recognizable characters, or a real person's likeness without permission.
- Treat a score formula as a minimum engagement requirement.
