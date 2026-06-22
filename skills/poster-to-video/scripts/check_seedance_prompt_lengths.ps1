param(
  [Parameter(Mandatory = $true)]
  [string[]]$PromptPath,

  [int]$Limit = 3800,

  [switch]$StrictChineseSeedance
)

$ErrorActionPreference = 'Stop'
$failed = $false

foreach ($path in $PromptPath) {
  $item = Get-Item -LiteralPath $path -ErrorAction Stop
  $text = Get-Content -LiteralPath $item.FullName -Raw -Encoding UTF8
  $chars = $text.Length
  $utf8Bytes = [System.Text.Encoding]::UTF8.GetByteCount($text)
  $blockedLabels = @()
  $subtitleLabels = @()
  $voiceoverWithoutPinyin = @()
  $voiceoverPinyinWithoutTone = @()
  $referenceAnalysisSections = @()
  $shotHeadingsWithoutTime = @()
  $missingNoGarbledTextRule = $false
  if ($StrictChineseSeedance.IsPresent) {
    $fullWidthColon = [string][char]0xFF1A
    $fullWidthLeftParen = [string][char]0xFF08
    $fullWidthRightParen = [string][char]0xFF09
    $subtitleLabel = -join ([char]0x5B57, [char]0x5E55)
    $subtitleContentLabel = -join ([char]0x5B57, [char]0x5E55, [char]0x5185, [char]0x5BB9)
    $voiceoverLabel = -join ([char]0x53E3, [char]0x64AD)
    $voiceoverSubtitleLabel = -join ([char]0x53E3, [char]0x64AD, [char]0x5B57, [char]0x5E55)
    $referenceAnalysisLabel = -join ([char]0x53C2, [char]0x8003, [char]0x56FE, [char]0x89E3, [char]0x6790)
    $shotLabel = -join ([char]0x5206, [char]0x955C)
    $secondLabel = [string][char]0x79D2
    $garbledLabel = -join ([char]0x4E71, [char]0x7801)
    $pseudoChineseLabel = -join ([char]0x4F2A, [char]0x4E2D, [char]0x6587)
    $chineseNumberChars = -join ([char]0x4E00, [char]0x4E8C, [char]0x4E09, [char]0x56DB, [char]0x4E94, [char]0x516D, [char]0x4E03, [char]0x516B, [char]0x4E5D, [char]0x5341)
    $headingPunctuationChars = -join ($fullWidthLeftParen, [char]0xFF0C, ',', [char]0x3001, ':', $fullWidthColon)
    $colonPattern = "(?:$([regex]::Escape($fullWidthColon))|:)"
    $pinyinPattern = "(?:$([regex]::Escape($fullWidthLeftParen))|\()[^$([regex]::Escape($fullWidthRightParen)))]*[a-zA-Z][^$([regex]::Escape($fullWidthRightParen)))]*(?:$([regex]::Escape($fullWidthRightParen))|\))"
    $pinyinCapturePattern = "(?:$([regex]::Escape($fullWidthLeftParen))|\()([^$([regex]::Escape($fullWidthRightParen)))]+[a-zA-Z][^$([regex]::Escape($fullWidthRightParen)))]*)(?:$([regex]::Escape($fullWidthRightParen))|\))"
    $tonePattern = '[1-5]|[^\x00-\x7F]'

    $bannedPatterns = @(
      'Section\s+\d+',
      'Scene Content',
      'Dialogue',
      'Subtitle Content',
      'Voiceover Reading',
      'SFX',
      'Camera/Transition',
      'Negative Constraints'
    )
    foreach ($pattern in $bannedPatterns) {
      if ($text -match $pattern) {
        $blockedLabels += $pattern
      }
    }

    $subtitlePatterns = @(
      "(?m)^\s*$([regex]::Escape($subtitleLabel))\s*$colonPattern",
      "(?m)^\s*$([regex]::Escape($subtitleContentLabel))\s*$colonPattern",
      "(?m)^\s*$([regex]::Escape($voiceoverSubtitleLabel))\s*$colonPattern"
    )
    foreach ($pattern in $subtitlePatterns) {
      if ($text -match $pattern) {
        $subtitleLabels += $pattern
      }
    }

    $voiceoverPattern = "(?m)^\s*$([regex]::Escape($voiceoverLabel))\s*$colonPattern\s*(.+)$"
    $voiceoverLines = [regex]::Matches($text, $voiceoverPattern)
    foreach ($match in $voiceoverLines) {
      $line = $match.Groups[1].Value
      if ($line -notmatch $pinyinPattern) {
        $voiceoverWithoutPinyin += $line
      } else {
        $pinyinMatches = [regex]::Matches($line, $pinyinCapturePattern)
        foreach ($pinyinMatch in $pinyinMatches) {
          $pinyin = $pinyinMatch.Groups[1].Value
          if ($pinyin -notmatch $tonePattern) {
            $voiceoverPinyinWithoutTone += $pinyin
          }
        }
      }
    }

    $referenceAnalysisPattern = "(?m)^\s*$([regex]::Escape($referenceAnalysisLabel))\s*$colonPattern"
    $referenceAnalysisMatches = [regex]::Matches($text, $referenceAnalysisPattern)
    foreach ($match in $referenceAnalysisMatches) {
      $referenceAnalysisSections += $match.Value.Trim()
    }

    $shotHeadingPattern = "(?m)^\s*$([regex]::Escape($shotLabel))[$([regex]::Escape($chineseNumberChars))0-9]+(?:\s*[$([regex]::Escape($headingPunctuationChars))].*)?$"
    $shotHeadingMatches = [regex]::Matches($text, $shotHeadingPattern)
    foreach ($match in $shotHeadingMatches) {
      $heading = $match.Value.Trim()
      $timeRangePattern = "[$([regex]::Escape($fullWidthLeftParen))\(]\s*\d+\s*-\s*\d+\s*$([regex]::Escape($secondLabel))\s*[$([regex]::Escape($fullWidthRightParen))\)]"
      if ($heading -notmatch $timeRangePattern) {
        $shotHeadingsWithoutTime += $heading
      }
    }

    if (($text -notmatch [regex]::Escape($garbledLabel)) -and ($text -notmatch 'mojibake') -and ($text -notmatch [regex]::Escape($pseudoChineseLabel))) {
      $missingNoGarbledTextRule = $true
    }
  }
  [pscustomobject]@{
    Path = $item.FullName
    Characters = $chars
    Utf8Bytes = $utf8Bytes
    Limit = $Limit
    StrictChineseSeedance = $StrictChineseSeedance.IsPresent
    EnglishLabelViolations = if ($blockedLabels.Count) { ($blockedLabels -join ', ') } else { '' }
    SubtitleLabelViolations = if ($subtitleLabels.Count) { ($subtitleLabels -join ', ') } else { '' }
    VoiceoverPinyinViolations = $voiceoverWithoutPinyin.Count
    VoiceoverToneViolations = $voiceoverPinyinWithoutTone.Count
    ReferenceAnalysisSectionViolations = $referenceAnalysisSections.Count
    ShotTimeRangeViolations = $shotHeadingsWithoutTime.Count
    MissingNoGarbledTextRule = $missingNoGarbledTextRule
    Status = if ($chars -gt $Limit) {
      'TOO_LONG'
    } elseif ($blockedLabels.Count) {
      'ENGLISH_LABELS_FOUND'
    } elseif ($subtitleLabels.Count) {
      'SUBTITLE_LABELS_FOUND'
    } elseif ($voiceoverWithoutPinyin.Count) {
      'VOICEOVER_PINYIN_MISSING'
    } elseif ($voiceoverPinyinWithoutTone.Count) {
      'VOICEOVER_TONE_MISSING'
    } elseif ($referenceAnalysisSections.Count) {
      'REFERENCE_ANALYSIS_SECTION_FOUND'
    } elseif ($shotHeadingsWithoutTime.Count) {
      'SHOT_TIME_RANGE_MISSING'
    } elseif ($missingNoGarbledTextRule) {
      'NO_GARBLED_TEXT_RULE_MISSING'
    } else {
      'OK'
    }
  }
  if ($chars -gt $Limit) {
    $failed = $true
  }
  if ($blockedLabels.Count) {
    $failed = $true
  }
  if ($subtitleLabels.Count) {
    $failed = $true
  }
  if ($voiceoverWithoutPinyin.Count) {
    $failed = $true
  }
  if ($voiceoverPinyinWithoutTone.Count) {
    $failed = $true
  }
  if ($referenceAnalysisSections.Count) {
    $failed = $true
  }
  if ($shotHeadingsWithoutTime.Count) {
    $failed = $true
  }
  if ($missingNoGarbledTextRule) {
    $failed = $true
  }
}

if ($failed) {
  throw "One or more Seedance prompts failed preflight. Shorten overlong prompts, remove banned English/subtitle field labels, put analysis in the image mapping instead of a standalone reference-analysis section, add toned pinyin to every voiceover line, add integer-second shot ranges, and include a no-garbled-Chinese text rule before submitting."
}
