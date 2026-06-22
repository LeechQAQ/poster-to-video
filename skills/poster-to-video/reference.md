# Poster to Video Reference

## Creative Principles

- Read the image first. Do not write a generation prompt from a guess.
- Rebuild the story for video; do not mechanically animate every layer of the poster.
- Communicate one core benefit only.
- Pick one visual anchor from the source image and make the whole video orbit around it.
- Every shot must advance one new communication task.
- Important text, numbers, buttons, product names, card titles, and QR-adjacent text must not warp, drift, be covered, or become unreadable.
- If the source has dense text, use the original image area as a crop or card instead of asking the model to redraw it.
- Any frame should still look like a usable commercial poster: clear hierarchy, comfortable spacing, consistent style, readable text, and no cheap clutter.

## Source Type Matching

| Source type | Best video direction |
| --- | --- |
| Campaign poster | Launch, sale moment, seasonal opportunity |
| Template page | Template selection, quick reuse, one-click creation |
| Product poster | Product scene, feature demo, conversion CTA |
| Advertising screen or kiosk | Store attraction, screen playback, foot-traffic hook |
| Digital signage scene | Ambient display, customer attention, in-store activation |
| Sale banner | Fast event push, scarcity, action CTA |

## Information Priority

Must preserve:

- Main campaign name.
- Key visible numbers.
- CTA wording.
- Product or template category.
- QR code only if it already exists in the input image.
- Distinctive visual anchor.

Can weaken:

- Repeated small text.
- Decorative copy.
- Secondary cards.
- Dense explanations.

Should not read aloud:

- Tiny legal text.
- Repeated labels.
- QR-adjacent microcopy.
- Dense card descriptions.

Must not invent:

- Prices, discounts, certification, official endorsement, hardware specs, platform UI, conversion data, new QR codes, new logos, or claims not visible in the source or supplied by the user.

## Shot Progression

| Time | Task | Visual focus |
| --- | --- | --- |
| 0-2s | Hook attention | Main visual anchor, strongest motion, campaign title |
| 2-5s | State core value | One key benefit or use opportunity |
| 5-8s | Show content | Template/product cards, use scene, or feature detail |
| 8-10s | Prove value | Key number, CTA, source crop, or before/after motion |
| 10-12s | Prepare action | Button, entrance, selection, scan, or click motion |
| 12-15s | Strong close | CTA, source QR if present, clean freeze, final emphasis |

Use 5 shots for simple material and 6-7 shots for richer posters.

## Seedance-Style Chinese Prompt Rules

- Start with material mapping:

```text
素材映射：
@图片1 = 主参考图：这里直接写读图结论、可见文字、关键数字、二维码状态、必须保留内容、禁止编造内容。
```

- Do not create a separate `参考图解析` section in the final prompt.
- Mention the relevant `@图片N` in every shot that uses it.
- Keep raw URLs, local paths, and asset IDs out of the prompt prose. Put those in API inputs only.
- Use Chinese labels, for example:
  - `画面风格`
  - `声音设计`
  - `整体流程`
  - `分镜一（0-2秒）`
  - `画面内容`
  - `口播`
  - `音效`
  - `镜头与转场`
  - `负面约束`
- Avoid English labels such as `Section`, `Scene Content`, `Dialogue`, `Subtitle Content`, `Voiceover Reading`, `SFX`, `Camera/Transition`, and `Negative Constraints`.
- Voiceover uses `{}` when the target model expects special TTS syntax.
- Sound effects use `<>`.
- Music or BGM uses `()`.
- Do not add visible subtitles unless the user explicitly requests them.
- If pinyin is required, every pronounced syllable must include a tone mark or tone number.
- Numbers in voiceover should be written as Chinese reading, while the visual source can preserve Arabic numerals.
- Include this text-preservation rule in the negative constraints:

```text
所有中文必须是正确、清晰、可读的中文，不得出现乱码、mojibake、伪中文、错别字、变形字、随机笔画、乱码符号；密集文字和关键CTA优先使用原图局部贴片、遮罩、高亮或放大卡片，不要重绘。
```

## Shot Formula

Use this order inside every shot:

```text
参考 @图片N 的主体/版式 -> action detail -> scene -> lighting/color -> one camera movement -> commercial quality -> constraints
```

For example:

```text
分镜一（0-2秒）
画面内容：参考 @图片1 的霓虹618主视觉，先从右侧数字618的高光边缘快速推近，烟花和礼盒彩带作为开场动势，主标题以原图质感稳定出现，背景保持深色电商活动氛围。
镜头与转场：快速推近后用霓虹光带向左扫过，接到下一镜的模板卡片。
```

## Visual Quality Gate

Before final delivery, check:

- The opening is stronger than a simple fade-in.
- The middle does not repeat the same title or card layout.
- The CTA ending is clear and visually stronger than the middle.
- The palette stays coherent with the source image.
- Dense text is not redrawn.
- Cards have consistent spacing and scale.
- No extra QR code appears when the source has none.
- Every screenshot frame could stand alone as a clean commercial poster.

## Visual Analysis Prompt

Use this when the agent needs a dedicated image-analysis pass:

```text
你是商业海报视觉分析师和竖屏营销视频导演。请先完整分析输入图片，再为一条15秒9:16营销视频做前期诊断。

必须只基于图片可见信息和用户补充信息，不要编造价格、认证、品牌背书、转化数据、硬件规格、二维码或平台界面。

请输出：
1. 输入类型判断：活动海报 / 广告屏场景 / 模板页 / 商品海报 / 销售横幅 / 其他宣传资产
2. 全部可见内容清单：标题、副标题、小字、数字、按钮、图标、卡片、商品、背景元素、二维码状态
3. 信息层级判断：第一优先级、第二优先级、装饰或背景
4. 必须保留内容
5. 可弱化或不朗读内容
6. 禁止编造内容
7. 目标观看人群和投放语境
8. 最适合突出的单一卖点
9. 来自图片的主视觉锚点
10. 15秒视频的创意方向和观看路径
```
