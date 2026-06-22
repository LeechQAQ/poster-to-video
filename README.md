# Poster to Video

[![Agent Skill](https://img.shields.io/badge/Agent%20Skill-SKILL.md-111827)](./skills/poster-to-video/SKILL.md)
[![Codex](https://img.shields.io/badge/OpenAI%20Codex-ready-10a37f)](./skills/poster-to-video/SKILL.md)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-compatible-6b46c1)](./skills/poster-to-video/SKILL.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

Turn one campaign poster into a 15-second vertical promo video workflow.

`poster-to-video` is an open Agent Skill for Codex, Claude Code, and other agents that support the `SKILL.md` format. Give the agent a poster, ad screen, template page, product image, kiosk display, or campaign visual. The skill guides it through visual analysis, creative restructuring, Seedance-style prompt writing, preflight validation, and final delivery.

[中文说明](./README.zh-CN.md)

![618 poster example](./examples/images/618-template-poster.jpg)

## What It Does

- Reads the poster first, including titles, CTA text, numbers, icon rows, template cards, products, QR code status, layout hierarchy, and visual style.
- Converts the static poster into a purpose-built 15-second, 9:16 promotional video plan.
- Writes a Chinese Seedance 2.0 prompt with shot timing, motion logic, voiceover, sound design, and strict text-preservation constraints.
- Prevents common generation failures: random subtitles, fake QR codes, garbled Chinese, invented prices, dense text redraws, repeated shots, and overlong prompts.
- Ships a deterministic preflight script for prompt length and field-label checks.

## Demo Cases

| Input | Output |
| --- | --- |
| 618 campaign poster | Video 1: https://media.hidreamai.com/eb986ecc-8b76-4b7d-b14d-56c866659faf.mp4 |
| Same workflow, alternate creative run | Video 2: https://media.hidreamai.com/1b821d95-507a-4532-b946-61a1d767980e.mp4 |

## Install

### Codex on Windows

```powershell
git clone https://github.com/LeechQAQ/poster-to-video.git
cd poster-to-video
.\install.ps1
```

Then invoke:

```text
Use $poster-to-video with this poster image and generate a 15s vertical promo video package.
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

For Claude Code or other `SKILL.md` agents, copy the same folder into the agent's skill root.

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

## Recommended Provider Setup

This repository does not include private API keys, personal tokens, or account-specific clients.

Use environment variables in your own runner:

```powershell
$env:VIDEO_MODEL_API_KEY = "your_key_here"
$env:VIDEO_MODEL_BASE_URL = "https://your-provider.example.com"
```

Then wire those values into your own submit script or existing internal client. Keep secrets outside the repository.

## Repository Layout

```text
poster-to-video/
  skills/poster-to-video/
    SKILL.md
    forms.md
    reference.md
    scripts/check_seedance_prompt_lengths.ps1
    resources/prompt-template.txt
  examples/images/
  docs/
```

## Safety and Privacy

- No API keys or passwords are included.
- No private local paths are required at runtime.
- QR codes are protected: the skill may preserve a QR code already visible in the input image, but it tells the model not to invent a new one.
- Claims are grounded in the visible poster and user-provided facts only.

## License

MIT. Use it, fork it, and adapt it for your own video generation stack.
