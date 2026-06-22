# Poster to Video

[![Agent Skill](https://img.shields.io/badge/Agent%20Skill-SKILL.md-111827)](./skills/poster-to-video/SKILL.md)
[![Codex](https://img.shields.io/badge/OpenAI%20Codex-ready-10a37f)](./skills/poster-to-video/SKILL.md)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-compatible-6b46c1)](./skills/poster-to-video/SKILL.md)
[![Seedance](https://img.shields.io/badge/Prompt-Seedance%202.0-ff4fd8)](./skills/poster-to-video/reference.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

**One poster in. A polished 15-second vertical promo workflow out.**

`poster-to-video` is an open Agent Skill for Codex, Claude Code, and other `SKILL.md` agents. Upload a campaign poster, ad screen, template page, kiosk display, product poster, or sale banner; the skill guides the agent through visual analysis, shot planning, Seedance-style prompt writing, validation, and final delivery.

[中文说明](./README.zh-CN.md) · [Showcase](./docs/showcase.md) · [Skill entry](./skills/poster-to-video/SKILL.md)

![Poster to Video hero](./assets/hero.png)

## Why It Exists

Image-to-video models can make beautiful motion, but poster marketing videos fail when the prompt is vague: text becomes garbled, fake QR codes appear, cards repeat, and the final CTA is weak. This skill turns the agent into a disciplined promo-video director.

## What It Does

- Reads the poster first: titles, numbers, CTA, buttons, icons, cards, products, QR code status, layout hierarchy, and visual style.
- Turns a static poster into a purpose-built 15-second, 9:16 marketing video plan.
- Writes a Seedance 2.0 style Chinese prompt with shot timing, motion logic, voiceover, sound design, and strict text-preservation rules.
- Prevents common failures: random subtitles, fake QR codes, garbled Chinese, invented claims, dense text redraws, repeated shots, and overlong prompts.
- Includes a deterministic PowerShell validator for prompt length and field-label checks.

![Workflow](./assets/workflow.svg)

## Demo

| Input poster | Output video |
| --- | --- |
| <img src="./examples/images/618-template-poster-full.png" width="260" alt="618 campaign poster input"> | <video src="https://media.hidreamai.com/eb986ecc-8b76-4b7d-b14d-56c866659faf.mp4" controls width="260"></video><br>Creative run 1 |
| <img src="./examples/images/duanwu-worldcup-poster.png" width="260" alt="Dragon Boat Festival and World Cup poster input"> | <video src="https://media.hidreamai.com/1b821d95-507a-4532-b946-61a1d767980e.mp4" controls width="260"></video><br>Creative run 2 |

If your Markdown viewer strips video controls, open the video URLs directly:

- https://media.hidreamai.com/eb986ecc-8b76-4b7d-b14d-56c866659faf.mp4
- https://media.hidreamai.com/1b821d95-507a-4532-b946-61a1d767980e.mp4

## Install

### No-Brainer Agent Install

Paste this into Codex, Claude Code, or another coding agent that can edit local files:

```text
Install this Agent Skill from GitHub:
https://github.com/LeechQAQ/poster-to-video

Put the skill folder into my agent skill root, then tell me how to invoke $poster-to-video.
```

Then use:

```text
Use $poster-to-video with my uploaded poster. Analyze it first, then create a 15-second 9:16 promo video plan and Seedance-style prompt.
```

![Agent install prompt](./assets/agent-install.svg)

### Codex on Windows

```powershell
git clone https://github.com/LeechQAQ/poster-to-video.git
cd poster-to-video
.\install.ps1
```

### macOS / Linux

```bash
git clone https://github.com/LeechQAQ/poster-to-video.git
cd poster-to-video
chmod +x install.sh
./install.sh
```

### Manual Install

Copy the skill folder into your agent skill directory:

```text
skills/poster-to-video -> ~/.codex/skills/poster-to-video
```

For Windows Codex:

```text
C:\Users\<you>\.codex\skills\poster-to-video
```

## Quick Start

1. Upload or reference one poster image.
2. Ask your agent to use `$poster-to-video`.
3. The agent analyzes the image and writes a generation package.
4. Run the included validator:

```powershell
.\skills\poster-to-video\scripts\check_seedance_prompt_lengths.ps1 `
  -PromptPath .\outputs\poster-video-prompt.txt `
  -StrictChineseSeedance
```

5. Submit the prompt and source image to your video generator.

The skill is provider-neutral. It is optimized for Seedance 2.0 style prompts, but the analysis and shot-planning workflow can be adapted to any image-to-video model that accepts a reference image plus a structured prompt.

## Prompt Discipline

The skill asks the agent to keep a strict separation between:

| Layer | Purpose |
| --- | --- |
| Image facts | What is visibly present in the poster |
| Creative plan | The 15-second communication structure |
| Video prompt | Shot-by-shot generation instructions |
| Preflight | Length, labels, subtitles, pinyin, and text-safety checks |

This reduces hallucinated claims and keeps the final video closer to the original marketing asset.

## API Setup

This repository does **not** include private API keys, personal tokens, provider cookies, or account-specific clients.

Use environment variables in your own runner:

```powershell
$env:VIDEO_MODEL_API_KEY = "your_key_here"
$env:VIDEO_MODEL_BASE_URL = "https://your-provider.example.com"
```

Then wire those values into your own submit script or existing internal client. Keep secrets outside the repository.

## Repository Layout

```text
poster-to-video/
  assets/
  examples/
    images/
  skills/poster-to-video/
    SKILL.md
    forms.md
    reference.md
    scripts/check_seedance_prompt_lengths.ps1
    resources/prompt-template.txt
  docs/
```

## Safety and Privacy

- No API keys or passwords are included.
- No private local paths are required at runtime.
- QR codes are protected: the skill may preserve a QR code already visible in the input image, but it tells the model not to invent a new one.
- Claims are grounded in visible poster facts and user-provided facts only.
- Demo videos are embedded from public MP4 URLs so the output can be watched directly in supported Markdown viewers.

## License

MIT. Use it, fork it, and adapt it for your own video generation stack.
