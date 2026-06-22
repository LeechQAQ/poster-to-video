# Poster to Video

[![Agent Skill](https://img.shields.io/badge/Agent%20Skill-SKILL.md-111827)](./skills/poster-to-video/SKILL.md)
[![Codex](https://img.shields.io/badge/OpenAI%20Codex-ready-10a37f)](./skills/poster-to-video/SKILL.md)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-compatible-6b46c1)](./skills/poster-to-video/SKILL.md)
[![Seedance](https://img.shields.io/badge/Prompt-Seedance%202.0-ff4fd8)](./skills/poster-to-video/reference.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

**一张海报输入，一套 15 秒竖屏营销视频工作流输出。**

`poster-to-video` 是一个开源 Agent Skill，适用于 Codex、Claude Code，以及支持 `SKILL.md` 的其他 Agent。上传活动海报、广告屏、模板页、门店屏、商品海报或促销横幅后，它会引导 Agent 完成读图分析、分镜策划、Seedance 风格提示词、提交前检查和交付。

[English](./README.md) · [案例页](./docs/showcase.md) · [Skill 入口](./skills/poster-to-video/SKILL.md)

![Poster to Video hero](./assets/hero.png)

## 为什么需要它

图生视频模型很强，但海报营销视频很容易翻车：中文乱码、伪造二维码、卡片重复、口播和画面不一致、最后 CTA 不够强。这个 skill 的目标是让 Agent 像一个有纪律的营销视频导演，而不是随手写一个泛泛的提示词。

## 核心能力

- 先读图，再创作：识别标题、数字、CTA、按钮、图标、卡片、商品、二维码状态、版式层级和视觉风格。
- 把静态海报重构成 15 秒、9:16 的营销视频方案，而不是机械让海报元素乱动。
- 生成 Seedance 2.0 风格中文提示词：分镜时间、画面动作、口播、音效、BGM、中文文字保护规则。
- 避免常见问题：随机字幕、伪造二维码、中文乱码、虚构价格、密集文字重绘、重复镜头、提示词过长。
- 内置 PowerShell 检查脚本，提交前检查长度、英文标签、字幕字段、口播注音、分镜时间等问题。

![Workflow](./assets/workflow.svg)

## 案例

| 输入海报 | 输出视频 |
| --- | --- |
| <img src="./examples/images/618-template-poster-full.png" width="260" alt="618 活动海报输入"> | <video src="https://media.hidreamai.com/eb986ecc-8b76-4b7d-b14d-56c866659faf.mp4" controls width="260"></video><br>成片 1 |
| <img src="./examples/images/duanwu-worldcup-poster.png" width="260" alt="端午世界杯活动海报输入"> | <video src="https://media.hidreamai.com/1b821d95-507a-4532-b946-61a1d767980e.mp4" controls width="260"></video><br>成片 2 |

如果某些 Markdown 查看器不显示视频控件，可以直接打开视频 URL：

- https://media.hidreamai.com/eb986ecc-8b76-4b7d-b14d-56c866659faf.mp4
- https://media.hidreamai.com/1b821d95-507a-4532-b946-61a1d767980e.mp4

## 安装

### 无脑 Agent 安装

把下面这段直接发给 Codex、Claude Code 或其他能操作本地文件的 Agent：

```text
请从 GitHub 安装这个 Agent Skill：
https://github.com/LeechQAQ/poster-to-video

把 skill 文件夹放进我的 agent skill root，然后告诉我如何调用 $poster-to-video。
```

之后这样用：

```text
使用 $poster-to-video，根据我上传的海报先读图分析，再生成 15 秒 9:16 宣传视频方案和 Seedance 风格提示词。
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

### 手动安装

把 skill 目录复制到你的 Agent skill 根目录：

```text
skills/poster-to-video -> ~/.codex/skills/poster-to-video
```

Windows Codex 默认位置：

```text
C:\Users\<you>\.codex\skills\poster-to-video
```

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

这个 skill 不绑定私有视频平台账号。它默认优化 Seedance 2.0 风格提示词，但“读图 -> 重构脚本 -> 分镜 -> 检查 -> 提交”的流程可以复用到其他图生视频模型。

## 提示词纪律

这个 skill 会让 Agent 明确区分四层信息：

| 层级 | 作用 |
| --- | --- |
| 图片事实 | 海报里真实可见的内容 |
| 创意方案 | 15 秒传播结构 |
| 视频提示词 | 分镜级生成指令 |
| 提交前检查 | 长度、标签、字幕、注音、文字安全 |

这样可以减少虚构信息，也能让成片更贴近原始营销素材。

## API 与隐私

仓库不包含任何 API key、密码、个人 token、平台 cookie 或本机私有路径。

如果你要接自己的视频生成服务，请用环境变量：

```powershell
$env:VIDEO_MODEL_API_KEY = "your_key_here"
$env:VIDEO_MODEL_BASE_URL = "https://your-provider.example.com"
```

然后在自己的提交脚本里读取这些变量。不要把密钥写进仓库。

## 项目结构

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

## 安全与隐私

- 不包含 API key 或密码。
- 运行时不依赖本机私有路径。
- 二维码受保护：如果输入图本来有二维码，可以保留原二维码；如果没有，不允许模型生成新二维码。
- 所有卖点基于海报可见事实和用户补充事实，不虚构价格、认证、背书或数据。
- 示例视频使用公开 MP4 URL 嵌入，支持视频控件的 Markdown 查看器里可以直接观看。

## License

MIT。欢迎 fork、改造、接入你自己的视频生成平台。
