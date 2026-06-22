# Poster to Video

[![Agent Skill](https://img.shields.io/badge/Agent%20Skill-SKILL.md-111827)](./skills/poster-to-video/SKILL.md)
[![Codex](https://img.shields.io/badge/OpenAI%20Codex-ready-10a37f)](./skills/poster-to-video/SKILL.md)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-compatible-6b46c1)](./skills/poster-to-video/SKILL.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

只上传一张海报，就让 Agent 生成一条 15 秒竖屏营销宣传视频的完整工作流。

`poster-to-video` 是一个开源 Agent Skill，适用于 Codex、Claude Code，以及支持 `SKILL.md` 标准的其他 Agent。它适合广告机、门店屏、活动海报、模板页、商品图、节日促销图、电商活动图等素材。

[English](./README.md)

![618 poster example](./examples/images/618-template-poster.jpg)

## 核心能力

- 先读图，再创作：识别标题、数字、CTA、按钮、图标、卡片、商品、二维码状态、版式层级和视觉风格。
- 把静态海报重构成 15 秒、9:16 的营销视频脚本，而不是机械让海报元素乱动。
- 生成适合 Seedance 2.0 的中文提示词：分镜时间、画面动作、口播、音效、BGM、中文文字保护规则。
- 避免常见翻车：随机字幕、伪造二维码、中文乱码、虚构价格、密集文字重绘、重复镜头、提示词过长。
- 内置确定性检查脚本，提交前检查长度、英文标签、字幕字段、口播注音、分镜时间等问题。

## 案例

| 输入 | 输出 |
| --- | --- |
| 618 活动海报 | 视频 1: https://media.hidreamai.com/eb986ecc-8b76-4b7d-b14d-56c866659faf.mp4 |
| 同一工作流的另一版创意 | 视频 2: https://media.hidreamai.com/1b821d95-507a-4532-b946-61a1d767980e.mp4 |

## 安装

### Codex on Windows

```powershell
git clone https://github.com/LeechQAQ/poster-to-video.git
cd poster-to-video
.\install.ps1
```

之后这样调用：

```text
使用 $poster-to-video，根据这张海报生成 15 秒竖屏宣传视频方案和提示词。
```

### 手动安装

把 skill 目录复制到你的 Agent skill 根目录：

```text
skills/poster-to-video -> ~/.codex/skills/poster-to-video
```

Windows Codex 默认位置：

```text
C:\Users\<you>\.codex\skills\poster-to-video
```

Claude Code 或其他 Agent 也可以复制同一个 `poster-to-video` 文件夹，只要它支持 `SKILL.md` 格式。

## 使用流程

1. 上传或提供一张海报图片。
2. 要求 Agent 使用 `$poster-to-video`。
3. Agent 会先完整分析图片，再生成视频方案和 Seedance 风格提示词。
4. 提交前运行检查：

```powershell
.\skills\poster-to-video\scripts\check_seedance_prompt_lengths.ps1 `
  -PromptPath .\outputs\poster-video-prompt.txt `
  -StrictChineseSeedance
```

5. 把参考图和提示词提交给你自己的视频生成模型。

本仓库不绑定私有视频平台账号。它默认优化 Seedance 2.0 风格提示词，但“读图 -> 重构脚本 -> 分镜 -> 检查 -> 提交”的流程可以复用到其他图生视频模型。

## API 与隐私

仓库不包含任何 API key、密码、个人 token 或本机私有路径。

如果你要接自己的视频生成服务，请用环境变量：

```powershell
$env:VIDEO_MODEL_API_KEY = "your_key_here"
$env:VIDEO_MODEL_BASE_URL = "https://your-provider.example.com"
```

然后在自己的提交脚本里读取这些变量。不要把密钥写进仓库。

## 项目结构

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

## License

MIT。欢迎 fork、改造、接入你自己的视频生成平台。
