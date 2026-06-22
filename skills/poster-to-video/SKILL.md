---
name: poster-to-video
description: Use when the user asks to turn one poster, campaign image, ad screen, digital signage image, kiosk display, template page, product poster, sale banner, or promotional visual into a 15-second vertical marketing video workflow, Seedance-style prompt, or image-to-video generation package.
---

# Poster to Video

Turn a single poster or promotional image into a 15-second 9:16 marketing video package.

## Package Layout

```text
poster-to-video/
  SKILL.md
  forms.md
  reference.md
  scripts/
  resources/
```

Read only what is needed:

- Use `forms.md` for the generation package, submit checklist, and final report format.
- Use `reference.md` for detailed creative rules, visual-analysis prompts, Seedance 2.0 conventions, and quality gates.
- Use `resources/prompt-template.txt` when writing a copyable prompt file.
- Use `scripts/check_seedance_prompt_lengths.ps1` before submitting a Seedance-style prompt.

## Defaults

- Output target: 15 seconds, 9:16, 720p or higher, audio on.
- One run uses one main reference image unless the user provides more assets.
- Final video-model prompt should be Chinese when targeting Seedance 2.0.
- Do not invent prices, discounts, certifications, brand endorsements, conversion data, platform UI, hardware specs, or QR codes.
- If the input contains a QR code, preserve only the original QR code as part of the source image or a protected crop; do not redraw or replace it.
- Do not add new on-screen subtitles, scrolling subtitles, bottom caption bars, random watermarks, or extra logos unless the user explicitly asks.
- Prompt length should stay under 3800 characters for Seedance-style submission.
- Preserve important visible text with crops, cards, masks, or highlights instead of asking the model to redraw dense Chinese text.
- Always include a no-garbled-Chinese constraint for generated or preserved Chinese characters.

## Workflow

1. Inspect the input image before writing any video prompt.
2. Classify the source: campaign poster, advertising screen, template page, product poster, digital signage scene, kiosk display, sale banner, or other promotional asset.
3. Extract visible facts: title, subtitle, small text, numbers, CTA, buttons, icons, cards, products, QR code status, scene, layout hierarchy, color palette, and style.
4. Build an information-priority table:
   - Must preserve.
   - Can weaken or omit.
   - Should not read aloud.
   - Must not invent.
5. Choose one video direction: campaign launch, template reuse, store attraction, product scene, seasonal sale, feature demo, or quick conversion CTA.
6. Define one core benefit and one visual anchor from the source image.
7. Write a 5-7 shot progression for 15 seconds. Each shot must have an integer-second range and one business-purpose motion.
8. Write the generation package using `forms.md`.
9. Write the final Seedance-style Chinese prompt using `reference.md` or `resources/prompt-template.txt`.
10. Run the strict prompt preflight when a prompt file exists.
11. If the user provided a configured video-generation runner, submit the source image and prompt. Otherwise, return the ready-to-submit prompt and provider-neutral instructions.

## Hard Preflight Checks

Keep these checks even when the user says to run quickly:

- Prompt is under 3800 characters unless the target provider allows more.
- Prompt uses Chinese field labels for Seedance-style submission.
- No banned English labels such as `Section`, `Scene Content`, `Dialogue`, `Subtitle Content`, `Voiceover Reading`, `SFX`, `Camera/Transition`, or `Negative Constraints`.
- No standalone `参考图解析` section in the final prompt; source analysis belongs in the relevant `@图片N = ...` mapping line.
- Every shot heading includes an integer-second range, such as `分镜一（0-2秒）`.
- Any voiceover line uses `{}` and includes toned pinyin for every pronounced syllable if the target TTS requires it.
- No new subtitle fields unless the user requested visible subtitles.
- No raw URL, local path, or asset ID appears inside the prompt prose.
- Every shot that uses a source asset references the matching `@图片N`.
- Prompt includes a strong rule against garbled Chinese, mojibake, pseudo-Chinese, wrong characters, random strokes, and deformed text.

## Commands

Validate a Seedance-style prompt:

```powershell
& '.\skills\poster-to-video\scripts\check_seedance_prompt_lengths.ps1' `
  -PromptPath '.\outputs\poster-video-prompt.txt' `
  -StrictChineseSeedance
```

Install this skill locally from the repository root:

```powershell
.\install.ps1
```

## Final Response

Use the final report format in `forms.md`.

If video generation was actually submitted and a playable video URL was returned, include the raw URL as visible text. Do not hide it only behind a Markdown link.
